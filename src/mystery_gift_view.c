#include "global.h"
#include "bg.h"
#include "decompress.h"
#include "gpu_regs.h"
#include "malloc.h"
#include "menu.h"
#include "list_menu.h"
#include "palette.h"
#include "pokemon_icon.h"
#include "string_util.h"
#include "text.h"
#include "text_window.h"
#include "mystery_gift.h"
#include "mystery_gift_menu.h"
#include "constants/mystery_gift.h"

#define TAG_STAMP_SHADOW 0x8000

struct WonderGraphics
{
    u8 titleTextPal:4;
    u8 bodyTextPal:4;
    u8 footerTextPal:4;
    u8 stampShadowPal:4;
    const u32 *tiles;
    const u32 *map;
    const u16 *pal;
};

enum {
    CARD_WIN_HEADER,
    CARD_WIN_BODY,
    CARD_WIN_FOOTER,
    CARD_WIN_COUNT
};

struct CardStatTextData
{
    u8 width; // 0x00
    u8 nameText[0x15]; // 0x01
    u8 statText[4]; // 0x16
    u8 pad[2]; // 0x1A
};

struct WonderCardData
{
    struct WonderCard card; // 0x000
    struct WonderCardMetadata cardMetadata; // 0x0A4
    const struct WonderGraphics *gfx; // 0x0C8
    u8 enterExitState; // 0x0CC
    u8 statDisplayIndex; // 0x0CD
    u16 windowIds[CARD_WIN_COUNT]; // 0x0CE
    u8 monIconSpriteId; // 0x0D4
    u8 stampSpriteIds[MAX_STAMP_CARD_STAMPS][2]; // 0x0D5: [i][0] shadow, [i][1] mon
    u8 titleText[WONDER_CARD_TITLE_LENGTH + 1]; // 0x0E3
    u8 subtitleText[WONDER_CARD_SUBTITLE_LENGTH + 1]; // 0x0F6
    u8 idNumberText[7]; // 0x104
    u8 bodyText[WONDER_CARD_BODY_TEXT_LINES][WONDER_CARD_BODY_LENGTH + 1]; // 0x10B
    u8 footerLine1Text[WONDER_CARD_FOOTER_LENGTH + 1]; // 0x15F
    u8 footerLine2Text[WONDER_CARD_FOOTER_LENGTH + 1]; // 0x174
    u8 padding[3]; // 0x189
    struct CardStatTextData statTextData[8]; // 0x18C
    u8 bgTilemapBuffer[0x1000]; // 0x26C
};

struct WonderNewsData
{
    struct WonderNews news; // 0x000
    const struct WonderGraphics *gfx; // 0x0E0
    u8 arrowsRemoved:1; // 0x0E4 bit 0
    u8 enterExitState:7; // 0x0E4 bits 1-7
    u8 arrowTaskId; // 0x0E5
    bool8 scrolling:1; // 0x0E6 bit 0
    u8 scrollIncrement:7; // 0x0E6 bits 1-7
    bool8 scrollingDown:1; // 0x0E7 bit 0
    u8 scrollTotal:7; // 0x0E7 bits 1-7
    u16 scrollEnd; // 0x0E8
    u16 scrollOffset; // 0x0EA
    u16 windowIds[2]; // 0x0EC
    u16 unk_F0; // 0x0F0
    u8 titleText[WONDER_NEWS_TEXT_LENGTH + 1]; // 0x0F2
    u8 bodyText[WONDER_NEWS_BODY_TEXT_LINES][WONDER_NEWS_TEXT_LENGTH + 1]; // 0x107
    u8 unk_1D9[3]; // 0x1D9
    u8 unk_1DC[8]; // 0x1DC (scroll arrow template data)
    u16 unk_1E4; // 0x1E4 (body line count beyond 7)
    u8 unk_1E6[6]; // 0x1E6
    u8 bgTilemapBuffer[0x1000]; // 0x1EC
};

extern EWRAM_DATA struct WonderCardData *gWonderCardData; // 0x02022928
extern EWRAM_DATA struct WonderNewsData *gWonderNewsData; // 0x0202292C
extern const struct OamData gOamData_AffineOff_ObjNormal_32x16;

static const struct WonderGraphics sCardGraphics[];
static const struct WonderGraphics sNewsGraphics[];
static const struct ScrollArrowsTemplate sNews_ArrowsTemplate;
static const u8 sCard_TextColorTable[][3]; // card text color table (3-byte entries)
static const u8 sCard_FooterTextOffsets[]; // card footer text offsets
static const struct WindowTemplate sCard_WindowTemplates[];
static const struct CompressedSpriteSheet sSpriteSheet_StampShadow;
static const struct SpritePalette sSpritePalettes_StampShadow[];
static const struct SpriteTemplate sSpriteTemplate_StampShadow;
static const u8 sNews_TextColorTable[][3];
static const struct WindowTemplate sNews_WindowTemplates[];
bool32 InitWonderCardResources(struct WonderCard *card, struct WonderCardMetadata *metadata)
{
    if (card == NULL || metadata == NULL)
        return FALSE;
    gWonderCardData = AllocZeroed(sizeof(*gWonderCardData));
    if (gWonderCardData == NULL)
        return FALSE;
    memcpy(&gWonderCardData->card, card, sizeof(struct WonderCard));
    gWonderCardData->cardMetadata = *metadata;
    if (gWonderCardData->card.bgType >= NUM_WONDER_BGS)
        gWonderCardData->card.bgType = 0;
    if (gWonderCardData->card.type >= CARD_TYPE_COUNT)
        gWonderCardData->card.type = 0;
    if (gWonderCardData->card.maxStamps > MAX_STAMP_CARD_STAMPS)
        gWonderCardData->card.maxStamps = 0;
    gWonderCardData->gfx = &sCardGraphics[gWonderCardData->card.bgType];
    return TRUE;
}

void DestroyWonderCardResources(void)
{
    if (gWonderCardData != NULL)
    {
        memset(gWonderCardData, 0, sizeof(*gWonderCardData));
        Free(gWonderCardData);
        gWonderCardData = NULL;
    }
}

static void BufferCardText(void)
{
    u16 i = 0;
    u16 charsUntilStat;
    u16 stats[3] = {0, 0, 0};

    memcpy(gWonderCardData->titleText, gWonderCardData->card.titleText, WONDER_CARD_TITLE_LENGTH);
    gWonderCardData->titleText[WONDER_CARD_TITLE_LENGTH] = EOS;
    memcpy(gWonderCardData->subtitleText, gWonderCardData->card.subtitleText, WONDER_CARD_SUBTITLE_LENGTH);
    gWonderCardData->subtitleText[WONDER_CARD_SUBTITLE_LENGTH] = EOS;

    if (gWonderCardData->card.idNumber > 999999)
        gWonderCardData->card.idNumber = 999999;
    ConvertIntToDecimalStringN(gWonderCardData->idNumberText, gWonderCardData->card.idNumber, STR_CONV_MODE_LEFT_ALIGN, 6);

    for (i = 0; i < WONDER_CARD_BODY_TEXT_LINES; i++)
    {
        memcpy(gWonderCardData->bodyText[i], gWonderCardData->card.bodyText[i], WONDER_CARD_BODY_LENGTH);
        gWonderCardData->bodyText[i][WONDER_CARD_BODY_LENGTH] = EOS;
    }

    memcpy(gWonderCardData->footerLine1Text, gWonderCardData->card.footerLine1Text, WONDER_CARD_FOOTER_LENGTH);
    gWonderCardData->footerLine1Text[WONDER_CARD_FOOTER_LENGTH] = EOS;

    switch (gWonderCardData->card.type)
    {
    case CARD_TYPE_GIFT:
        memcpy(gWonderCardData->footerLine2Text, gWonderCardData->card.footerLine2Text, WONDER_CARD_FOOTER_LENGTH);
        gWonderCardData->footerLine2Text[WONDER_CARD_FOOTER_LENGTH] |= EOS;
        break;
    case CARD_TYPE_STAMP:
        gWonderCardData->footerLine2Text[0] |= EOS;
        break;
    case CARD_TYPE_LINK_STAT:
        gWonderCardData->footerLine2Text[0] |= EOS;
        stats[0] = gWonderCardData->cardMetadata.battlesWon < MAX_WONDER_CARD_STAT ? gWonderCardData->cardMetadata.battlesWon : MAX_WONDER_CARD_STAT;
        stats[1] = gWonderCardData->cardMetadata.battlesLost < MAX_WONDER_CARD_STAT ? gWonderCardData->cardMetadata.battlesLost : MAX_WONDER_CARD_STAT;
        stats[2] = gWonderCardData->cardMetadata.numTrades < MAX_WONDER_CARD_STAT ? gWonderCardData->cardMetadata.numTrades : MAX_WONDER_CARD_STAT;

        for (i = 0; i < ARRAY_COUNT(gWonderCardData->statTextData); i++)
        {
            memset(gWonderCardData->statTextData[i].statText, EOS, sizeof(gWonderCardData->statTextData[i].statText));
            memset(gWonderCardData->statTextData[i].nameText, EOS, sizeof(gWonderCardData->statTextData[i].nameText));
        }

        for (i = 0, charsUntilStat = 0; i < WONDER_CARD_FOOTER_LENGTH; i++)
        {
            if (gWonderCardData->card.footerLine2Text[i] != CHAR_DYNAMIC)
            {
                gWonderCardData->statTextData[gWonderCardData->statDisplayIndex].nameText[charsUntilStat] = gWonderCardData->card.footerLine2Text[i];
                charsUntilStat++;
            }
            else
            {
                u8 id = gWonderCardData->card.footerLine2Text[i + 1];
                if (id >= ARRAY_COUNT(stats))
                {
                    i += 2;
                }
                else
                {
                    ConvertIntToDecimalStringN(gWonderCardData->statTextData[gWonderCardData->statDisplayIndex].statText, stats[id], STR_CONV_MODE_LEADING_ZEROS, 3);
                    gWonderCardData->statTextData[gWonderCardData->statDisplayIndex].width = gWonderCardData->card.footerLine2Text[i + 2];
                    if (gWonderCardData->statTextData[gWonderCardData->statDisplayIndex].width
                        > GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH))
                        gWonderCardData->statTextData[gWonderCardData->statDisplayIndex].width
                            = GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH);
                    gWonderCardData->statDisplayIndex++;
                    if (gWonderCardData->statDisplayIndex > ARRAY_COUNT(gWonderCardData->statTextData) - 1)
                        break;
                    charsUntilStat = 0;
                    i += 2;
                }
            }
        }
        break;
    }
}

static void DrawCardWindow(u8 whichWindow)
{
    s8 i = 0;
    s32 windowId = gWonderCardData->windowIds[whichWindow];

    PutWindowTilemap(windowId);
    FillWindowPixelBuffer(windowId, 0);

    switch (whichWindow)
    {
    case CARD_WIN_HEADER:
    {
        u8 x;

        AddTextPrinterParameterized3(windowId, FONT_SHORT_COPY_1, 0, 1, sCard_TextColorTable[gWonderCardData->gfx->titleTextPal], i, gWonderCardData->titleText);
        x = (u8)(WONDER_CARD_SUBTITLE_LENGTH * ((u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + (u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH))
               - StringLength(gWonderCardData->subtitleText) * ((u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + (u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH)));
        AddTextPrinterParameterized3(windowId, FONT_SHORT_COPY_1, x, 0x11, sCard_TextColorTable[gWonderCardData->gfx->titleTextPal], i, gWonderCardData->subtitleText);

        if (gWonderCardData->card.idNumber != 0)
        {
            x = (u8)(((u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + (u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH)) * WONDER_CARD_SUBTITLE_LENGTH + 6);
            AddTextPrinterParameterized3(windowId, FONT_SMALL, x, 0x11, sCard_TextColorTable[gWonderCardData->gfx->titleTextPal], i, gWonderCardData->idNumberText);
        }
        break;
    }
    case CARD_WIN_BODY:
        for (; i < WONDER_CARD_BODY_TEXT_LINES; i++)
            AddTextPrinterParameterized3(windowId, FONT_SHORT_COPY_1, 2, (u8)(i * 16 + 2), sCard_TextColorTable[gWonderCardData->gfx->bodyTextPal], 0, gWonderCardData->bodyText[i]);
        break;
    case CARD_WIN_FOOTER:
        AddTextPrinterParameterized3(windowId, FONT_SHORT_COPY_1, 2, sCard_FooterTextOffsets[gWonderCardData->card.type], sCard_TextColorTable[gWonderCardData->gfx->footerTextPal], i, gWonderCardData->footerLine1Text);
        if (gWonderCardData->card.type != CARD_TYPE_LINK_STAT)
        {
            AddTextPrinterParameterized3(windowId, FONT_SHORT_COPY_1, 2, sCard_FooterTextOffsets[gWonderCardData->card.type] + 0x10, sCard_TextColorTable[gWonderCardData->gfx->footerTextPal], i, gWonderCardData->footerLine2Text);
        }
        else
        {
            u16 x = 0xDE;
            s32 xMinusGap;

            for (i = gWonderCardData->statDisplayIndex; i >= 0; i--)
            {
                if (gWonderCardData->statTextData[i].statText[0] != EOS)
                {
                    xMinusGap = x - 0x18;
                    x = xMinusGap - gWonderCardData->statTextData[i].width;
                    AddTextPrinterParameterized3(windowId, FONT_SMALL, (u8)x, sCard_FooterTextOffsets[gWonderCardData->card.type] + 0x10, sCard_TextColorTable[gWonderCardData->gfx->footerTextPal], 0, gWonderCardData->statTextData[i].statText);
                }
                x = x - (StringLength(gWonderCardData->statTextData[i].nameText) * ((u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + (u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH)));
                AddTextPrinterParameterized3(windowId, FONT_SHORT_COPY_1, (u8)x, sCard_FooterTextOffsets[gWonderCardData->card.type] + 0x10, sCard_TextColorTable[gWonderCardData->gfx->footerTextPal], 0, gWonderCardData->statTextData[i].nameText);
            }
        }
        break;
    }

    CopyWindowToVram(windowId, COPYWIN_FULL);
}

static void CreateCardSprites(void)
{
    u8 i = 0;

    gWonderCardData->monIconSpriteId = SPRITE_NONE;

    if (gWonderCardData->cardMetadata.iconSpecies != SPECIES_NONE)
    {
        gWonderCardData->monIconSpriteId = CreateMonIconNoPersonality(GetIconSpeciesNoPersonality(gWonderCardData->cardMetadata.iconSpecies), SpriteCallbackDummy, 0xDC, 0x14, 0, 0);
        {
            struct Sprite *sprite;
            s32 byteVal;
            s32 oamAttr;
            u32 spriteBase = (u32)gSprites;
            sprite = (struct Sprite *)(spriteBase + gWonderCardData->monIconSpriteId * 0x44);
            byteVal = ((u8 *)&sprite->oam)[5];
            oamAttr = ~0xC;
            oamAttr &= byteVal;
            ((u8 *)&sprite->oam)[5] = oamAttr | 8;
        }
    }

    if (gWonderCardData->card.maxStamps != 0 && gWonderCardData->card.type == CARD_TYPE_STAMP)
    {
        LoadCompressedSpriteSheetUsingHeap(&sSpriteSheet_StampShadow);
        LoadSpritePalette(&sSpritePalettes_StampShadow[gWonderCardData->gfx->stampShadowPal]);
        for (; i < gWonderCardData->card.maxStamps; i++)
        {
            gWonderCardData->stampSpriteIds[i][0] |= SPRITE_NONE;
            gWonderCardData->stampSpriteIds[i][1] |= SPRITE_NONE;
            gWonderCardData->stampSpriteIds[i][0] = CreateSprite(&sSpriteTemplate_StampShadow, 0xD8 - 0x20 * i, 0x90, 8);
            if (gWonderCardData->cardMetadata.stampData[STAMP_SPECIES][i] != SPECIES_NONE)
                gWonderCardData->stampSpriteIds[i][1] = CreateMonIconNoPersonality(GetIconSpeciesNoPersonality(gWonderCardData->cardMetadata.stampData[STAMP_SPECIES][i]), SpriteCallbackDummy, 0xD8 - 0x20 * i, 0x88, 0, 0);
        }
    }
}

static void DestroyCardSprites(void)
{
    u8 i = 0;

    if (gWonderCardData->monIconSpriteId != SPRITE_NONE)
        FreeAndDestroyMonIconSprite(&gSprites[gWonderCardData->monIconSpriteId]);

    if (gWonderCardData->card.maxStamps != 0 && gWonderCardData->card.type == CARD_TYPE_STAMP)
    {
        for (; i < gWonderCardData->card.maxStamps; i++)
        {
            if (gWonderCardData->stampSpriteIds[i][0] != SPRITE_NONE)
            {
                DestroySprite(&gSprites[gWonderCardData->stampSpriteIds[i][0]]);
                if (gWonderCardData->stampSpriteIds[i][0] != SPRITE_NONE)
                    FreeAndDestroyMonIconSprite(&gSprites[gWonderCardData->stampSpriteIds[i][1]]);
            }
        }
        FreeSpriteTilesByTag(TAG_STAMP_SHADOW);
        FreeSpritePaletteByTag(TAG_STAMP_SHADOW);
    }
}

bool32 InitWonderNewsResources(struct WonderNews *news)
{
    if (news == NULL)
        return FALSE;
    gWonderNewsData = AllocZeroed(sizeof(*gWonderNewsData));
    if (gWonderNewsData == NULL)
        return FALSE;
    memcpy(gWonderNewsData, news, sizeof(struct WonderNews));
    if (gWonderNewsData->news.bgType >= NUM_WONDER_BGS)
        gWonderNewsData->news.bgType = 0;
    gWonderNewsData->gfx = &sNewsGraphics[gWonderNewsData->news.bgType];
    gWonderNewsData->arrowTaskId = TASK_NONE;
    return TRUE;
}

void DestroyWonderNewsResources(void)
{
    if (gWonderNewsData != NULL)
    {
        memset(gWonderNewsData, 0, sizeof(*gWonderNewsData));
        Free(gWonderNewsData);
        gWonderNewsData = NULL;
    }
}

static void BufferNewsText(void)
{
    u8 i = 0;

    memcpy(gWonderNewsData->titleText, gWonderNewsData->news.titleText, WONDER_NEWS_TEXT_LENGTH);
    gWonderNewsData->titleText[WONDER_NEWS_TEXT_LENGTH] = EOS;

    for (; i < WONDER_NEWS_BODY_TEXT_LINES; i++)
    {
        memcpy(gWonderNewsData->bodyText[i], gWonderNewsData->news.bodyText[i], WONDER_NEWS_TEXT_LENGTH);
        gWonderNewsData->bodyText[i][WONDER_NEWS_TEXT_LENGTH] = EOS;
        if (i > 7 && gWonderNewsData->bodyText[i][0] != EOS)
            gWonderNewsData->scrollEnd++;
    }

    *(struct ScrollArrowsTemplate *)&gWonderNewsData->unk_1DC = sNews_ArrowsTemplate;
    gWonderNewsData->unk_1E4 = gWonderNewsData->scrollEnd;
}

static void DrawNewsWindows(void)
{
    u8 i = 0;
    u8 x;

    PutWindowTilemap(gWonderNewsData->windowIds[0]);
    PutWindowTilemap(gWonderNewsData->windowIds[1]);
    FillWindowPixelBuffer(gWonderNewsData->windowIds[0], 0);
    FillWindowPixelBuffer(gWonderNewsData->windowIds[1], 0);

    x = (u8)(0x71 - (StringLength(gWonderNewsData->titleText) * ((u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_LETTER_SPACING) + (u8)GetFontAttribute(FONT_SHORT_COPY_1, FONTATTR_MAX_LETTER_WIDTH)) >> 1));
    AddTextPrinterParameterized3(gWonderNewsData->windowIds[0], FONT_SHORT_COPY_1, x, 6, sNews_TextColorTable[gWonderNewsData->gfx->titleTextPal], i, gWonderNewsData->titleText);

    for (; i < WONDER_NEWS_BODY_TEXT_LINES; i++)
        AddTextPrinterParameterized3(gWonderNewsData->windowIds[1], FONT_SHORT_COPY_1, 3, (u8)(i * 16 + 4), sNews_TextColorTable[gWonderNewsData->gfx->bodyTextPal], 0, gWonderNewsData->bodyText[i]);

    CopyWindowToVram(gWonderNewsData->windowIds[0], COPYWIN_FULL);
    CopyWindowToVram(gWonderNewsData->windowIds[1], COPYWIN_FULL);
}

static void UpdateNewsScroll(void)
{
    u16 y;

    y = gWonderNewsData->scrollIncrement;
    y <<= 8;

    if (gWonderNewsData->scrollingDown)
    {
        ChangeBgY(2, y, 1);
        ChangeBgY(3, y, 1);
    }
    else
    {
        ChangeBgY(2, y, 2);
        ChangeBgY(3, y, 2);
    }

    gWonderNewsData->scrollTotal += gWonderNewsData->scrollIncrement;

    if (gWonderNewsData->scrollTotal > 0xF)
    {
        if (gWonderNewsData->scrollingDown)
            gWonderNewsData->scrollOffset++;
        else
            gWonderNewsData->scrollOffset--;
        gWonderNewsData->scrolling = FALSE;
        gWonderNewsData->scrollTotal = 0;
    }
}

s32 FadeToWonderNewsMenu(void)
{
    if (gWonderNewsData == NULL)
        return -1;

    switch (gWonderNewsData->enterExitState)
    {
    case 0:
        BeginNormalPaletteFade(-1, 0, 0, 0x10, 0);
        break;
    case 1:
        if (UpdatePaletteFade() != 0)
            return 0;
        ChangeBgY(0, 0, 0);
        ChangeBgY(1, 0, 0);
        ChangeBgY(2, 0, 0);
        ChangeBgY(3, 0, 0);
        SetGpuReg(REG_OFFSET_WIN0H, WIN_RANGE(0, DISPLAY_WIDTH));
        SetGpuReg(REG_OFFSET_WIN0V, WIN_RANGE(28, 152));
        SetGpuReg(REG_OFFSET_WININ, WININ_WIN0_BG_ALL | WININ_WIN0_OBJ);
        SetGpuReg(REG_OFFSET_WINOUT, WINOUT_WIN01_BG0 | WINOUT_WIN01_BG1 | WINOUT_WIN01_BG3 | WINOUT_WIN01_OBJ);
        SetGpuRegBits(REG_OFFSET_DISPCNT, DISPCNT_WIN0_ON);
        break;
    case 2:
        FillBgTilemapBufferRect_Palette0(0, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(1, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(2, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(3, 0, 0, 0, 0x1E, 0x14);
        CopyBgTilemapBufferToVram(0);
        CopyBgTilemapBufferToVram(1);
        CopyBgTilemapBufferToVram(2);
        CopyBgTilemapBufferToVram(3);
        DecompressAndCopyTileDataToVram(3, gWonderNewsData->gfx->tiles, 0, 8, 0);
        gWonderNewsData->windowIds[0] = AddWindow(&sNews_WindowTemplates[0]);
        gWonderNewsData->windowIds[1] = AddWindow(&sNews_WindowTemplates[1]);
        break;
    case 3:
        if (FreeTempTileDataBuffersIfPossible() != 0)
            return 0;
        LoadPalette(GetTextWindowPalette(1), 0x20, 0x20);
        gPaletteFade.bufferTransferDisabled = TRUE;
        LoadPalette(gWonderNewsData->gfx->pal, 0x10, 0x20);
        LZ77UnCompWram(gWonderNewsData->gfx->map, gWonderNewsData->bgTilemapBuffer);
        CopyRectToBgTilemapBufferRect(1, gWonderNewsData->bgTilemapBuffer, 0, 0, 0x1E, 3, 0, 0, 0x1E, 3, 1, 8, 0);
        CopyRectToBgTilemapBufferRect(3, gWonderNewsData->bgTilemapBuffer, 0, 3, 0x1E, 0x17, 0, 3, 0x1E, 0x17, 1, 8, 0);
        CopyBgTilemapBufferToVram(1);
        CopyBgTilemapBufferToVram(3);
        break;
    case 4:
        BufferNewsText();
        break;
    case 5:
        DrawNewsWindows();
        CopyBgTilemapBufferToVram(0);
        CopyBgTilemapBufferToVram(2);
        break;
    case 6:
        ShowBg(1);
        ShowBg(2);
        ShowBg(3);
        gPaletteFade.bufferTransferDisabled = FALSE;
        gWonderNewsData->arrowTaskId = AddScrollIndicatorArrowPair((const struct ScrollArrowsTemplate *)&gWonderNewsData->unk_1DC, &gWonderNewsData->scrollOffset);
        BeginNormalPaletteFade(-1, 0, 0x10, 0, 0);
        UpdatePaletteFade();
        break;
    default:
        if (UpdatePaletteFade() == 0)
        {
            gWonderNewsData->enterExitState = 0;
            return 1;
        }
        return 0;
    }

    gWonderNewsData->enterExitState++;
    return 0;
}

s32 FadeOutFromWonderNews(void)
{
    if (gWonderNewsData == NULL)
        return -1;

    switch (gWonderNewsData->enterExitState)
    {
    case 0:
        BeginNormalPaletteFade(-1, 0, 0, 0x10, 0);
        break;
    case 1:
        if (UpdatePaletteFade() != 0)
            return 0;
        ChangeBgY(2, 0, 0);
        SetGpuReg(REG_OFFSET_WIN0H, 0);
        SetGpuReg(REG_OFFSET_WIN0V, 0);
        SetGpuReg(REG_OFFSET_WININ, 0);
        SetGpuReg(REG_OFFSET_WINOUT, 0);
        ClearGpuRegBits(REG_OFFSET_DISPCNT, DISPCNT_WIN0_ON);
        break;
    case 2:
        FillBgTilemapBufferRect_Palette0(0, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(1, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(2, 0, 0, 0, 0x1E, 0x18);
        FillBgTilemapBufferRect_Palette0(3, 0, 0, 0, 0x1E, 0x18);
        CopyBgTilemapBufferToVram(0);
        CopyBgTilemapBufferToVram(1);
        CopyBgTilemapBufferToVram(2);
        CopyBgTilemapBufferToVram(3);
        break;
    case 3:
        HideBg(1);
        HideBg(2);
        RemoveWindow(gWonderNewsData->windowIds[1]);
        RemoveWindow(gWonderNewsData->windowIds[0]);
        break;
    case 4:
        ChangeBgY(2, 0, 0);
        ChangeBgY(3, 0, 0);
        if (gWonderNewsData->arrowTaskId != SPRITE_NONE)
        {
            RemoveScrollIndicatorArrowPair(gWonderNewsData->arrowTaskId);
            gWonderNewsData->arrowTaskId = SPRITE_NONE;
        }
        break;
    case 5:
        PrintMysteryGiftOrEReaderTopMenu(gGiftIsFromEReader);
        MG_DrawCheckerboardPattern(3);
        CopyBgTilemapBufferToVram(0);
        CopyBgTilemapBufferToVram(3);
        BeginNormalPaletteFade(-1, 0, 0x10, 0, 0);
        break;
    default:
        if (UpdatePaletteFade() == 0)
        {
            gWonderNewsData->enterExitState = 0;
            return 1;
        }
        return 0;
    }

    gWonderNewsData->enterExitState++;
    return 0;
}

void WonderNews_RemoveScrollIndicatorArrowPair(void)
{
    if (!gWonderNewsData->arrowsRemoved && gWonderNewsData->arrowTaskId != 0xFF)
    {
        RemoveScrollIndicatorArrowPair(gWonderNewsData->arrowTaskId);
        gWonderNewsData->arrowTaskId = 0xFF;
        gWonderNewsData->arrowsRemoved = TRUE;
    }
}

void WonderNews_AddScrollIndicatorArrowPair(void)
{
    if (gWonderNewsData->arrowsRemoved)
    {
        gWonderNewsData->arrowTaskId = AddScrollIndicatorArrowPair((const struct ScrollArrowsTemplate *)&gWonderNewsData->unk_1DC, &gWonderNewsData->scrollOffset);
        gWonderNewsData->arrowsRemoved = FALSE;
    }
}

u32 WonderNews_GetInput(u16 input)
{
    if (gWonderNewsData->scrolling)
    {
        UpdateNewsScroll();
        return 0xFF;
    }

    switch (input)
    {
    case 1:
        return 0;
    case 2:
        return 1;
    case 0x40:
        if (gWonderNewsData->scrollOffset == 0 || gWonderNewsData->arrowsRemoved)
            return 0xFF;
        gWonderNewsData->scrollingDown = FALSE;
        break;
    case 0x80:
        if (gWonderNewsData->scrollOffset == gWonderNewsData->scrollEnd || gWonderNewsData->arrowsRemoved)
            return 0xFF;
        gWonderNewsData->scrollingDown = TRUE;
        break;
    default:
        return 0xFF;
    }

    gWonderNewsData->scrolling = TRUE;
    gWonderNewsData->scrollIncrement = 2;
    gWonderNewsData->scrollTotal = 0;
    if (!gWonderNewsData->scrollingDown)
        return 2;
    return 3;
}

s32 FadeToWonderCardMenu(void)
{
    if (gWonderCardData == NULL)
        return -1;

    switch (gWonderCardData->enterExitState)
    {
    case 0:
        BeginNormalPaletteFade(-1, 0, 0, 0x10, 0);
        break;
    case 1:
        if (UpdatePaletteFade() == 0)
            break;
        return 0;
    case 2:
        FillBgTilemapBufferRect_Palette0(0, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(1, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(2, 0, 0, 0, 0x1E, 0x14);
        CopyBgTilemapBufferToVram(0);
        CopyBgTilemapBufferToVram(1);
        CopyBgTilemapBufferToVram(2);
        DecompressAndCopyTileDataToVram(2, gWonderCardData->gfx->tiles, 0, 8, 0);
        gWonderCardData->windowIds[0] = AddWindow(&sCard_WindowTemplates[0]);
        gWonderCardData->windowIds[1] = AddWindow(&sCard_WindowTemplates[1]);
        gWonderCardData->windowIds[2] = AddWindow(&sCard_WindowTemplates[2]);
        break;
    case 3:
        if (FreeTempTileDataBuffersIfPossible() != 0)
            return 0;
        LoadPalette(GetTextWindowPalette(1), 0x20, 0x20);
        gPaletteFade.bufferTransferDisabled = TRUE;
        LoadPalette(gWonderCardData->gfx->pal, 0x10, 0x20);
        LZ77UnCompWram(gWonderCardData->gfx->map, gWonderCardData->bgTilemapBuffer);
        CopyRectToBgTilemapBufferRect(2, gWonderCardData->bgTilemapBuffer, 0, 0, 0x1E, 0x14, 0, 0, 0x1E, 0x14, 1, 8, 0);
        CopyBgTilemapBufferToVram(2);
        break;
    case 4:
        BufferCardText();
        break;
    case 5:
        DrawCardWindow(0);
        DrawCardWindow(1);
        DrawCardWindow(2);
        CopyBgTilemapBufferToVram(1);
        break;
    case 6:
        LoadMonIconPalettes();
        break;
    case 7:
        ShowBg(1);
        ShowBg(2);
        gPaletteFade.bufferTransferDisabled = FALSE;
        CreateCardSprites();
        BeginNormalPaletteFade(-1, 0, 0x10, 0, 0);
        UpdatePaletteFade();
        break;
    default:
        if (UpdatePaletteFade() == 0)
        {
            gWonderCardData->enterExitState = 0;
            return 1;
        }
        return 0;
    }

    gWonderCardData->enterExitState++;
    return 0;
}

s32 FadeOutFromWonderCard(bool32 useCancel)
{
    if (gWonderCardData == NULL)
        return -1;

    switch (gWonderCardData->enterExitState)
    {
    case 0:
        BeginNormalPaletteFade(-1, 0, 0, 0x10, 0);
        break;
    case 1:
        if (UpdatePaletteFade() != 0)
            return 0;
        break;
    case 2:
        FillBgTilemapBufferRect_Palette0(0, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(1, 0, 0, 0, 0x1E, 0x14);
        FillBgTilemapBufferRect_Palette0(2, 0, 0, 0, 0x1E, 0x14);
        CopyBgTilemapBufferToVram(0);
        CopyBgTilemapBufferToVram(1);
        CopyBgTilemapBufferToVram(2);
        break;
    case 3:
        HideBg(1);
        HideBg(2);
        RemoveWindow(gWonderCardData->windowIds[2]);
        RemoveWindow(gWonderCardData->windowIds[1]);
        RemoveWindow(gWonderCardData->windowIds[0]);
        break;
    case 4:
        DestroyCardSprites();
        FreeMonIconPalettes();
        break;
    case 5:
        PrintMysteryGiftOrEReaderTopMenu(gGiftIsFromEReader);
        CopyBgTilemapBufferToVram(0);
        BeginNormalPaletteFade(-1, 0, 0x10, 0, 0);
        break;
    default:
        if (UpdatePaletteFade() == 0)
        {
            gWonderCardData->enterExitState = 0;
            return 1;
        }
        return 0;
    }

    gWonderCardData->enterExitState++;
    return 0;
}

#define MYSTERY_GIFT_VIEW_DATA __attribute__((section(".rodata.mystery_gift_view"), aligned(4)))

static const u8 sCard_TextColorTable[][3] MYSTERY_GIFT_VIEW_DATA = {
    {TEXT_COLOR_TRANSPARENT, TEXT_COLOR_DARK_GRAY, TEXT_COLOR_LIGHT_GRAY},
    {TEXT_COLOR_TRANSPARENT, TEXT_COLOR_WHITE, TEXT_COLOR_DARK_GRAY}
};

static const u8  sCard_FooterTextOffsets[CARD_TYPE_COUNT] MYSTERY_GIFT_VIEW_DATA =
{
    [CARD_TYPE_GIFT] = 7,
    [CARD_TYPE_STAMP] = 4,
    [CARD_TYPE_LINK_STAT] = 7
};

static const struct WindowTemplate sCard_WindowTemplates[] MYSTERY_GIFT_VIEW_DATA = {
    { .bg = 1, .tilemapLeft = 1, .tilemapTop = 1, .width = 25, .height = 4, .paletteNum = 2, .baseBlock = 0x029C },
    { .bg = 1, .tilemapLeft = 1, .tilemapTop = 6, .width = 28, .height = 8, .paletteNum = 2, .baseBlock = 0x01BC },
    { .bg = 1, .tilemapLeft = 1, .tilemapTop = 14, .width = 28, .height = 5, .paletteNum = 2, .baseBlock = 0x0130 },
};

static const u16 sWonderCardBgPal1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg1.png", ".gbapal");

static const u16 sWonderCardBgPal2[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg2.png", ".gbapal");

static const u16 sWonderCardBgPal3[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg3.png", ".gbapal");

static const u16 sWonderCardBgPal4[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg4.png", ".gbapal");

static const u16 sWonderCardBgPal5[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg5.png", ".gbapal");

static const u16 sWonderCardBgPal6[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg6.png", ".gbapal");

static const u16 sWonderCardBgPal7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg7.png", ".gbapal");

static const u16 sWonderCardBgPal8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/bg8.png", ".gbapal");

static const u32 sWonderCardBgGfx1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg1.png", ".4bpp.lz");

static const u32 sWonderCardBgTilemap1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg1.bin", ".lz");

static const u32 sWonderCardBgGfx2[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg2.png", ".4bpp.lz");

static const u32 sWonderCardBgTilemap2[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg2.bin", ".lz");

static const u32 sWonderCardBgGfx3[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg3.png", ".4bpp.lz");

static const u32 sWonderCardBgTilemap3[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg3.bin", ".lz");

static const u32 sWonderCardBgGfx7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg7.png", ".4bpp.lz");

static const u32 sWonderCardBgTilemap7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg7.bin", ".lz");

static const u32 sWonderCardBgGfx8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg8.png", ".4bpp.lz");

static const u32 sWonderCardBgTilemap8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/bg8.bin", ".lz");

static const u16 sStampShadowPal1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_1.pal", ".gbapal");

static const u16 sStampShadowPal2[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_2.pal", ".gbapal");

static const u16 sStampShadowPal3[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_3.pal", ".gbapal");

static const u16 sStampShadowPal4[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_4.pal", ".gbapal");

static const u16 sStampShadowPal5[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_5.pal", ".gbapal");

static const u16 sStampShadowPal6[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_6.pal", ".gbapal");

static const u16 sStampShadowPal7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_7.pal", ".gbapal");

static const u16 sStampShadowPal8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_card/stamp_shadow_8.pal", ".gbapal");

static const u32 sStampShadowGfx[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_card/stamp_shadow.png", ".4bpp.lz");

static const struct CompressedSpriteSheet sSpriteSheet_StampShadow MYSTERY_GIFT_VIEW_DATA = {
    .data = sStampShadowGfx,
    .size = 0x0100,
    .tag = TAG_STAMP_SHADOW,
};

static const struct SpritePalette sSpritePalettes_StampShadow[] MYSTERY_GIFT_VIEW_DATA = {
    { sStampShadowPal1, TAG_STAMP_SHADOW },
    { sStampShadowPal2, TAG_STAMP_SHADOW },
    { sStampShadowPal3, TAG_STAMP_SHADOW },
    { sStampShadowPal4, TAG_STAMP_SHADOW },
    { sStampShadowPal5, TAG_STAMP_SHADOW },
    { sStampShadowPal6, TAG_STAMP_SHADOW },
    { sStampShadowPal7, TAG_STAMP_SHADOW },
    { sStampShadowPal8, TAG_STAMP_SHADOW },
};

static const struct SpriteTemplate sSpriteTemplate_StampShadow MYSTERY_GIFT_VIEW_DATA = {
    .tileTag = TAG_STAMP_SHADOW,
    .paletteTag = TAG_STAMP_SHADOW,
    .oam = &gOamData_AffineOff_ObjNormal_32x16,
    .anims = gDummySpriteAnimTable,
    .images = NULL,
    .affineAnims = gDummySpriteAffineAnimTable,
    .callback = SpriteCallbackDummy,
};

static const struct WonderGraphics sCardGraphics[NUM_WONDER_BGS] MYSTERY_GIFT_VIEW_DATA = {
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 0, .tiles = sWonderCardBgGfx1, .map = sWonderCardBgTilemap1, .pal = sWonderCardBgPal1 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 1, .tiles = sWonderCardBgGfx2, .map = sWonderCardBgTilemap2, .pal = sWonderCardBgPal2 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 2, .tiles = sWonderCardBgGfx3, .map = sWonderCardBgTilemap3, .pal = sWonderCardBgPal3 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 3, .tiles = sWonderCardBgGfx3, .map = sWonderCardBgTilemap3, .pal = sWonderCardBgPal4 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 4, .tiles = sWonderCardBgGfx3, .map = sWonderCardBgTilemap3, .pal = sWonderCardBgPal5 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 5, .tiles = sWonderCardBgGfx3, .map = sWonderCardBgTilemap3, .pal = sWonderCardBgPal6 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 6, .tiles = sWonderCardBgGfx7, .map = sWonderCardBgTilemap7, .pal = sWonderCardBgPal7 },
    { .titleTextPal = 1, .bodyTextPal = 0, .footerTextPal = 0, .stampShadowPal = 7, .tiles = sWonderCardBgGfx8, .map = sWonderCardBgTilemap8, .pal = sWonderCardBgPal8 },
};

static const u8 sNews_TextColorTable[][3] MYSTERY_GIFT_VIEW_DATA = {
    {TEXT_COLOR_TRANSPARENT, TEXT_COLOR_DARK_GRAY, TEXT_COLOR_LIGHT_GRAY},
    {TEXT_COLOR_TRANSPARENT, TEXT_COLOR_WHITE,     TEXT_COLOR_DARK_GRAY}
};

static const struct WindowTemplate sNews_WindowTemplates[] MYSTERY_GIFT_VIEW_DATA = {
    { .bg = 0, .tilemapLeft = 1, .tilemapTop = 0, .width = 28, .height = 3, .paletteNum = 2, .baseBlock = 0x02AC },
    { .bg = 2, .tilemapLeft = 1, .tilemapTop = 3, .width = 28, .height = 20, .paletteNum = 2, .baseBlock = 0x007C },
};

static const struct ScrollArrowsTemplate sNews_ArrowsTemplate MYSTERY_GIFT_VIEW_DATA = {
    .firstArrowType = SCROLL_ARROW_UP,
    .firstX = 232,
    .firstY = 24,
    .secondArrowType = SCROLL_ARROW_DOWN,
    .secondX = 232,
    .secondY = 152,
    .fullyUpThreshold = 0,
    .fullyDownThreshold = 2,
    .tileTag = 0x1000,
    .palTag = 0x1000,
    .palNum = 0,
};

static const u16 sWonderNewsPal1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_news/bg1.png", ".gbapal");

static const u16 sWonderNewsPal7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_news/bg7.png", ".gbapal");

static const u16 sWonderNewsPal8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U16("graphics/wonder_news/bg8.png", ".gbapal");

static const u32 sWonderNewsGfx1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg1.png", ".4bpp.lz");

static const u32 sWonderNewsTilemap1[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg1.bin", ".lz");

static const u32 sWonderNewsGfx2[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg2.png", ".4bpp.lz");

static const u32 sWonderNewsTilemap2[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg2.bin", ".lz");

static const u32 sWonderNewsGfx3[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg3.png", ".4bpp.lz");

static const u32 sWonderNewsTilemap3[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg3.bin", ".lz");

static const u32 sWonderNewsGfx7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg7.png", ".4bpp.lz");

static const u32 sWonderNewsTilemap7[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg7.bin", ".lz");

static const u32 sWonderNewsGfx8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg8.png", ".4bpp.lz");

static const u32 sWonderNewsTilemap8[] MYSTERY_GIFT_VIEW_DATA = INCGFX_U32("graphics/wonder_news/bg8.bin", ".lz");

static const struct WonderGraphics sNewsGraphics[NUM_WONDER_BGS] MYSTERY_GIFT_VIEW_DATA = {
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx1, .map = sWonderNewsTilemap1, .pal = sWonderNewsPal1 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx2, .map = sWonderNewsTilemap2, .pal = sWonderCardBgPal2 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx3, .map = sWonderNewsTilemap3, .pal = sWonderCardBgPal3 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx3, .map = sWonderNewsTilemap3, .pal = sWonderCardBgPal4 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx3, .map = sWonderNewsTilemap3, .pal = sWonderCardBgPal5 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx3, .map = sWonderNewsTilemap3, .pal = sWonderCardBgPal6 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx7, .map = sWonderNewsTilemap7, .pal = sWonderNewsPal7 },
    { .titleTextPal = 1, .bodyTextPal = 0, .tiles = sWonderNewsGfx8, .map = sWonderNewsTilemap8, .pal = sWonderNewsPal8 },
};

#undef MYSTERY_GIFT_VIEW_DATA
