"""JP Braille font and the complete six-screen Berry Fix graphic owner."""
from pathlib import Path
import re
import struct
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
GFX = ROOT / 'tools/gbagfx/gbagfx'
NM = ROOT / 'tools/binutils/bin/arm-none-eabi-nm'
RECORDS = [('sFont_Braille', 'graphics/fonts/braille.png', '.fwjpnfont', 140384736, 4096), ('gBerryFixGbaConnect_Pal', 'graphics/berry_fix/gba_connect.png', '.gbapal', 140388832, 64), ('gBerryFixGbaConnect_Gfx', 'graphics/berry_fix/gba_connect.png', '.4bpp.lz', 140388896, 3056), ('gBerryFixGbaConnect_Tilemap', 'graphics/berry_fix/gba_connect.bin', '.lz', 140391952, 800), ('gBerryFixGameboyLogo_Pal', 'graphics/berry_fix/logo.png', '.gbapal', 140392752, 96), ('gBerryFixGameboyLogo_Gfx', 'graphics/berry_fix/logo.png', '.4bpp.lz', 140392848, 2820), ('gBerryFixGameboyLogo_Tilemap', 'graphics/berry_fix/logo.bin', '.lz', 140395668, 764), ('gBerryFixGbaTransfer_Pal', 'graphics/berry_fix/gba_transfer.png', '.gbapal', 140396432, 64), ('gBerryFixGbaTransfer_Gfx', 'graphics/berry_fix/gba_transfer.png', '.4bpp.lz', 140396496, 2312), ('gBerryFixGbaTransfer_Tilemap', 'graphics/berry_fix/gba_transfer.bin', '.lz', 140398808, 644), ('gBerryFixGbaTransferHighlight_Pal', 'graphics/berry_fix/gba_transfer_highlight.png', '.gbapal', 140399452, 64), ('gBerryFixGbaTransferHighlight_Gfx', 'graphics/berry_fix/gba_transfer_highlight.png', '.4bpp.lz', 140399516, 2096), ('gBerryFixGbaTransferHighlight_Tilemap', 'graphics/berry_fix/gba_transfer_highlight.bin', '.lz', 140401612, 604), ('gBerryFixGbaTransferError_Pal', 'graphics/berry_fix/gba_transfer_error.png', '.gbapal', 140402216, 64), ('gBerryFixGbaTransferError_Gfx', 'graphics/berry_fix/gba_transfer_error.png', '.4bpp.lz', 140402280, 2276), ('gBerryFixGbaTransferError_Tilemap', 'graphics/berry_fix/gba_transfer_error.bin', '.lz', 140404556, 604), ('gBerryFixWindow_Pal', 'graphics/berry_fix/window.png', '.gbapal', 140405160, 64), ('gBerryFixWindow_Gfx', 'graphics/berry_fix/window.png', '.4bpp.lz', 140405224, 1684), ('gBerryFixWindow_Tilemap', 'graphics/berry_fix/window.bin', '.lz', 140406908, 616)]


def convert(source, extension, directory):
    path = ROOT / source
    target = directory / (path.name + extension)
    if extension == '.4bpp.lz':
        raw = directory / (path.name + '.4bpp')
        subprocess.run([GFX, path, raw], check=True, capture_output=True)
        subprocess.run([GFX, raw, target], check=True, capture_output=True)
    else:
        subprocess.run([GFX, path, target], check=True, capture_output=True)
    return target.read_bytes()


class BerryFixGraphicsTests(unittest.TestCase):
    @unittest.skipUnless(GFX.is_file() and (ROOT / 'baserom_jp.gba').is_file(), 'built gfx tool and JP ROM required')
    def test_font_and_all_eighteen_graphics_reencode_to_original_spans(self):
        rom = (ROOT / 'baserom_jp.gba').read_bytes()
        temporary_root = ROOT / '.tmp/agent-work/tests'
        temporary_root.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix='braille-berry-graphics-', dir=temporary_root) as directory:
            for name, source, extension, start, size in RECORDS:
                with self.subTest(symbol=name):
                    actual = convert(source, extension, Path(directory))
                    self.assertEqual(len(actual), size)
                    self.assertEqual(actual, rom[start - 0x08000000:start - 0x08000000 + size])

    @unittest.skipUnless(NM.is_file() and (ROOT / 'pokeemerald_jp.elf').is_file(), 'linked JP ELF required')
    def test_real_named_objects_and_all_six_descriptor_rows_keep_native_addresses(self):
        output = subprocess.check_output([NM, '-S', '--defined-only', ROOT / 'pokeemerald_jp.elf'], text=True)
        symbols = {}
        for line in output.splitlines():
            words = line.split()
            if len(words) == 4:
                symbols.setdefault(words[3], []).append((int(words[0], 16), int(words[1], 16)))
        for name, source, extension, start, size in RECORDS:
            self.assertIn((start, size), symbols[name])
        self.assertIn((0x085E72E4, 72), symbols['sBerryFixGraphics'])
        expected = []
        for i in range(1, 19, 3):
            palette, graphics, tilemap = RECORDS[i:i + 3]
            expected.extend((graphics[3], tilemap[3], palette[3]))
        rom = (ROOT / 'pokeemerald_jp.gba').read_bytes()
        self.assertEqual(struct.unpack_from('<18I', rom, 0x5E72E4), tuple(expected))

    def test_final_source_owners_keep_the_font_separate_from_screen_resources(self):
        self.assertFalse((ROOT / 'graphics/fonts/braille.bin').exists())
        braille = (ROOT / 'src/braille.c').read_text()
        graphics = (ROOT / 'src/graphics.c').read_text()
        table = (ROOT / 'src/berry_fix_graphics.c').read_text()
        header = (ROOT / 'src/data/graphics/berry_fix.h').read_text()
        self.assertIn('INCGFX_U16("graphics/fonts/braille.png", ".fwjpnfont")', braille)
        self.assertIn('#include "data/graphics/berry_fix.h"', graphics)
        names = re.findall(r'^BERRY_FIX_GRAPHICS_DATA const u(?:16|32) (\w+)\[\]', header, re.M)
        self.assertEqual(set(names), {row[0] for row in RECORDS[1:]})
        self.assertNotRegex(table, r'\(const u(?:16|32) \*\)0x08')
        self.assertNotIn('.set ', header)
        linker = (ROOT / 'ld_script_jp.txt').read_text()
        owners = ['src/braille.o(.rodata);', 'src/graphics.o(.rodata.berry_fix_graphics);',
                  'src/berry_fix_graphics.o(.rodata.berry_fix_graphics_data);']
        self.assertEqual([linker.count(v) for v in owners], [1, 1, 1])
        self.assertEqual([linker.index(v) for v in owners], sorted(linker.index(v) for v in owners))

    @unittest.skipUnless((ROOT / 'build/pokeemerald-jp/src/braille.d').is_file(), 'clean native dependency generation required')
    def test_generated_dependencies_cover_the_font_and_all_six_screen_sources(self):
        braille = (ROOT / 'build/pokeemerald-jp/src/braille.d').read_text()
        graphics = (ROOT / 'build/pokeemerald-jp/src/graphics.d').read_text()
        self.assertIn('src/data/graphics/berry_fix.h', graphics)
        for name, source, extension, start, size in RECORDS:
            deps = braille if name == 'sFont_Braille' else graphics
            self.assertIn('build/pokeemerald-jp/incgfx/' + source + extension + ':', deps)
            self.assertIn(source, deps)
        self.assertIn('-include $(C_BUILDDIR)/braille.d', (ROOT / 'Makefile').read_text())


if __name__ == '__main__':
    unittest.main()
