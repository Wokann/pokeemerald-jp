"""All remaining common interface resources use editable native sources."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
RECORDS = [('src/graphics.o', 'graphics/interface/menu_info1.pal', '.gbapal', 140344280, 32), ('src/graphics.o', 'graphics/interface/menu_info2.pal', '.gbapal', 140344312, 32), ('src/graphics.o', 'graphics/interface/menu_info3.pal', '.gbapal', 140344344, 32), ('src/graphics.o', 'graphics/interface/menu_info.png', '.4bpp', 140344376, 8192), ('src/graphics.o', 'graphics/interface/swap_line.png', '.4bpp.lz', 148484452, 64), ('src/graphics.o', 'graphics/interface/swap_line.png', '.gbapal.lz', 148484516, 16), ('src/menu.o', 'graphics/interface/std_menu.pal', '.gbapal', 140344068, 32), ('src/move_relearner.o', 'graphics/interface/ui_learn_move.png', '.gbapal', 140171264, 32), ('src/move_relearner.o', 'graphics/interface/ui_learn_move.png', '.4bpp', 140171296, 384), ('src/option_menu.o', 'graphics/interface/option_menu_text.pal', '.gbapal', 139686576, 32), ('src/option_menu.o', 'graphics/interface/option_menu_equals_sign.png', '.4bpp', 139686608, 64)]


class CommonInterfaceAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_all_eleven_native_source_encodings_preserve_original_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='common-interface-', dir=scratch) as directory:
            for driver, source, extension, start, size in RECORDS:
                with self.subTest(driver=driver, source=source, extension=extension):
                    stem = Path(driver).stem + '-' + Path(source).name
                    target = Path(directory) / (stem + extension)
                    if extension.endswith('.lz'):
                        raw = Path(directory) / (stem + extension[:-3])
                        subprocess.run([GFX, ROOT / source, raw], check=True, capture_output=True)
                        subprocess.run([GFX, raw, target], check=True, capture_output=True)
                    else:
                        subprocess.run([GFX, ROOT / source, target], check=True, capture_output=True)
                    self.assertEqual(len(target.read_bytes()), size)
                    self.assertEqual(target.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/option_menu.d').is_file(), 'native dependency generation required')
    def test_each_module_tracks_its_actual_editable_source_and_native_cache_outputs(self):
        dependencies = {}
        for driver, source, extension, start, size in RECORDS:
            if driver not in dependencies:
                path = ROOT / 'build/pokeemerald-jp' / Path(driver).with_suffix('.d')
                dependencies[driver] = path.read_text()
            text = dependencies[driver]
            self.assertIn(source, text)
            self.assertIn('build/pokeemerald-jp/incgfx/' + source + extension + ':', text)
            self.assertIn('include/global.h', text)
            self.assertIn('include/gba/types.h', text)


if __name__ == '__main__':
    unittest.main()
