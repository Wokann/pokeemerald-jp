#!/usr/bin/env python3
"""Evidence-bound regression checks for natural linker layout reporting."""
import json
import os
import struct
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import audit_natural_layout as audit


def executable(machine=40):
    names = b"\0.text\0.shstrtab\0"
    code_offset = 52
    names_offset = code_offset + 4
    table_offset = names_offset + len(names)
    header = struct.pack("<16sHHIIIIIHHHHHH",
                         b"\x7fELF\x01\x01" + bytes(10), 2, machine, 1,
                         0x08000001, 0, table_offset, 0, 52, 0, 0, 40, 3, 2)
    sections = [(0,) * 10,
                (1, 1, 6, 0x08000000, code_offset, 4, 0, 0, 4, 0),
                (7, 3, 0, 0, names_offset, len(names), 0, 0, 1, 0)]
    return header + bytes(4) + names + b"".join(struct.pack("<10I", *s) for s in sections)


def fixture(root, native=True):
    (root / "build/pokeemerald-jp").mkdir(parents=True)
    for name in audit.SOURCE_ROOTS:
        (root / name).write_text("src/a.o(.text);\n" if name.startswith("ld_") else "")
    (root / "Makefile").write_text("# fixture\n")
    if native:
        (root / "pokeemerald_jp.elf").write_bytes(executable())
        (root / "pokeemerald_jp.map").write_text(
            "Linker script and memory map\n"
            ".text 0x08000000 0x4\n"
            " .text 0x08000000 0x4 src/a.o\n")


class NaturalLayoutTests(unittest.TestCase):
    def test_selector_comments_strings_and_platform_forms(self):
        rows = audit.selectors(
            '// src/fake.o(.text.bad);\n'
            '/* src/other.o(.bss.bad); */\n'
            'ASSERT(1, "src/message.o(.rodata.fake)");\n'
            'src/a.o(.text .rodata.part); src/*.o(.rodata.*);\n'
            '*libc.a:sbrkr.o(COMMON); src/b.o(common_data);\n'
            '*(.text* .rodata*);\n', "fixture.ld")
        self.assertEqual([r["section"] for r in rows],
                         [".text", ".rodata.part", ".rodata.*", "COMMON", "common_data", ".text*", ".rodata*"])
        self.assertEqual(audit.count_forms(rows)[".rodata"],
                         {"ordinary": 0, "qualified": 1, "wildcard": 2})

    def test_local_includes_are_counted_once_and_cycles_terminate(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            fixture(root, native=False)
            (root / "extra.ld").write_text(
                'src/b.o(.bss.foo);\nINCLUDE "../../ld_script_jp.txt"\n')
            (root / "ld_script_jp.txt").write_text(
                'INCLUDE "../../extra.ld"\nINCLUDE "../../extra.ld"\nsrc/a.o(.text);\n')
            report = audit.source_inventory(root)
            self.assertEqual(report["status"], "available")
            self.assertEqual(len(report["selectors"]), 2)
            self.assertEqual(len(report["files"]), 4)

    def test_missing_include_remains_diagnostic(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            fixture(root, native=False)
            (root / "ld_script_jp.txt").write_text('INCLUDE "../../missing.ld"\n')
            report = audit.source_inventory(root)
            self.assertEqual(report["status"], "incomplete")
            self.assertEqual(report["diagnostics"][0]["kind"], "unresolved_include")
            self.assertIn("unavailable（采集不完整）", "\n".join(audit.markdown_lines(audit.layout_progress(root))))

    def test_map_discards_wrapped_archive_and_fill_are_distinct(self):
        text = (
            "Discarded input sections\n .text.dead 0x08000000 0x4 dead.o\n"
            "Linker script and memory map\n"
            " .text 0x08000000 0x4 src/a.o\n"
            " .rodata.long_name\n 0x08000004 0x4 libtest.a(part.o)\n"
            " *fill* 0x08000008 0x4 00000000\n"
            " 0x08000000 alias = real\n"
            " .text.empty 0x0800000c 0x0 src/unused.o\n")
        rows, fills, unsupported = audit.parse_map(text.splitlines())
        self.assertEqual(len(rows), 3)
        self.assertEqual(rows[1]["object"], "libtest.a(part.o)")
        self.assertEqual(len(fills), 1)
        self.assertEqual(unsupported, [])
        output = [{"name": ".text", "start": 0x08000000, "end": 0x0800000c,
                   "size": 12, "alignment": 4}]
        image = audit.emission_inventory(rows, fills, output)
        self.assertEqual(image["status"], "map_ELF_extents_consistent")
        self.assertEqual(image["input_ranges"], 2)
        self.assertEqual(image["outputs"][0]["reservation_or_fill_bytes"], 4)

    def test_gaps_and_overlaps_cannot_be_completed_coverage(self):
        outputs = [{"name": ".text", "start": 0x08000000, "end": 0x08000008,
                    "size": 8, "alignment": 4}]
        for start, size, expected in [(0x08000004, 4, "gap"), (0x08000002, 6, "overlap")]:
            rows = [{"section": ".text", "start": 0x08000000, "size": 4,
                     "object": "src/a.o", "map_line": 1},
                    {"section": ".text.part", "start": start, "size": size,
                     "object": "src/b.o", "map_line": 2}]
            image = audit.emission_inventory(rows, [], outputs)
            if expected == "gap":
                # The second input is adjacent; introduce a real two-byte hole.
                rows[0]["size"] = 2
                image = audit.emission_inventory(rows, [], outputs)
            self.assertEqual(image["status"], "inconsistent")
            self.assertIn(expected, {x["kind"] for x in image["issues"]})

    def test_native_absence_is_unavailable_not_zero_or_semantic_completion(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            fixture(root, native=False)
            (root / "src").mkdir()
            (root / "src/a.c").write_text("/* existing file is not evidence */\n")
            report = audit.layout_progress(root)
            self.assertEqual(report["linked_image"]["status"], "unavailable")
            self.assertNotIn("input_ranges", report["linked_image"])
            self.assertIsNone(report["semantic_ownership"]["completion_rate"])
            self.assertEqual(report["semantic_ownership"]["status"], "not_certified_by_this_inventory")

    def test_real_ELF_extents_and_deterministic_output(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            fixture(root)
            first, second = audit.layout_progress(root), audit.layout_progress(root)
            self.assertEqual(json.dumps(first, sort_keys=True), json.dumps(second, sort_keys=True))
            self.assertEqual(first["linked_image"]["status"], "map_ELF_extents_consistent")
            self.assertEqual(first["linked_image"]["input_ranges"], 1)
            self.assertIn("不代表语义归属", "\n".join(audit.markdown_lines(first)))

    def test_non_ARM_ELF_is_invalid_evidence(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            fixture(root)
            (root / "pokeemerald_jp.elf").write_bytes(executable(machine=62))
            report = audit.layout_progress(root)
            self.assertEqual(report["linked_image"]["status"], "invalid_native_evidence")
            self.assertEqual(report["linked_image"]["reason"], "not_ARM_executable")

    def test_source_change_after_link_marks_image_stale(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            fixture(root)
            newer = max((root / f).stat().st_mtime_ns for f in
                        ["pokeemerald_jp.elf", "pokeemerald_jp.map"]) + 2_000_000_000
            os.utime(root / "Makefile", ns=(newer, newer))
            report = audit.layout_progress(root)
            self.assertEqual(report["linked_image"]["status"], "stale_linker_inputs")
            self.assertEqual(report["linked_image"]["newer_linker_or_make_inputs"], ["Makefile"])

    def test_unparsed_inputlike_rows_are_not_silently_ignored(self):
        rows, _, unsupported = audit.parse_map([
            "Linker script and memory map",
            " .odd/name 0x08000000 0x4 src/a.o"])
        self.assertEqual(rows, [])
        self.assertEqual(len(unsupported), 1)


if __name__ == "__main__":
    unittest.main()
