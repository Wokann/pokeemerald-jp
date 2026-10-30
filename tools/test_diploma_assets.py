"""Editable JP Pokédex diploma assets and their actual two-screen BG format."""
from pathlib import Path
import struct
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
RECORDS = [('graphics/diploma/national.pal', '.gbapal', 140278324, 32), ('graphics/diploma/hoenn.pal', '.gbapal', 140278356, 32), ('graphics/diploma/tilemap.bin', '.lz', 140278388, 1852), ('graphics/diploma/tiles.png', '.4bpp.lz', 140280240, 2552)]


class DiplomaAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_all_four_source_encodings_match_original_native_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='diploma-assets-', dir=scratch) as directory:
            for source, extension, start, size in RECORDS:
                with self.subTest(source=source):
                    target = Path(directory) / (Path(source).name + extension)
                    if extension == '.4bpp.lz':
                        raw = Path(directory) / 'tiles.4bpp'
                        subprocess.run([GFX, ROOT / source, raw], check=True, capture_output=True)
                        subprocess.run([GFX, raw, target], check=True, capture_output=True)
                    else:
                        subprocess.run([GFX, ROOT / source, target], check=True, capture_output=True)
                    self.assertEqual(len(target.read_bytes()), size)
                    self.assertEqual(target.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    def test_two_screen_tilemap_uses_the_full_tile_bank_and_both_palette_banks(self):
        data = (ROOT / 'graphics/diploma/tilemap.bin').read_bytes()
        self.assertEqual(len(data), 2 * 32 * 32 * 2)
        entries = struct.unpack('<2048H', data)
        self.assertEqual({value >> 12 for value in entries}, {0, 1})
        self.assertEqual(max(value & 0x3FF for value in entries), 207)
        self.assertTrue(all((value & 0x3FF) < 208 for value in entries))
        image = (ROOT / 'graphics/diploma/tiles.png').read_bytes()
        self.assertEqual(struct.unpack('>IIBB', image[16:26]), (128, 104, 4, 3))

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/diploma.d').is_file(), 'native dependency generation required')
    def test_generated_cache_dependencies_cover_all_four_editable_sources(self):
        deps = (ROOT / 'build/pokeemerald-jp/src/diploma.d').read_text()
        for source, extension, start, size in RECORDS:
            self.assertIn(source, deps)
            self.assertIn('build/pokeemerald-jp/incgfx/' + source + extension + ':', deps)
        for header in ['include/global.h', 'include/diploma.h', 'include/gba/types.h']:
            self.assertIn(header, deps)


if __name__ == '__main__':
    unittest.main()
