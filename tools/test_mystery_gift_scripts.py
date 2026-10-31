"""Byte and build contracts for the eight Japanese Mystery Gift RAM scripts."""
from pathlib import Path
import re
import struct
import subprocess
import tempfile
import unittest
from unittest import mock

from jp_script_text import JapaneseScriptTextCodec

ROOT = Path(__file__).resolve().parents[1]
SCRIPTS = [('data/scripts/gift_stamp_card.inc', 'MysteryGiftScript_StampCard', 140495868, 140495967), ('data/scripts/gift_pichu.inc', 'MysteryGiftScript_SurfPichu', 140495967, 140496275), ('data/scripts/gift_trainer.inc', 'MysteryGiftScript_VisitingTrainer', 140496275, 140496662), ('data/scripts/gift_battle_card.inc', 'MysteryGiftScript_BattleCard', 140496662, 140497044), ('data/scripts/gift_aurora_ticket.inc', 'MysteryGiftScript_AuroraTicket', 140497044, 140497363), ('data/scripts/gift_mystic_ticket.inc', 'MysteryGiftScript_MysticTicket', 140497363, 140497691), ('data/scripts/gift_altering_cave.inc', 'MysteryGiftScript_AlteringCave', 140497691, 140497855), ('data/scripts/gift_old_sea_map.inc', 'MysteryGiftScript_OldSeaMap', 140497855, 140498173)]
TEXTS = [('sText_MysteryGiftStampCard', 140495913, 140495967), ('sText_MysteryGiftEgg', 140496128, 140496222), ('sText_FullParty', 140496222, 140496275), ('sText_MysteryGiftVisitingTrainerInstructions', 140496316, 140496523), ('sText_MysteryGiftVisitingTrainerArrived', 140496523, 140496662), ('sText_MysteryGiftBattleCountCard', 140496734, 140496924), ('sText_MysteryGiftBattleCountCard_WonPrize', 140496924, 140497044), ('sText_AuroraTicketForYou', 140497153, 140497227), ('sText_AuroraTicketUseAtPort', 140497227, 140497278), ('sText_AuroraTicketThankYou', 140497278, 140497313), ('sText_AuroraTicketBagFull', 140497313, 140497363), ('sText_MysticTicketForYou', 140497481, 140497555), ('sText_MysticTicketUseAtPort', 140497555, 140497606), ('sText_MysticTicketThankYou', 140497606, 140497641), ('sText_MysticTicketBagFull', 140497641, 140497691), ('sText_MysteryGiftAlteringCave', 140497728, 140497855), ('sText_MysteryGiftOldSeaMapForYou', 140497964, 140498037), ('sText_MysteryGiftOldSeaMapUseAtPort', 140498037, 140498088), ('sText_MysteryGiftOldSeaMapThankYou', 140498088, 140498123), ('sText_MysteryGiftOldSeaMapBagFull', 140498123, 140498173)]
SPAN_START = 0x085FCBF9
SPAN_END = 0x085FD500


class MysteryGiftScriptTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rom = (ROOT / "baserom_jp.gba").read_bytes()
        cls.built = (ROOT / "pokeemerald_jp.gba").read_bytes()
        output = subprocess.check_output(
            [str(ROOT / "tools/binutils/bin/arm-none-eabi-nm"),
             "--defined-only", str(ROOT / "pokeemerald_jp.elf")],
            text=True,
        )
        cls.symbols = {}
        for line in output.splitlines():
            fields = line.split()
            if len(fields) == 3:
                cls.symbols.setdefault(fields[2], []).append(int(fields[0], 16))

    def test_complete_native_span_and_alignment(self):
        start, end = SPAN_START - 0x08000000, SPAN_END - 0x08000000
        self.assertEqual(self.built[start:end], self.rom[start:end])
        self.assertEqual(end - start, 2311)
        self.assertEqual(self.built[start:start + 3], bytes(3))
        self.assertEqual(self.built[end - 3:end], bytes(3))

    def test_all_eight_real_entries_and_virtual_addresses(self):
        self.assertEqual(len(SCRIPTS), 8)
        for path, name, start, end in SCRIPTS:
            with self.subTest(script=name):
                self.assertEqual(self.symbols[name], [start])
                offset = start - 0x08000000
                self.assertEqual(self.built[offset], 0xB8)
                self.assertEqual(struct.unpack_from("<I", self.built, offset + 1)[0], start)
                self.assertLess(start, end)
                self.assertNotIn(".incbin", (ROOT / path).read_text())

    def test_all_twenty_source_texts_encode_to_original_spans(self):
        codec = JapaneseScriptTextCodec()
        scratch = ROOT / ".tmp/agent-work/tests/mystery-gift-text"
        scratch.mkdir(parents=True, exist_ok=True)
        sources = "\n".join((ROOT / path).read_text() for path, _, _, _ in SCRIPTS)
        self.assertEqual(len(TEXTS), 20)
        with mock.patch.object(tempfile, "tempdir", str(scratch)):
            for name, start, end in TEXTS:
                with self.subTest(text=name):
                    self.assertIn(start, self.symbols[name])
                    match = re.search(
                        r"(?m)^" + re.escape(name) + r":\n((?:\t\.string \"(?:\\.|[^\"\\])*\"\n)+)",
                        sources,
                    )
                    self.assertIsNotNone(match)
                    chunks = re.findall(r'\t\.string "((?:\\.|[^"\\])*)"', match[1])
                    source = "".join(chunks)
                    self.assertEqual(codec.preproc_bytes(source),
                                     self.rom[start - 0x08000000:end - 0x08000000])
                    self.assertNotRegex(source, r"\{(?:STRING|ESCAPE) 0x")

    def test_pichu_uses_actual_japanese_obedience_opcode(self):
        source = (ROOT / "data/scripts/gift_pichu.inc").read_text()
        self.assertIn("setmonobedient VAR_GIFT_PICHU_SLOT", source)
        self.assertNotIn("setmodernfatefulencounter", source)
        self.assertEqual(self.built[0x5FCCA0:0x5FCCAA],
                         bytes.fromhex("7A AC 00 CD DD 40 D2 DD 40 FF"))

    def test_native_dependency_graph_owns_every_script(self):
        dependencies = (ROOT / "build/pokeemerald-jp/data/mystery_gift.d").read_text()
        for path, _, _, _ in SCRIPTS:
            self.assertIn(path, dependencies)
        self.assertIn("asm/macros/event.inc", dependencies)
        self.assertIn("data/specials.inc", dependencies)
        self.assertIn("data/script_cmd_table.inc", dependencies)
        source = (ROOT / "data/mystery_gift.s").read_text()
        self.assertNotIn("gUnknown_", source)
        self.assertEqual(re.findall(r'\.include "(data/scripts/gift_\w+\.inc)"', source),
                         [path for path, _, _, _ in SCRIPTS])


if __name__ == "__main__":
    unittest.main()
