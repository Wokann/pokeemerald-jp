#!/usr/bin/env python3
"""Observe linker/source layout without claiming semantic ownership completion."""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
from collections import Counter
from pathlib import Path

RAM_SECTIONS = {"ewram_data", "iwram_data", "common_data", "COMMON"}
BASE_SECTIONS = (".text", ".rodata", ".bss", ".data", ".iwram")
SOURCE_ROOTS = ("ld_script_jp.txt", "sym_ewram_jp.txt", "sym_iwram_jp.txt")
COMMENT_OR_STRING = re.compile(r'"(?:\\.|[^"\\])*"|/\*[\s\S]*?\*/|//[^\n]*')
SELECTOR = re.compile(r'([^\s(){};]+)\s*\(([^()]+)\)')
INCLUDE = re.compile(r'^\s*INCLUDE\s+(?:"([^"]+)"|([^\s;]+))', re.M)
HEX = r"0x[0-9a-fA-F]+"
OWNER = r"(?:\S+\.o\)?|linker stubs)"
MAP_ROW = re.compile(r"^\s+([\w.$-]+)\s+(" + HEX + r")\s+(" + HEX + r")\s+(" + OWNER + r")\s*$")
MAP_CONT = re.compile(r"^\s+(" + HEX + r")\s+(" + HEX + r")\s+(" + OWNER + r")\s*$")
MAP_SECTION = re.compile(r"^\s+([\w.$-]+)\s*$")
MAP_FILL = re.compile(r"^\s+\*fill\*\s+(" + HEX + r")\s+(" + HEX + r")(?:\s+\S+)?\s*$")


def uncomment(text: str) -> str:
    return COMMENT_OR_STRING.sub(
        lambda m: m[0] if m[0].startswith('"') else "\n" * m[0].count("\n"), text)


def section_kind(name: str) -> str | None:
    for base in BASE_SECTIONS:
        if (name == base or name.startswith(base + ".")
                or name.startswith(base + "*") or name.startswith(base + "?")
                or name.startswith(base + "[")):
            return base
    return name if name in RAM_SECTIONS else None


def selectors(text: str, source: str) -> list[dict]:
    clean = re.sub(r'"(?:\\.|[^"\\])*"', lambda m: " " * len(m[0]), uncomment(text))
    result = []
    for match in SELECTOR.finditer(clean):
        obj, fields = match.groups()
        if obj != "*" and not obj.endswith(".o") and ".a:" not in obj:
            continue
        for section in fields.split():
            kind = section_kind(section)
            if kind is None:
                continue
            wildcard = any(c in section for c in "*?[")
            result.append({
                "source": source, "line": clean.count("\n", 0, match.start()) + 1,
                "object": obj, "section": section, "kind": kind,
                "form": "wildcard" if wildcard else "ordinary" if section == kind else "qualified",
            })
    return result


def count_forms(records: list[dict]) -> dict:
    result = {}
    for kind in sorted({r["kind"] for r in records}):
        counts = Counter(r["form"] for r in records if r["kind"] == kind)
        result[kind] = {name: counts[name] for name in ("ordinary", "qualified", "wildcard")}
    return result


def source_inventory(root: Path) -> dict:
    visited = set()
    records, files, diagnostics = [], [], []
    build = root / "build/pokeemerald-jp"

    def read(path: Path) -> None:
        path = path.resolve()
        if not path.is_relative_to(root):
            diagnostics.append({"kind": "external_include_not_read", "path": str(path)})
            return
        if path in visited:
            return
        visited.add(path)
        name = path.relative_to(root).as_posix()
        if not path.is_file():
            diagnostics.append({"kind": "missing_linker_source", "path": name})
            return
        raw = path.read_bytes()
        text = raw.decode("utf-8")
        files.append({"path": name, "sha256": hashlib.sha256(raw).hexdigest()})
        records.extend(selectors(text, name))
        for match in INCLUDE.finditer(uncomment(text)):
            ref = match[1] or match[2]
            target = (build / ref).resolve()
            if not target.is_file():
                diagnostics.append({"kind": "unresolved_include", "source": name, "reference": ref})
                continue
            read(target)

    for name in SOURCE_ROOTS:
        read(root / name)
    return {
        "status": "available" if not diagnostics else "incomplete",
        "scope": "Physical selector occurrences, including repository-local INCLUDE files; not selected emitted bytes.",
        "counts": count_forms(records), "files": sorted(files, key=lambda x: x["path"]),
        "selectors": records, "diagnostics": diagnostics,
    }


def parse_map(lines) -> tuple[list[dict], list[dict], list[dict]]:
    active = False
    pending = None
    inputs, fills, unsupported = [], [], []
    for number, line in enumerate(lines, 1):
        if line.strip() == "Linker script and memory map":
            active, pending = True, None
            continue
        if not active:
            continue
        match = MAP_ROW.fullmatch(line.rstrip("\n"))
        if match:
            section, address, size, obj = match.groups()
        else:
            match = MAP_CONT.fullmatch(line.rstrip("\n"))
            if match and pending:
                address, size, obj = match.groups()
                section = pending
            else:
                fill = MAP_FILL.fullmatch(line.rstrip("\n"))
                if fill:
                    address, size = fill.groups()
                    fills.append({"start": int(address, 16), "size": int(size, 16), "map_line": number})
                    pending = None
                    continue
                only = MAP_SECTION.fullmatch(line.rstrip("\n"))
                pending = only[1] if only else None
                if re.search(HEX + r"\s+" + HEX + r"\s+" + OWNER + r"\s*$", line):
                    unsupported.append({"map_line": number, "text": line.rstrip("\n")})
                continue
        pending = None
        inputs.append({"section": section, "start": int(address, 16), "size": int(size, 16),
                       "object": obj, "map_line": number})
    return inputs, fills, unsupported


def allocated_outputs(path: Path) -> list[dict]:
    """Read ELF32 section headers/names without loading ROM or debug data."""
    with path.open("rb") as stream:
        header = stream.read(52)
        if len(header) != 52 or header[:6] != b"\x7fELF\x01\x01":
            raise ValueError("not_little_endian_ELF32")
        fields = struct.unpack("<16sHHIIIIIHHHHHH", header)
        if fields[1:3] != (2, 40):
            raise ValueError("not_ARM_executable")
        offset, width, count, names_index = fields[6], fields[11], fields[12], fields[13]
        if width < 40 or count == 0 or names_index >= count or offset + width * count > path.stat().st_size:
            raise ValueError("invalid_section_headers")
        stream.seek(offset)
        raw = stream.read(width * count)
        rows = [struct.unpack_from("<10I", raw, i * width) for i in range(count)]
        strings = rows[names_index]
        stream.seek(strings[4])
        names = stream.read(strings[5])
        if len(names) != strings[5]:
            raise ValueError("truncated_section_names")
        result = []
        for row in rows:
            if not (row[2] & 2) or not row[5]:
                continue
            end = names.find(b"\0", row[0])
            if end < 0:
                raise ValueError("invalid_section_name")
            result.append({"name": names[row[0]:end].decode("ascii"), "start": row[3],
                           "end": row[3] + row[5], "size": row[5], "alignment": row[8]})
        return result


def emission_inventory(inputs: list[dict], fills: list[dict], outputs: list[dict]) -> dict:
    selected, coverage, issues = [], [], []
    for out in outputs:
        rows = []
        for values, kind in ((inputs, "input"), (fills, "reservation_or_fill")):
            for row in values:
                if row["size"] and out["start"] <= row["start"] < out["end"]:
                    end = row["start"] + row["size"]
                    if end > out["end"]:
                        issues.append({"kind": "crosses_output_extent", "output": out["name"], **row})
                        continue
                    rows.append((row["start"], end, kind, row))
        rows.sort(key=lambda x: (x[0], x[1], x[2]))
        cursor, last = out["start"], None
        total, runs = Counter(), Counter()
        for start, end, kind, row in rows:
            if start != cursor:
                issues.append({"kind": "overlap" if start < cursor else "gap",
                               "output": out["name"], "start": min(start, cursor), "end": max(start, cursor)})
            cursor = max(cursor, end)
            total[kind] += end - start
            if kind == "input":
                obj = row["object"]
                if obj != last:
                    runs[obj] += 1
                last = obj
                base = section_kind(row["section"])
                selected.append({**row, "output": out["name"], "end": end,
                                 "kind": base, "form": "ordinary" if row["section"] == base else "qualified"})
        if cursor != out["end"]:
            issues.append({"kind": "gap", "output": out["name"], "start": cursor, "end": out["end"]})
        coverage.append({**out, "input_bytes": total["input"],
                         "reservation_or_fill_bytes": total["reservation_or_fill"],
                         "current_object_runs": [{"object": name, "runs": n}
                                                 for name, n in sorted(runs.items())]})
    classified = [r for r in selected if r["kind"] is not None]
    objects = {r["object"] for r in selected}
    qualified_objects = {r["object"] for r in classified if r["form"] == "qualified"}
    return {
        "status": "map_ELF_extents_consistent" if not issues else "inconsistent",
        "input_ranges": len(selected), "objects": len(objects),
        "objects_without_qualified_input_sections": len(objects - qualified_objects),
        "counts": count_forms(classified), "outputs": coverage,
        "input_ranges_by_address": selected, "issues": issues,
        "qualification_scope": "Input section names only; types, ownership and C conversion are not inferred.",
    }


def layout_progress(root: Path) -> dict:
    root = root.resolve()
    source = source_inventory(root)
    image = {"status": "unavailable", "reason": "missing_JP_ELF_or_map"}
    elf, link_map = root / "pokeemerald_jp.elf", root / "pokeemerald_jp.map"
    if elf.is_file() and link_map.is_file():
        try:
            with link_map.open() as stream:
                inputs, fills, unsupported = parse_map(stream)
            outputs = allocated_outputs(elf)
            if not outputs:
                raise ValueError("no_allocated_outputs")
            image = emission_inventory(inputs, fills, outputs)
            image["unsupported_map_input_forms"] = unsupported
            if unsupported:
                image["status"] = "inconsistent"
            stamp = min(elf.stat().st_mtime_ns, link_map.stat().st_mtime_ns)
            newer = [f["path"] for f in source["files"] if (root / f["path"]).stat().st_mtime_ns > stamp]
            if (root / "Makefile").is_file() and (root / "Makefile").stat().st_mtime_ns > stamp:
                newer.append("Makefile")
            image["newer_linker_or_make_inputs"] = newer
            if newer:
                image["status"] = "stale_linker_inputs"
            image["freshness_scope"] = "ELF/map versus listed linker sources and Makefile; not all source/header freshness."
        except (OSError, UnicodeError, ValueError, struct.error) as error:
            image = {"status": "invalid_native_evidence", "reason": str(error)}
    return {
        "schema": 1, "source_selectors": source, "linked_image": image,
        "semantic_ownership": {
            "status": "not_certified_by_this_inventory", "completion_rate": None,
            "reason": "Ordinary section names or existing files cannot prove themes, fine asset boundaries, or final ownership."},
        "notes": [
            "Qualified forms can include genuine compiler/platform exceptions; counts do not label all qualifiers temporary.",
            "Current object dispersion is physical organization, not approved final ownership.",
            "Linker fill ranges may reserve RAM state; they are not all alignment padding.",
            "Missing native evidence is unavailable, never zero remaining work.",
        ],
    }


def markdown_lines(report: dict | None) -> list[str]:
    if report is None:
        return []
    src, image = report["source_selectors"], report["linked_image"]

    def amount(counts, base, form):
        return counts.get(base, {}).get(form, 0)

    observed_selectors = ("、".join(f"{base}={amount(src['counts'], base, 'qualified')}" for base in (".text", ".rodata", ".bss"))
                          if src["status"] == "available" else "unavailable（采集不完整）")
    lines = ["## 自然段与文件归属", "",
             "- 链接脚本具名选择器（包含本地 include）："
             + observed_selectors
             + f"；源码采集状态：{src['status']}。具名形式包含可能合法的平台／编译器特殊段，不能全部计作临时段。",
             f"- 实际 JP ELF/map 输入证据：{image['status']}。"]
    if image["status"] == "map_ELF_extents_consistent":
        lines += [
            "- 正长度链接输入段：" + str(image["input_ranges"]) + "；实际具名输入："
            + "、".join(f"{base}={amount(image['counts'], base, 'qualified')}" for base in (".text", ".rodata", ".bss")) + "。",
            "- 当前对象内没有具名输入段的对象数：" + str(image["objects_without_qualified_input_sections"])
            + "/" + str(image["objects"]) + "（只观察发射形式，不代表语义归属或高级化完成）。",
        ]
        rodata = next((o for o in image["outputs"] if o["name"] == ".rodata"), None)
        if rodata:
            dispersed = sorted((x for x in rodata["current_object_runs"] if x["runs"] > 1),
                               key=lambda x: (-x["runs"], x["object"]))
            lines += ["- 同一当前对象分散在 rodata 中的连续区间示例："
                      + ("、".join(f"{chr(96)}{x['object']}{chr(96)}={x['runs']}" for x in dispersed[:5]) or "无")
                      + "。这些是待审查布局，不据此自动指定目标文件。"]
    lines += ["- 真实主题归属与细粒度资源边界完成率：unavailable；本统计不作语义验收。"
              "普通段、ROM 字节匹配、C 还原率及归属复核须分别验证。"]
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args()
    print(json.dumps(layout_progress(args.root), ensure_ascii=False, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
