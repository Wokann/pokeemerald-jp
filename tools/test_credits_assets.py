"""Complete editable credits palette and ending graphic native pipeline."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
RECORDS = [('graphics/credits/credits.pal', '.gbapal', 140273580, 128), ('graphics/credits/the_end_copyright.png', '.4bpp.lz', 140273708, 1084)]


class CreditsAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_complete_palette_and_ending_graphic_reencode_to_native_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='credits-assets-', dir=scratch) as directory:
            for source, extension, start, size in RECORDS:
                with self.subTest(source=source):
                    output = Path(directory) / (Path(source).name + extension)
                    if extension == '.4bpp.lz':
                        raw = Path(directory) / 'ending.4bpp'
                        subprocess.run([GFX, ROOT / source, raw], check=True, capture_output=True)
                        subprocess.run([GFX, raw, output], check=True, capture_output=True)
                    else:
                        subprocess.run([GFX, ROOT / source, output], check=True, capture_output=True)
                    self.assertEqual(len(output.read_bytes()), size)
                    self.assertEqual(output.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/credits.d').is_file(), 'native dependency generation required')
    def test_generated_dependencies_cover_credits_text_header_and_both_sources(self):
        deps = (ROOT / 'build/pokeemerald-jp/src/credits.d').read_text()
        for source, extension, start, size in RECORDS:
            self.assertIn(source, deps)
            self.assertIn('build/pokeemerald-jp/incgfx/' + source + extension + ':', deps)
        for path in ['include/global.h', 'include/credits.h', 'include/gba/types.h', 'src/data/credits.h']:
            self.assertIn(path, deps)


if __name__ == '__main__':
    unittest.main()
