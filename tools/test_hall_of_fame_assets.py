"""Hall of Fame title and shared confetti use the exact native image limits."""
from pathlib import Path
import shlex
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
RECORDS = [('src/hall_of_fame.o', 'graphics/misc/japanese_hof.png', '.gbapal', '', 'graphics/misc/japanese_hof.png.gbapal', 140273060, 32), ('src/hall_of_fame.o', 'graphics/misc/japanese_hof.png', '.4bpp.lz', '-num_tiles 29 -Wnum_tiles', 'graphics/misc/japanese_hof.png_num_tiles_29__Wnum_tiles.4bpp.lz', 140273092, 460), ('src/graphics.o', 'graphics/misc/confetti.png', '.4bpp.lz', '', 'graphics/misc/confetti.png.4bpp.lz', 146986188, 288), ('src/graphics.o', 'graphics/misc/confetti.png', '.gbapal.lz', '', 'graphics/misc/confetti.png.gbapal.lz', 146986476, 40)]


class HallOfFameAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_all_four_title_and_shared_confetti_encodings_match_native_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='hof-assets-', dir=scratch) as directory:
            for driver, source, extension, options, cache, start, size in RECORDS:
                with self.subTest(source=source, extension=extension):
                    target = Path(directory) / (Path(source).name + extension)
                    if extension.endswith('.lz'):
                        raw = Path(directory) / (Path(source).name + extension[:-3])
                        subprocess.run([GFX, ROOT / source, raw, *shlex.split(options)], check=True, capture_output=True)
                        subprocess.run([GFX, raw, target], check=True, capture_output=True)
                    else:
                        subprocess.run([GFX, ROOT / source, target, *shlex.split(options)], check=True, capture_output=True)
                    self.assertEqual(len(target.read_bytes()), size)
                    self.assertEqual(target.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/hall_of_fame.d').is_file(), 'native dependency generation required')
    def test_native_cache_dependencies_include_the_exact_twenty_nine_tile_variant(self):
        deps = {}
        for driver, source, extension, options, cache, start, size in RECORDS:
            if driver not in deps:
                deps[driver] = (ROOT / 'build/pokeemerald-jp' / Path(driver).with_suffix('.d')).read_text()
            self.assertIn(source, deps[driver])
            self.assertIn('build/pokeemerald-jp/incgfx/' + cache + ':', deps[driver])
        title = next(row for row in RECORDS if row[2] == '.4bpp.lz' and 'japanese_hof' in row[1])
        self.assertEqual(title[3], '-num_tiles 29 -Wnum_tiles')


if __name__ == '__main__':
    unittest.main()
