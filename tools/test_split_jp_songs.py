"""Regression checks for physical song and adjacent library ownership."""
import unittest
from split_jp_songs import song_source_bounds


class SongSourceBoundsTests(unittest.TestCase):
    def source(self):
        return """sSong558_Part0: @ 0x0890EC00
    .byte FINE
    .align 2, 0
mus_rg_teachy_tv_menu: @ 0x0890ECBC
    .byte 0x04, 0x00, 0x00, 0xB2
    .4byte voicegroup
    .4byte track0, track1, track2, track3
"""

    def bounds(self, text):
        return song_source_bounds(text, 558, "mus_rg_teachy_tv_menu")

    def test_last_song_stops_before_flash_pointer_copies(self):
        self.assertEqual(self.bounds(self.source()), (0x0890EC00, 0x0890ECBC, 0x0890ECD4))

    def test_accepts_canonical_track_entry_label(self):
        self.assertEqual(self.bounds(self.source().replace("sSong558_Part0", "mus_rg_teachy_tv_menu_1")),
                         (0x0890EC00, 0x0890ECBC, 0x0890ECD4))

    def test_rejects_hidden_library_bytes(self):
        with self.assertRaisesRegex(SystemExit, "raw ROM bytes"):
            self.bounds(self.source() + '\t.incbin "baserom_jp.gba", 0x90ECD4, 0x80\n')

    def test_rejects_duplicate_or_unaligned_header(self):
        for text in (self.source() + self.source(), self.source().replace("0x0890ECBC", "0x0890ECBD")):
            with self.subTest(text=text), self.assertRaises(SystemExit):
                self.bounds(text)

    def test_rejects_incomplete_track_pointer_array(self):
        with self.assertRaisesRegex(SystemExit, "pointer count"):
            self.bounds(self.source().replace("track2, track3", "track2"))


if __name__ == "__main__":
    unittest.main()
