"""Complete retained graphic inputs retain native pixels, palette bits and layout."""
from pathlib import Path
import re
import struct
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
OBJCOPY = ROOT / 'tools/binutils/bin/arm-none-eabi-objcopy'
OBJDUMP = ROOT / 'tools/binutils/bin/arm-none-eabi-objdump'
ASSETS = [('graphics/unused/jp/menu_specialized/tiles_01.png', '.4bpp.lz', [], 140475576, 996, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_01.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_02.png', '.4bpp.lz', [], 140476636, 1228, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_02.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_03.png', '.4bpp.lz', [], 140477896, 732, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_03.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_04.png', '.4bpp.lz', [], 140478692, 1324, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_04.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_05.png', '.4bpp.lz', [], 140480080, 308, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_05.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_06.png', '.4bpp.lz', [], 140480388, 300, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_06.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_07.png', '.4bpp.lz', [], 140480688, 368, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_07.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_08.png', '.4bpp.lz', [], 140481056, 304, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_08.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_09.png', '.4bpp.lz', [], 140481360, 628, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_09.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_10.png', '.4bpp.lz', [], 140481988, 744, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_10.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/tiles_11.png', '.4bpp.lz', [], 140482732, 556, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_11.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/palette_01.pal', '.gbapal', [], 140475544, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_01.pal.gbapal'), ('graphics/unused/jp/menu_specialized/palette_02.pal', '.gbapal', ['-num_colors', '32'], 140476572, 64, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_02.pal_num_colors_32.gbapal'), ('graphics/unused/jp/menu_specialized/palette_03.pal', '.gbapal', [], 140477864, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_03.pal.gbapal'), ('graphics/unused/jp/menu_specialized/palette_05.pal', '.gbapal', ['-num_colors', '32'], 140480016, 64, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_05.pal_num_colors_32.gbapal'), ('graphics/unused/jp/menu_specialized/palette_06.pal', '.gbapal', [], 140484824, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_06.pal.gbapal'), ('graphics/unused/jp/menu_specialized/palette_07.pal', '.gbapal', [], 140484856, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_07.pal.gbapal'), ('graphics/unused/jp/menu_specialized/tiles_12.png', '.4bpp', [], 140484888, 192, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_12.png.4bpp'), ('graphics/unused/jp/menu_specialized/palette_08.pal', '.gbapal', [], 140485080, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_08.pal.gbapal'), ('graphics/unused/jp/menu_specialized/tiles_13.png', '.4bpp', [], 140485112, 128, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_13.png.4bpp'), ('graphics/unused/jp/menu_specialized/tiles_14.png', '.4bpp.lz', [], 140485240, 1208, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_14.png.4bpp.lz'), ('graphics/unused/jp/menu_specialized/palette_09.pal', '.gbapal', [], 140486448, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_09.pal.gbapal'), ('graphics/unused/jp/menu_specialized/tiles_15.png', '.4bpp', [], 140486480, 256, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/tiles_15.png.4bpp'), ('graphics/unused/jp/menu_specialized/palette_10.pal', '.gbapal', [], 140486736, 32, 'src/graphics.o', 'graphics/unused/jp/menu_specialized/palette_10.pal.gbapal'), ('graphics/unused/shadow.png', '.4bpp.lz', [], 146930692, 96, 'src/graphics.o', 'graphics/unused/shadow.png.4bpp.lz'), ('graphics/unused/shadow.png', '.gbapal.lz', [], 146930788, 20, 'src/graphics.o', 'graphics/unused/shadow.png.gbapal.lz'), ('graphics/battle_anims/unused/water_gfx.png', '.4bpp', [], 139917408, 896, 'src/battle_anim_water.o', 'graphics/battle_anims/unused/water_gfx.png.4bpp')]
OBJECTS = [('src/graphics.o', 'sUnusedJpMenuSpecializedPal01', '.rodata.unused_jp_menu_specialized_prefix', 0, 140475544, 32), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles01', '.rodata.unused_jp_menu_specialized_prefix', 32, 140475576, 996), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal02', '.rodata.unused_jp_menu_specialized_prefix', 1028, 140476572, 64), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles02', '.rodata.unused_jp_menu_specialized_prefix', 1092, 140476636, 1228), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal03', '.rodata.unused_jp_menu_specialized_prefix', 2320, 140477864, 32), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles03', '.rodata.unused_jp_menu_specialized_prefix', 2352, 140477896, 732), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal04', '.rodata.unused_jp_menu_specialized_prefix', 3084, 140478628, 64), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles04', '.rodata.unused_jp_menu_specialized_prefix', 3148, 140478692, 1324), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal05', '.rodata.unused_jp_menu_specialized_prefix', 4472, 140480016, 64), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles05', '.rodata.unused_jp_menu_specialized_prefix', 4536, 140480080, 308), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles06', '.rodata.unused_jp_menu_specialized_prefix', 4844, 140480388, 300), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles07', '.rodata.unused_jp_menu_specialized_prefix', 5144, 140480688, 368), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles08', '.rodata.unused_jp_menu_specialized_prefix', 5512, 140481056, 304), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles09', '.rodata.unused_jp_menu_specialized_prefix', 5816, 140481360, 628), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles10', '.rodata.unused_jp_menu_specialized_prefix', 6444, 140481988, 744), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles11', '.rodata.unused_jp_menu_specialized_prefix', 7188, 140482732, 556), ('src/graphics.o', 'gUnusedGfx_Shadow', '.rodata.battle_anim_mask_and_bg_graphics', 11024, 146930692, 96), ('src/graphics.o', 'gUnusedPal_Shadow', '.rodata.battle_anim_mask_and_bg_graphics', 11120, 146930788, 20), ('src/battle_anim_water.o', 'sUnusedWater_Gfx', '.rodata', 0, 139917408, 896), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal06', '.rodata.unused_jp_menu_specialized_middle', 0, 140484824, 32), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal07', '.rodata.unused_jp_menu_specialized_middle', 32, 140484856, 32), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles12', '.rodata.unused_jp_menu_specialized_middle', 64, 140484888, 192), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal08', '.rodata.unused_jp_menu_specialized_middle', 256, 140485080, 32), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles13', '.rodata.unused_jp_menu_specialized_middle', 288, 140485112, 128), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles14', '.rodata.unused_jp_menu_specialized_middle', 416, 140485240, 1208), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal09', '.rodata.unused_jp_menu_specialized_middle', 1624, 140486448, 32), ('src/graphics.o', 'sUnusedJpMenuSpecializedTiles15', '.rodata.unused_jp_menu_specialized_middle', 1656, 140486480, 256), ('src/graphics.o', 'sUnusedJpMenuSpecializedPal10', '.rodata.unused_jp_menu_specialized_middle', 1912, 140486736, 32)]
RESERVED_COLOR_NATIVE_OFFSET = 3084


def native(args):
    return subprocess.run([str(v) for v in args], cwd=ROOT, check=True, capture_output=True).stdout


class RetainedGraphicSourceTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built graphics tool and JP ROM required')
    def test_all_twenty_seven_editable_encodings_reproduce_complete_native_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='retained-graphic-encodings-', dir=scratch) as directory:
            for i, (source, extension, flags, start, size, driver, cache_path) in enumerate(ASSETS):
                with self.subTest(source=source, extension=extension, flags=flags):
                    output = Path(directory) / (str(i) + extension)
                    if extension.endswith('.lz'):
                        raw = Path(directory) / (str(i) + extension[:-3])
                        native([GFX, ROOT / source, raw, *flags])
                        native([GFX, raw, output])
                    else:
                        native([GFX, ROOT / source, output, *flags])
                    self.assertEqual(len(output.read_bytes()), size)
                    self.assertEqual(output.read_bytes(), rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless(
        all((ROOT / 'build/pokeemerald-jp' / driver).is_file()
            for driver in ('src/graphics.o', 'src/battle_anim_water.o')),
        'fresh native objects required')
    def test_all_native_objects_include_palette_reserved_bits_and_nine_contiguous_middle_parts(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        scratch = ROOT / '.tmp/agent-work/tests'
        scratch.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='retained-graphic-native-data-', dir=scratch) as directory:
            sections = {}
            symbol_tables = {}
            for driver, name, section, offset, start, size in OBJECTS:
                with self.subTest(symbol=name):
                    obj = ROOT / 'build/pokeemerald-jp' / driver
                    key = (driver, section)
                    if key not in sections:
                        output = Path(directory) / (str(len(sections)) + '.bin')
                        native([OBJCOPY, '-O', 'binary', '--only-section=' + section, obj, output])
                        sections[key] = output.read_bytes()
                    if driver not in symbol_tables:
                        symbol_tables[driver] = native([OBJDUMP, '-t', obj]).decode()
                    self.assertRegex(symbol_tables[driver],
                                     r'(?m)^' + f'{offset:08x}' + r'\s+[lg]\s+O\s+'
                                     + re.escape(section) + r'\s+' + f'{size:08x}'
                                     + r'\s+' + re.escape(name) + '$')
                    self.assertEqual(sections[key][offset:offset + size],
                                     rom[start - 0x08000000:start - 0x08000000 + size])
            middle = sections[('src/graphics.o', '.rodata.unused_jp_menu_specialized_middle')]
            self.assertEqual(len(middle), 1944)
            self.assertEqual(sum(size for driver, name, section, offset, start, size in OBJECTS
                                 if section == '.rodata.unused_jp_menu_specialized_middle'), 1944)
            self.assertNotIn('sUnusedJpMenuSpecializedSpriteData', symbol_tables['src/graphics.o'])
            prefix = sections[('src/graphics.o', '.rodata.unused_jp_menu_specialized_prefix')]
            words = struct.unpack('<32H', prefix[RESERVED_COLOR_NATIVE_OFFSET:RESERVED_COLOR_NATIVE_OFFSET + 64])
            self.assertEqual([i for i, value in enumerate(words) if value & 0x8000], [0, 1, 17])

    @unittest.skipUnless(
        all((ROOT / 'build/pokeemerald-jp/src' / (name + '.d')).is_file()
            for name in ('graphics', 'battle_anim_water')),
        'native source/cache dependency generation required')
    def test_generated_dependency_outputs_cover_every_asset_and_both_palette_bank_variants(self):
        for name in ('graphics', 'battle_anim_water'):
            deps = (ROOT / 'build/pokeemerald-jp/src' / (name + '.d')).read_text()
            for source, extension, flags, start, size, driver, cache_path in ASSETS:
                if driver != 'src/' + name + '.o':
                    continue
                with self.subTest(source=source, extension=extension, flags=flags):
                    self.assertIn(source, deps)
                    self.assertIn('build/pokeemerald-jp/incgfx/' + cache_path + ':', deps)
            self.assertIn('include/global.h', deps)
            self.assertIn('include/gba/types.h', deps)


if __name__ == '__main__':
    unittest.main()
