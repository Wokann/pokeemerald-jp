#include "global.h"
#include "link_graphics.h"

const u16 gWirelessLinkDisplayPal[] = INCGFX_U16("graphics/link/wireless_display.png", ".gbapal");
const u32 gWirelessLinkDisplayGfx[] = INCGFX_U32("graphics/link/wireless_display.png", ".4bpp.lz");
const u32 gWirelessLinkDisplayTilemap[] = INCGFX_U32("graphics/link/wireless_display.bin", ".lz");
const u16 gLinkTestDigitsPal[] = INCGFX_U16("graphics/link/test_digits.png", ".gbapal");
const u16 gLinkTestDigitsGfx[] = INCGFX_U16("graphics/link/test_digits.png", ".4bpp");

// Retained JP link-test status messages, each with its original alignment.
static const u8 sUnusedLinkTestText0[] ALIGNED(4) = _("せつぞく　ちゅうです");
static const u8 sUnusedLinkTestText1[] ALIGNED(4) = _("せつぞく　できません");
static const u8 sUnusedLinkTestText2[] ALIGNED(4) = _("かくにん　ちゅうです");
static const u8 sUnusedLinkTestText3[] ALIGNED(4) = _("かくにん　できました");
static const u8 sUnusedLinkTestText4[] ALIGNED(4) = _("かくにん　できません");
static const u8 sUnusedLinkTestText5[] ALIGNED(4) = _("かくにん　を　かくにん");
static const u8 sUnusedLinkTestText6[] ALIGNED(4) = _("かくにん　は　しっぱい");
