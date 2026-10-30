"""All three overworld emotion icons retain JP native graphics and build inputs."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
RECORDS = [('graphics/field_effects/pics/emotion_exclamation.png', 139637336, 128), ('graphics/field_effects/pics/emotion_question.png', 139637464, 128), ('graphics/field_effects/pics/emotion_heart.png', 139637592, 128)]


class OverworldEmotionAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_all_three_canonical_pngs_reencode_to_complete_native_icon_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='emotion-assets-', dir=scratch) as directory:
            for source, start, size in RECORDS:
                with self.subTest(source=source):
                    output = Path(directory) / (Path(source).name + '.4bpp')
                    subprocess.run([GFX, ROOT / source, output], check=True, capture_output=True)
                    self.assertEqual(len(output.read_bytes()), size)
                    self.assertEqual(output.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/trainer_see.d').is_file(), 'native dependency generation required')
    def test_native_dependencies_cover_every_icon_source_and_cache_output(self):
        deps = (ROOT / 'build/pokeemerald-jp/src/trainer_see.d').read_text()
        for source, start, size in RECORDS:
            self.assertIn(source, deps)
            self.assertIn('build/pokeemerald-jp/incgfx/' + source + '.4bpp:', deps)
        for path in ['include/global.h', 'include/trainer_see.h', 'include/gba/types.h']:
            self.assertIn(path, deps)


if __name__ == '__main__':
    unittest.main()
