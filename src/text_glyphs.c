#include "global.h"
#include "fonts.h"
#include "text.h"
#include "text_glyphs.h"

// JP places the private bold table after the shared font unit.
static const u16 sFontBoldJapaneseGlyphs[] = INCGFX_U16("graphics/fonts/japanese_bold.png", ".hwjpnfont");

void DecompressGlyph_Small(u16 glyphId)
{
    const u8 *glyphs = ((const u8 *)gFontSmallJapaneseGlyphs) + (0x200 * (glyphId >> 4)) + (0x10 * (glyphId & 0xF));
    DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
    DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
    gCurGlyph.width = 8;
    gCurGlyph.height = 12;
}

u32 GetGlyphWidth_Small(u16 glyphId, bool32 isJapanese)
{
    return 8;
}

void DecompressGlyph_Normal(u16 glyphId)
{
    const u8 *glyphs = ((const u8 *)gFontNormalJapaneseGlyphs) + (0x200 * (glyphId >> 4)) + (0x10 * (glyphId & 0xF));
    DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
    DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
    gCurGlyph.width = 8;
    gCurGlyph.height = 16;
}

u32 GetGlyphWidth_Normal(u16 glyphId, bool32 isJapanese)
{
    return 8;
}

void DecompressGlyph_Short(u16 glyphId)
{
    if (glyphId == 0)
    {
        u8 color = GetLastTextColor(2);
        s32 i = 0;
        u8 *buf = (u8 *)gCurGlyph.gfxBufferTop;
        u32 v = (color << 4) | color;
        for (; i < 0x80; i++)
        {
            *(u8 *)((u32)i + (u32)buf) = v;
            gCurGlyph.width = 10;
            gCurGlyph.height = 12;
        }
    }
    else
    {
        u32 hi = (glyphId >> 3) * 0x200;
        u32 lo = (glyphId & 7) * 0x20;
        const u8 *glyphs = ((const u8 *)gFontShortJapaneseGlyphs) + hi + lo;
        DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
        DecompressGlyphTile(glyphs + 0x10, (u8 *)gCurGlyph.gfxBufferTop + 0x20);
        DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
        DecompressGlyphTile(glyphs + 0x110, (u8 *)gCurGlyph.gfxBufferBottom + 0x20);
        gCurGlyph.width = gFontShortJapaneseGlyphWidths[glyphId];
        gCurGlyph.height = 12;
    }
}

u32 GetGlyphWidth_Short(u16 glyphId, bool32 isJapanese)
{
    if (glyphId == 0)
        return 10;
    return gFontShortJapaneseGlyphWidths[glyphId];
}

void DecompressGlyph_ShortCopy1(u16 glyphId)
{
    if (glyphId == 0)
    {
        u8 color = GetLastTextColor(2);
        s32 i = 0;
        u8 *buf = (u8 *)gCurGlyph.gfxBufferTop;
        u32 v = (color << 4) | color;
        for (; i < 0x80; i++)
        {
            *(u8 *)((u32)i + (u32)buf) = v;
            gCurGlyph.width = 10;
            gCurGlyph.height = 12;
        }
    }
    else
    {
        u32 hi = (glyphId >> 3) * 0x200;
        u32 lo = (glyphId & 7) * 0x20;
        const u8 *glyphs = ((const u8 *)gFontShortJapaneseGlyphs) + hi + lo;
        DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
        DecompressGlyphTile(glyphs + 0x10, (u8 *)gCurGlyph.gfxBufferTop + 0x20);
        DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
        DecompressGlyphTile(glyphs + 0x110, (u8 *)gCurGlyph.gfxBufferBottom + 0x20);
        gCurGlyph.width = 10;
        gCurGlyph.height = 12;
    }
}

u32 GetGlyphWidth_ShortCopy1(u16 glyphId, bool32 isJapanese)
{
    return 10;
}

void DecompressGlyph_FRLGMale(u16 glyphId)
{
    if (glyphId == 0)
    {
        u8 color = GetLastTextColor(2);
        s32 i = 0;
        u8 *buf = (u8 *)gCurGlyph.gfxBufferTop;
        u32 v = (color << 4) | color;
        for (; i < 0x80; i++)
        {
            *(u8 *)((u32)i + (u32)buf) = v;
            gCurGlyph.width = 10;
            gCurGlyph.height = 12;
        }
    }
    else
    {
        u32 hi = (glyphId >> 3) * 0x200;
        u32 lo = (glyphId & 7) * 0x20;
        const u8 *glyphs = ((const u8 *)gFontFRLGMaleJapaneseGlyphs) + hi + lo;
        DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
        DecompressGlyphTile(glyphs + 0x10, (u8 *)gCurGlyph.gfxBufferTop + 0x20);
        DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
        DecompressGlyphTile(glyphs + 0x110, (u8 *)gCurGlyph.gfxBufferBottom + 0x20);
        gCurGlyph.width = gFontFRLGMaleJapaneseGlyphWidths[glyphId];
        gCurGlyph.height = 12;
    }
}

u32 GetGlyphWidth_FRLGMale(u16 glyphId, bool32 isJapanese)
{
    if (glyphId == 0)
        return 10;
    return gFontFRLGMaleJapaneseGlyphWidths[glyphId];
}

void DecompressGlyph_FRLGFemale(u16 glyphId)
{
    if (glyphId == 0)
    {
        u8 color = GetLastTextColor(2);
        s32 i = 0;
        u8 *buf = (u8 *)gCurGlyph.gfxBufferTop;
        u32 v = (color << 4) | color;
        for (; i < 0x80; i++)
        {
            *(u8 *)((u32)i + (u32)buf) = v;
            gCurGlyph.width = 10;
            gCurGlyph.height = 12;
        }
    }
    else
    {
        u32 hi = (glyphId >> 3) * 0x200;
        u32 lo = (glyphId & 7) * 0x20;
        const u8 *glyphs = ((const u8 *)gFontFRLGFemaleJapaneseGlyphs) + hi + lo;
        DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
        DecompressGlyphTile(glyphs + 0x10, (u8 *)gCurGlyph.gfxBufferTop + 0x20);
        DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
        DecompressGlyphTile(glyphs + 0x110, (u8 *)gCurGlyph.gfxBufferBottom + 0x20);
        gCurGlyph.width = gFontFRLGFemaleJapaneseGlyphWidths[glyphId];
        gCurGlyph.height = 12;
    }
}

u32 GetGlyphWidth_FRLGFemale(u16 glyphId, bool32 isJapanese)
{
    if (glyphId == 0)
        return 10;
    return gFontFRLGFemaleJapaneseGlyphWidths[glyphId];
}

void DecompressGlyph_Bold(u16 glyphId)
{
    const u8 *glyphs = ((const u8 *)sFontBoldJapaneseGlyphs) + (0x200 * (glyphId >> 4)) + (0x10 * (glyphId & 0xF));
    DecompressGlyphTile(glyphs, gCurGlyph.gfxBufferTop);
    DecompressGlyphTile(glyphs + 0x100, gCurGlyph.gfxBufferBottom);
    gCurGlyph.width = 8;
    gCurGlyph.height = 12;
}
