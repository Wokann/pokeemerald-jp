// JP window dimensions and resource order differ from the US build.

#define START_MENU_SAFARI_RESOURCES __attribute__((section(".rodata.start_menu_safari_window"), aligned(1)))
#define START_MENU_RESOURCES __attribute__((section(".rodata.start_menu_resources"), aligned(1)))
#define START_MENU_SAVE_RESOURCES __attribute__((section(".rodata.start_menu_save_resources"), aligned(1)))

const struct WindowTemplate sWindowTemplate_SafariBalls START_MENU_SAFARI_RESOURCES =
{
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 1,
    .width = 8,
    .height = 4,
    .paletteNum = 15,
    .baseBlock = 0x8,
};

const u8 *const sPyramidFloorNames[FRONTIER_STAGES_PER_CHALLENGE + 1] START_MENU_RESOURCES =
{
    gText_Floor1,
    gText_Floor2,
    gText_Floor3,
    gText_Floor4,
    gText_Floor5,
    gText_Floor6,
    gText_Floor7,
    gText_Peak,
};

const struct WindowTemplate sWindowTemplate_PyramidFloor START_MENU_RESOURCES =
{
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 1,
    .width = 10,
    .height = 4,
    .paletteNum = 15,
    .baseBlock = 0x8,
};

const struct WindowTemplate sWindowTemplate_PyramidPeak START_MENU_RESOURCES =
{
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 1,
    .width = 12,
    .height = 4,
    .paletteNum = 15,
    .baseBlock = 0x8,
};

const struct BgTemplate sBgTemplates_LinkBattleSave[] START_MENU_SAVE_RESOURCES =
{
    {
        .bg = 0,
        .charBaseIndex = 2,
        .mapBaseIndex = 31,
        .screenSize = 0,
        .paletteMode = 0,
        .priority = 0,
        .baseTile = 0,
    },
};

const struct WindowTemplate sWindowTemplates_LinkBattleSave[] START_MENU_SAVE_RESOURCES =
{
    {
        .bg = 0,
        .tilemapLeft = 4,
        .tilemapTop = 15,
        .width = 22,
        .height = 4,
        .paletteNum = 15,
        .baseBlock = 0x1a8,
    },
    DUMMY_WIN_TEMPLATE,
};

const struct WindowTemplate sSaveInfoWindowTemplate START_MENU_SAVE_RESOURCES =
{
    .bg = 0,
    .tilemapLeft = 1,
    .tilemapTop = 1,
    .width = 14,
    .height = 9,
    .paletteNum = 15,
    .baseBlock = 0x8,
};

#undef START_MENU_SAFARI_RESOURCES
#undef START_MENU_RESOURCES
#undef START_MENU_SAVE_RESOURCES
