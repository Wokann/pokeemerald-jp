#!/usr/bin/env python3
"""Validate/regenerate all canonical JP M4A song sources from exact ROM spans.

The default and --check are read-only. --apply validates every input and
command graph before replacing any file. The verified native ELF resolves\nnamed external data operands. No game functions are modified.
"""
import argparse
import ast
import bisect
import collections
import json
import operator
import re
import struct
import subprocess
from pathlib import Path

from split_jp_songs import SONG_IDS, song_names, song_source_bounds

ROOT = Path(__file__).resolve().parents[1]
ROM_BASE = 0x08000000
ONE_BYTE = {0xBA, 0xBB, 0xBC, 0xBD, 0xBE, 0xBF, 0xC0, 0xC1,
            0xC2, 0xC3, 0xC4, 0xC5, 0xC8}
XCMD_WIDTHS = (0, 4, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 4)
BINARY = {ast.Add: operator.add, ast.Sub: operator.sub, ast.Mult: operator.mul,
          ast.FloorDiv: operator.floordiv, ast.Div: operator.floordiv,
          ast.LShift: operator.lshift, ast.RShift: operator.rshift,
          ast.BitOr: operator.or_, ast.BitAnd: operator.and_}


def expression(text, names):
    text = text.strip()
    if text in names:
        return names[text]
    try:
        return int(text, 0)
    except ValueError:
        pass
    def visit(node):
        if isinstance(node, ast.Constant) and type(node.value) is int:
            return node.value
        if isinstance(node, ast.Name):
            return names[node.id]
        if isinstance(node, ast.BinOp) and type(node.op) in BINARY:
            return BINARY[type(node.op)](visit(node.left), visit(node.right))
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, (ast.UAdd, ast.USub)):
            return visit(node.operand) * (-1 if isinstance(node.op, ast.USub) else 1)
        raise ValueError(f"unsupported integer expression: {text}")
    return visit(ast.parse(text, mode="eval").body)


def load_equ(path):
    definitions = {}
    for line in path.read_text().splitlines():
        match = re.match(r"\s*\.equ\s+(\w+),\s*(.+)", line)
        if match:
            definitions[match[1]] = match[2].split("@")[0].strip()
    values = {}
    for _ in range(len(definitions) + 1):
        size = len(values)
        for name, text in definitions.items():
            if name not in values:
                try:
                    values[name] = expression(text, values)
                except KeyError:
                    pass
        if len(values) == len(definitions):
            return values
        if size == len(values):
            raise ValueError("unresolved MPlayDef constants")
    raise ValueError("MPlayDef constant dependency cycle")



def load_linked_symbols(root):
    """Resolve named external operands from the project's native ELF."""
    path = root / "pokeemerald_jp.elf"
    if not path.is_file():
        raise ValueError("build the verified native ELF before resolving external song data symbols")
    output = subprocess.check_output(
        [root / "tools/binutils/bin/arm-none-eabi-nm", "-g", "--defined-only", path],
        text=True,
    )
    return {row[2]: int(row[0], 16) for line in output.splitlines()
            if len(row := line.split()) == 3}


def source_image(text, start, constants):
    """Resolve the supported assembly directives, including forward labels."""
    names = dict(constants)
    operations = []
    local_names = set()
    cursor = start
    for line in text.splitlines():
        line = line.split("@")[0].strip()
        if not line:
            continue
        label = re.fullmatch(r"(\w+):", line)
        if label:
            if label[1] in local_names:
                raise ValueError(f"duplicate symbol: {label[1]}")
            if label[1] in names and names[label[1]] != cursor:
                raise ValueError(f"source label disagrees with linked address: {label[1]}")
            local_names.add(label[1])
            names[label[1]] = cursor
            continue
        if line.startswith(".include"):
            if line not in ('.include "sound/MPlayDef.s"', '.include "asm/macros.inc"'):
                raise ValueError(f"unsupported source include: {line}")
            continue
        if line.startswith(".section"):
            if line != ".section .rodata":
                raise ValueError(f"unsupported source section: {line}")
            continue
        if re.match(r"\.(globl|global)\b", line):
            continue
        align = re.fullmatch(r"\.align\s+(\d+)(?:\s*,\s*(\d+))?", line)
        if align:
            end = (cursor + (1 << int(align[1])) - 1) & ~((1 << int(align[1])) - 1)
            operations.append((cursor, end - cursor, None, int(align[2] or 0)))
            cursor = end
            continue
        data = re.fullmatch(r"\.(byte|4byte|word)\s+(.+)", line)
        if not data:
            raise ValueError(f"unsupported source directive: {line}")
        width = 1 if data[1] == "byte" else 4
        for token in data[2].split(","):
            operations.append((cursor, width, token.strip(), None))
            cursor += width
    output = bytearray()
    for at, width, token, fill in operations:
        if at != start + len(output):
            raise ValueError("noncontiguous source layout")
        if token is None:
            output.extend(bytes([fill]) * width)
        else:
            value = expression(token, names)
            if not -(1 << (8 * width - 1)) <= value < (1 << (8 * width)):
                raise ValueError(f"out-of-range assembly operand: {token}")
            output.extend((value & ((1 << (8 * width)) - 1)).to_bytes(width, "little"))
    return bytes(output), names


def decode_command(data, at, end, running):
    """Consume exactly what the JP MPlay interpreter reads."""
    if not 0 <= at < end <= len(data):
        raise ValueError("command outside track")
    offset = at
    explicit = data[at] >= 0x80
    if explicit:
        op = data[at]
        at += 1
        if op >= 0xBD:
            running = op
    else:
        if running is None:
            raise ValueError("missing running status")
        op = running
    pointer_at = None
    def need(width):
        if at + width > end:
            raise ValueError(f"truncated command 0x{op:02X} at 0x{offset:X}")
    if 0x80 <= op <= 0xB0 or op in (0xB1, 0xB4):
        pass
    elif op in ONE_BYTE:
        need(1)
        at += 1
    elif op in (0xB2, 0xB3):
        need(4)
        pointer_at = at
        at += 4
    elif op == 0xB5:
        need(5)
        pointer_at = at + 1
        at += 5
    elif op == 0xB9:
        need(3)
        mode = data[at]
        at += 3
        if 6 <= mode <= 17:
            need(4)
            pointer_at = at
            at += 4
    elif op == 0xCC:
        need(2)
        at += 2
    elif op == 0xCD:
        need(1)
        subcommand = data[at]
        if subcommand >= len(XCMD_WIDTHS):
            raise ValueError(f"unknown XCMD: {subcommand}")
        need(1 + XCMD_WIDTHS[subcommand])
        at += 1 + XCMD_WIDTHS[subcommand]
    elif op == 0xCE:
        if at < end and data[at] < 0x80:
            at += 1
    elif op >= 0xCF:
        for _ in range(3):
            if at < end and data[at] < 0x80:
                at += 1
            else:
                break
    else:
        raise ValueError(f"unknown command 0x{op:02X}")
    if at <= offset:
        raise ValueError("command did not advance")
    target = struct.unpack_from("<I", data, pointer_at)[0] if pointer_at is not None else None
    return dict(at=offset, end=at, op=op, running=running, explicit=explicit,
                pointer_at=pointer_at, target=target)


def decode_song(data, base, tracks):
    instructions = {}
    starts = [track["start"] for track in tracks]
    for track in tracks:
        at, running = track["start"], None
        while at < track["end"]:
            command = decode_command(data, at, track["end"], running)
            instructions[at] = command
            at, running = command["end"], command["running"]
    for command in instructions.values():
        if command["target"] is not None and command["target"] - base not in instructions:
            raise ValueError("branch destination is not a song command boundary")
    pending = [(track["start"], None, ()) for track in tracks]
    seen = set()
    while pending:
        state = pending.pop()
        if state in seen:
            continue
        seen.add(state)
        at, running, stack = state
        index = bisect.bisect_right(starts, at) - 1
        if index < 0 or at >= tracks[index]["end"]:
            raise ValueError("control flow escapes its song track")
        command = decode_command(data, at, tracks[index]["end"], running)
        original = instructions.get(at)
        if original is None or any(command[key] != original[key]
                                   for key in ("end", "explicit", "pointer_at", "target")):
            raise ValueError("running-status context changes command boundaries")
        tail, new_running, op = command["end"], command["running"], command["op"]
        if op == 0xB1:
            continue
        if op == 0xB4 and stack:
            pending.append((stack[-1], new_running, stack[:-1]))
        elif op == 0xB2:
            pending.append((command["target"] - base, new_running, stack))
        elif op == 0xB3:
            if len(stack) < 3:
                pending.append((command["target"] - base, new_running, stack + (tail,)))
        else:
            if command["target"] is not None:
                pending.append((command["target"] - base, new_running, stack))
            pending.append((tail, new_running, stack))
    return instructions, len(seen)


def song_metadata(text, song_id, name, constants):
    start, header, end = song_source_bounds(text, song_id, name)
    image, symbols = source_image(text, start, constants)
    if start + len(image) != end:
        raise ValueError(f"{name}: source exceeds its song header")
    tracks = []
    pattern = r"(?m)^(sSong" + str(song_id) + r"_Part\d+|" + re.escape(name) + r"_\d+):\s*@\s*0x([0-9A-Fa-f]+)$"
    for match in re.finditer(pattern, text):
        if symbols[match[1]] != int(match[2], 16):
            raise ValueError(f"{name}: track address comment disagrees with source")
        tracks.append(dict(old_name=match[1], start=symbols[match[1]] - start))
    header_match = re.search(r"(?m)^" + re.escape(name) + r":\s*@", text)
    if header_match is None:
        raise ValueError(f"{name}: missing canonical header")
    prefix = text[:header_match.start()]
    # Recover the actual unaligned end from the directive layout, never by
    # stripping zero-valued note operands from the ROM.
    cursor = start
    unaligned_end = header
    for line in prefix.splitlines():
        content = line.split("@")[0].strip()
        data = re.match(r"\.(byte|4byte|word)\s+(.+)", content)
        if data:
            cursor += (1 if data[1] == "byte" else 4) * len(data[2].split(","))
            unaligned_end = cursor
        align = re.match(r"\.align\s+(\d+)", content)
        if align:
            cursor = (cursor + (1 << int(align[1])) - 1) & ~((1 << int(align[1])) - 1)
    if cursor != header:
        raise ValueError(f"{name}: invalid track/header boundary")
    for i, track in enumerate(tracks):
        track["end"] = tracks[i + 1]["start"] if i + 1 < len(tracks) else unaligned_end - start
    return start, header, end, tracks, image


def render_song(data, base, tracks, header_text, name, constants):
    instructions, states = decode_song(data, base, tracks)
    starts = [track["start"] for track in tracks]
    labels = {track["start"]: f"{name}_{i + 1}" for i, track in enumerate(tracks)}
    loops = {q["target"] - base for q in instructions.values() if q["op"] == 0xB2}
    targets = {q["target"] - base for q in instructions.values() if q["target"] is not None}
    counters = collections.Counter()
    for target in sorted(targets - set(labels)):
        track_id = bisect.bisect_right(starts, target)
        kind = "B" if target in loops else "pattern"
        counters[(track_id, kind)] += 1
        suffix = f"B{counters[(track_id, kind)]}" if kind == "B" else f"{counters[(track_id, kind)] - 1:03}"
        labels[target] = f"{name}_{track_id}_{suffix}"
    command_names = {value: key for key, value in constants.items()
                     if re.fullmatch(r"(?:W\d\d|N\d\d|FINE|GOTO|PATT|PEND|REPT|MEMACC|PRIO|TEMPO|KEYSH|VOICE|VOL|PAN|BEND|BENDR|LFOS|LFODL|MOD|MODT|TUNE|PORT|XCMD|EOT|TIE)", key)}
    note_names = {value: key for key, value in constants.items()
                  if re.fullmatch(r"[A-G][ns](?:M?\d+)", key)}
    lines = ['.include "sound/MPlayDef.s"', "", "\t.section .rodata", ""]
    for track in tracks:
        at = track["start"]
        while at < track["end"]:
            q = instructions[at]
            if at in labels:
                lines.append(labels[at] + (f": @ 0x{base + at:08X}" if at in starts else ":"))
            payload_start = at + int(q["explicit"])
            payload = list(data[payload_start:q["end"]])
            operands = [command_names[q["op"]]] if q["explicit"] else []
            if q["pointer_at"] is not None:
                operands += [str(v) for v in data[payload_start:q["pointer_at"]]]
                lines.append("\t.byte\t" + ", ".join(operands))
                lines.append("\t.4byte\t" + labels[q["target"] - base])
            elif q["op"] == 0xCD and payload and payload[0] in (1, 13):
                operands.append(str(payload[0]))
                lines.append("\t.byte\t" + ", ".join(operands))
                value = int.from_bytes(bytes(payload[1:]), "little")
                lines.append(f"\t.4byte\t0x{value:08X}")
            else:
                values = [str(v) for v in payload]
                if q["op"] >= 0xCF and values:
                    values[0] = note_names[payload[0]]
                    if len(values) > 1:
                        values[1] = f"v{payload[1]:03}"
                    if len(values) > 2 and f"gtp{payload[2]}" in constants:
                        values[2] = f"gtp{payload[2]}"
                elif q["op"] == 0xCE and values:
                    values[0] = note_names[payload[0]]
                elif q["op"] == 0xCD and values:
                    values[0] = {8: "xIECV", 9: "xIECL"}.get(payload[0], values[0])
                lines.append("\t.byte\t" + ", ".join(operands + values))
            at = q["end"]
        lines.append("")
    lines += ["\t.align 2, 0", "\t.globl " + name, header_text.rstrip()]
    result = "\n".join(lines) + "\n"
    return result, dict(tracks=len(tracks), commands=len(instructions),
                        branch_words=sum(q["target"] is not None for q in instructions.values()),
                        branch_targets=len(targets), reachable_states=states)



def symbolic_voicegroup(header_text, constants):
    match = re.search(r"(?m)^\s*\.4byte\s+([^\n@]+)", header_text)
    if match is None or "," in match[1]:
        raise ValueError("song header has no single voicegroup pointer")
    value = expression(match[1].strip(), constants)
    owners = [name for name, address in constants.items()
              if name.startswith("voicegroup_") and address == value]
    if len(owners) != 1:
        raise ValueError("song voicegroup has no unique real owner label")
    start = match.start(1)
    end = start + len(match[1].rstrip())
    return header_text[:start] + owners[0] + header_text[end:]


def plan_song(path, song_id, name, rom, constants):
    text = path.read_text()
    start, header, end, tracks, image = song_metadata(text, song_id, name, constants)
    expected = rom[start - ROM_BASE:end - ROM_BASE]
    if image != expected:
        raise ValueError(f"{name}: existing source differs from baserom; preserve edits for review")
    header_start = re.search(r"(?m)^" + re.escape(name) + r":\s*@", text).start()
    header_text = symbolic_voicegroup(text[header_start:], constants)
    for i, track in enumerate(tracks):
        header_text = re.sub(r"\b" + re.escape(track["old_name"]) + r"\b", f"{name}_{i + 1}", header_text)
    candidate, stats = render_song(expected, start, tracks, header_text, name, constants)
    encoded, _ = source_image(candidate, start, constants)
    if encoded != expected:
        raise ValueError(f"{name}: regenerated source does not roundtrip")
    stats["symbolic_voicegroup_headers"] = 1
    return candidate, stats


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="verify canonical sources without writing")
    mode.add_argument("--apply", action="store_true", help="regenerate the complete validated song family")
    args = parser.parse_args()
    constants = load_linked_symbols(ROOT)
    constants.update(load_equ(ROOT / "sound/MPlayDef.s"))
    rom = (ROOT / "baserom_jp.gba").read_bytes()
    names = song_names()
    plans = []
    totals = collections.Counter()
    for song_id in SONG_IDS:
        path = ROOT / "sound/songs/midi" / (names[song_id] + ".s")
        candidate, stats = plan_song(path, song_id, names[song_id], rom, constants)
        totals.update(stats)
        if candidate != path.read_text():
            plans.append((path, candidate))
    if args.apply:
        for path, candidate in plans:
            path.write_text(candidate)
    print(json.dumps(dict(songs=len(SONG_IDS), **dict(totals),
                          changed_sources=len(plans), applied=args.apply), sort_keys=True))
    if plans and not args.apply:
        parser.exit(1, "song sources require regeneration; use --apply after reviewing the complete family\n")


if __name__ == "__main__":
    main()
