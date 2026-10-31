"""M4A command-width, control-flow and source-preservation regressions."""
import struct
import unittest
from unittest.mock import Mock
from decompile_m4a_tracks import (
    decode_command, decode_song, expression, plan_song, source_image, symbolic_voicegroup,
)

BASE = 0x08000000


class MPlayCommandTests(unittest.TestCase):
    def decode(self, data, running=None):
        return decode_command(bytes(data), 0, len(data), running)

    def test_goto_and_pattern_consume_complete_word(self):
        for op in (0xB2, 0xB3):
            with self.subTest(op=op):
                q = self.decode(bytes([op]) + struct.pack("<I", 0x08B3B2CF))
                self.assertEqual((q["end"], q["target"]), (5, 0x08B3B2CF))

    def test_repeat_has_count_before_pointer(self):
        q = self.decode(bytes([0xB5, 3]) + struct.pack("<I", BASE + 9))
        self.assertEqual((q["end"], q["pointer_at"], q["target"]), (6, 2, BASE + 9))

    def test_memacc_conditional_pointer_is_not_an_audio_command(self):
        for mode in (6, 11, 17):
            q = self.decode(bytes([0xB9, mode, 2, 9]) + struct.pack("<I", BASE + 4))
            self.assertEqual((q["end"], q["pointer_at"]), (8, 4))
        self.assertEqual(self.decode([0xB9, 5, 2, 9])["end"], 4)

    def test_extended_commands_use_handler_specific_widths(self):
        for sub, width in ((0, 0), (1, 4), (3, 0), (8, 1), (9, 1), (12, 2), (13, 4)):
            with self.subTest(sub=sub):
                self.assertEqual(self.decode([0xCD, sub] + [0xB2] * width)["end"], 2 + width)

    def test_tie_and_note_consume_key_velocity_and_gate_extension(self):
        for op in (0xCF, 0xD0, 0xFF):
            self.assertEqual(self.decode([op, 60, 100, 3, 0x83])["end"], 4)

    def test_end_tie_only_consumes_an_optional_key(self):
        self.assertEqual(self.decode([0xCE, 60, 0x83])["end"], 2)
        self.assertEqual(self.decode([0xCE, 0x83])["end"], 1)

    def test_wait_and_tempo_preserve_running_note_status(self):
        data = bytes([0xD0, 60, 90, 0x83, 0xBB, 72, 61, 100, 0x81, 0xB1])
        at, running, ops = 0, None, []
        while at < len(data):
            q = decode_command(data, at, len(data), running)
            at, running = q["end"], q["running"]
            ops.append(q["op"])
        self.assertEqual(ops, [0xD0, 0x83, 0xBB, 0xD0, 0x81, 0xB1])

    def test_missing_running_status_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "running status"):
            self.decode([60, 90])

    def test_truncated_fixed_operands_are_never_zero_filled(self):
        for data in ([0xB2, 1, 2], [0xB3, 1, 2, 3], [0xB5, 2, 1], [0xCD, 1, 2]):
            with self.subTest(data=data), self.assertRaisesRegex(ValueError, "truncated"):
                self.decode(data)

    def test_pattern_returns_to_saved_address(self):
        data = bytes([0xBD, 1, 0xB3]) + struct.pack("<I", BASE + 8) + bytes([0xB1, 0xD0, 60, 100, 0x83, 0xB4])
        commands, states = decode_song(data, BASE, [dict(start=0, end=len(data))])
        self.assertEqual(commands[2]["target"], BASE + 8)
        self.assertEqual(states, 6)

    def test_branch_into_an_operand_is_rejected(self):
        data = bytes([0xBD, 1, 0xB3]) + struct.pack("<I", BASE + 9) + bytes([0xB1, 0xD0, 60, 100, 0x83, 0xB4])
        with self.assertRaisesRegex(ValueError, "command boundary"):
            decode_song(data, BASE, [dict(start=0, end=len(data))])

    def test_forward_labels_and_signed_bytes_roundtrip(self):
        text = ".byte -1\n.byte GOTO\n.4byte target\n.align 2, 0\ntarget:\n.byte FINE\n"
        data, labels = source_image(text, BASE, {"GOTO": 0xB2, "FINE": 0xB1})
        self.assertEqual(labels["target"], BASE + 8)
        self.assertEqual(data, b"\xff\xb2" + struct.pack("<I", BASE + 8) + bytes(2) + b"\xb1")

    def test_unsupported_source_is_not_silently_ignored(self):
        for text in ('.include "other_song.s"\n', '.section .text\n', '.incbin "baserom_jp.gba"\n'):
            with self.subTest(text=text), self.assertRaisesRegex(ValueError, "unsupported"):
                source_image(text, BASE, {})

    def test_imported_addresses_do_not_hide_duplicate_local_definitions(self):
        text = "entry:\n.byte FINE\n"
        data, symbols = source_image(text, BASE, {"entry": BASE, "FINE": 0xB1})
        self.assertEqual((data, symbols["entry"]), (b"\xb1", BASE))
        with self.assertRaisesRegex(ValueError, "linked address"):
            source_image(text, BASE, {"entry": BASE + 4, "FINE": 0xB1})
        with self.assertRaisesRegex(ValueError, "duplicate symbol"):
            source_image("entry:\nentry:\n", BASE, {})

    def test_header_uses_real_voicegroup_owner(self):
        text = "song:\n.byte 1, 0, 0, 0\n.4byte 0x085FD824  @ tone\n"
        result = symbolic_voicegroup(text, {"voicegroup_dummy": 0x085FD824})
        self.assertIn(".4byte voicegroup_dummy  @ tone", result)

    def test_header_keeps_existing_voicegroup_label(self):
        text = "song:\n.byte 1, 0, 0, 0\n.4byte voicegroup_dummy  @ tone\n"
        self.assertEqual(symbolic_voicegroup(text, {"voicegroup_dummy": 0x085FD824}), text)

    def test_header_rejects_unknown_or_ambiguous_voicegroup(self):
        text = "song:\n.byte 1, 0, 0, 0\n.4byte 0x085FD824\n"
        for symbols in ({}, {"voicegroup_a": 0x085FD824, "voicegroup_b": 0x085FD824}):
            with self.subTest(symbols=symbols), self.assertRaisesRegex(ValueError, "unique real owner"):
                symbolic_voicegroup(text, symbols)

    def test_existing_source_edits_are_preserved_for_review(self):
        text = """sSong1_Part0: @ 0x08000000
.byte KEYSH, 0
.byte FINE
.align 2, 0
.globl test_song
test_song: @ 0x08000004
.byte 1, 0, 0, 0
.4byte 0
.4byte sSong1_Part0
"""
        constants = {"KEYSH": 0xBC, "FINE": 0xB1}
        image, _ = source_image(text, BASE, constants)
        edited = Mock()
        edited.read_text.return_value = text.replace("KEYSH, 0", "KEYSH, 1")
        with self.assertRaisesRegex(ValueError, "preserve edits"):
            plan_song(edited, 1, "test_song", image, constants)
        edited.write_text.assert_not_called()


if __name__ == "__main__":
    unittest.main()
