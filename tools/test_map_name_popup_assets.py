"""Editable six-theme JP map popup graphics and native palette banks."""
from pathlib import Path
import struct
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
NM = ROOT / 'tools/binutils/bin/arm-none-eabi-nm'
RECORDS = [('graphics/map_popup/wood.png', '.4bpp', 139817440, 960), ('graphics/map_popup/wood_outline.png', '.4bpp', 139823200, 960), ('graphics/map_popup/wood.png', '.gbapal', 139828960, 32), ('graphics/map_popup/marble.png', '.4bpp', 139818400, 960), ('graphics/map_popup/marble_outline.png', '.4bpp', 139824160, 960), ('graphics/map_popup/marble_outline.png', '.gbapal', 139828992, 32), ('graphics/map_popup/stone.png', '.4bpp', 139819360, 960), ('graphics/map_popup/stone_outline.png', '.4bpp', 139825120, 960), ('graphics/map_popup/stone_outline.png', '.gbapal', 139829024, 32), ('graphics/map_popup/brick.png', '.4bpp', 139820320, 960), ('graphics/map_popup/brick_outline.png', '.4bpp', 139826080, 960), ('graphics/map_popup/brick_outline.png', '.gbapal', 139829056, 32), ('graphics/map_popup/underwater.png', '.4bpp', 139821280, 960), ('graphics/map_popup/underwater_outline.png', '.4bpp', 139827040, 960), ('graphics/map_popup/underwater_outline.png', '.gbapal', 139829088, 32), ('graphics/map_popup/stone2.png', '.4bpp', 139822240, 960), ('graphics/map_popup/stone2_outline.png', '.4bpp', 139828000, 960), ('graphics/map_popup/stone2_outline.png', '.gbapal', 139829120, 32), ('graphics/map_popup/underwater.pal', '.gbapal', 139829152, 32)]
OBJECTS = [('sMapPopUp_Table', 139817440, 5760), ('sMapPopUp_OutlineTable', 139823200, 5760), ('sMapPopUp_PaletteTable', 139828960, 192), ('sMapPopUp_Palette_Underwater', 139829152, 32)]


class MapNamePopupAssetsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_all_theme_tiles_and_palette_banks_reencode_to_native_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='map-popup-', dir=scratch) as directory:
            for source, extension, start, size in RECORDS:
                with self.subTest(source=source, extension=extension):
                    output = Path(directory) / (Path(source).name + extension)
                    subprocess.run([GFX, ROOT / source, output], check=True, capture_output=True)
                    self.assertEqual(len(output.read_bytes()), size)
                    self.assertEqual(output.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])
                    if extension == '.4bpp':
                        self.assertEqual(struct.unpack('>IIBB', (ROOT / source).read_bytes()[16:26]), (80, 24, 4, 3))

    @unittest.skipUnless(NM.is_file() and (ROOT / 'pokeemerald_jp.elf').is_file(), 'linked JP ELF required')
    def test_original_concatenated_theme_and_palette_objects_keep_native_stride(self):
        output = subprocess.check_output([NM, '-S', '--defined-only', ROOT / 'pokeemerald_jp.elf'], text=True)
        symbols = {}
        for line in output.splitlines():
            words = line.split()
            if len(words) == 4:
                symbols.setdefault(words[3], []).append((int(words[0], 16), int(words[1], 16)))
        for name, start, size in OBJECTS:
            self.assertIn((start, size), symbols[name])
        self.assertEqual([row[2] for row in OBJECTS], [6 * 960, 6 * 960, 6 * 32, 32])

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/map_name_popup.d').is_file(), 'native dependency generation required')
    def test_native_dependencies_cover_every_editable_image_and_palette_output(self):
        dependencies = (ROOT / 'build/pokeemerald-jp/src/map_name_popup.d').read_text()
        for source, extension, start, size in RECORDS:
            self.assertIn(source, dependencies)
            self.assertIn('build/pokeemerald-jp/incgfx/' + source + extension + ':', dependencies)
        for path in ['include/global.h', 'include/map_name_popup.h', 'include/gba/types.h']:
            self.assertIn(path, dependencies)


if __name__ == '__main__':
    unittest.main()
