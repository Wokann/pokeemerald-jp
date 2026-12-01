#ifndef GUARD_TEXT_GLYPHS_H
#define GUARD_TEXT_GLYPHS_H

#include "global.h"

// JP glyph-width callbacks keep the shared two-argument interface.
u8 GetLastTextColor(u8 colorType);
void DecompressGlyph_Small(u16 glyphId);
u32 GetGlyphWidth_Small(u16 glyphId, bool32 isJapanese);
void DecompressGlyph_Normal(u16 glyphId);
u32 GetGlyphWidth_Normal(u16 glyphId, bool32 isJapanese);
void DecompressGlyph_Short(u16 glyphId);
u32 GetGlyphWidth_Short(u16 glyphId, bool32 isJapanese);
void DecompressGlyph_ShortCopy1(u16 glyphId);
u32 GetGlyphWidth_ShortCopy1(u16 glyphId, bool32 isJapanese);
void DecompressGlyph_FRLGMale(u16 glyphId);
u32 GetGlyphWidth_FRLGMale(u16 glyphId, bool32 isJapanese);
void DecompressGlyph_FRLGFemale(u16 glyphId);
u32 GetGlyphWidth_FRLGFemale(u16 glyphId, bool32 isJapanese);
void DecompressGlyph_Bold(u16 glyphId);

#endif // GUARD_TEXT_GLYPHS_H
