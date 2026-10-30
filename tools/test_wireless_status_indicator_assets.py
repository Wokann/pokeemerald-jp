"""All wireless status indicator frames preserve the JP native streams."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
RECORDS = [('.gbapal', 137101180, 32), ('.4bpp.lz', 137101212, 292)]
SOURCE = 'graphics/link/wireless_icon.png'


class WirelessStatusIndicatorAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_complete_seven_frame_sheet_and_palette_match_native_rom(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='wireless-indicator-assets-', dir=scratch) as directory:
            for extension, start, size in RECORDS:
                with self.subTest(extension=extension):
                    output = Path(directory) / ('wireless_icon' + extension)
                    if extension == '.4bpp.lz':
                        raw = Path(directory) / 'wireless_icon.4bpp'
                        subprocess.run([GFX, ROOT / SOURCE, raw], check=True, capture_output=True)
                        self.assertEqual(len(raw.read_bytes()), 7 * 128)
                        subprocess.run([GFX, raw, output], check=True, capture_output=True)
                    else:
                        subprocess.run([GFX, ROOT / SOURCE, output], check=True, capture_output=True)
                    self.assertEqual(len(output.read_bytes()), size)
                    self.assertEqual(output.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/link_rfu_3.d').is_file(), 'native dependency generation required')
    def test_native_dependencies_rebuild_both_outputs_from_same_editable_source(self):
        deps = (ROOT / 'build/pokeemerald-jp/src/link_rfu_3.d').read_text()
        self.assertIn(SOURCE, deps)
        for extension, start, size in RECORDS:
            self.assertIn('build/pokeemerald-jp/incgfx/' + SOURCE + extension + ':', deps)
        for path in ['include/global.h', 'include/link_rfu.h', 'include/gba/types.h']:
            self.assertIn(path, deps)


if __name__ == '__main__':
    unittest.main()
