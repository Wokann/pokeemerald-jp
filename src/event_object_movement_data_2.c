#include "global.h"
#include "event_object_movement.h"
#include "metatile_behavior.h"
#include "constants/event_object_movement.h"

const s16 sStepTimes[] =
{
    16, 8, 6, 4, 2,
};

const s8 sFigure8XOffsets[FIGURE_8_LENGTH] ALIGNED(1) =
{
    1, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 1, 2, 2, 1, 2,
    2, 1, 2, 2, 1, 2, 1, 1,
    2, 1, 1, 2, 1, 1, 2, 1,
    1, 2, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1,
    0, 1, 1, 1, 0, 1, 1, 0,
    1, 0, 1, 0, 1, 0, 0, 0,
    0, 1, 0, 0, 0, 0, 0, 0,
};

const s8 sFigure8YOffsets[FIGURE_8_LENGTH] ALIGNED(1) =
{
     0,  0,  1,  0,  0,  1,  0,  0,
     1,  0,  1,  1,  0,  1,  1,  0,
     1,  1,  0,  1,  1,  0,  1,  1,
     0,  0,  1,  0,  0,  1,  0,  0,
     1,  0,  0,  0,  0,  0,  0,  0,
     0,  0,  0,  0,  0,  0,  0,  0,
     0,  0, -1,  0,  0, -1,  0,  0,
    -1,  0, -1, -1,  0, -1, -1,  0,
    -1, -1, -1, -1, -1, -1, -1, -2,
};

const s8 sJumpY_High[] ALIGNED(1) =
{
    -4, -6, -8, -10, -11, -12, -12, -12, -11, -10, -9, -8, -6, -4, 0, 0
};

const s8 sJumpY_Low[] ALIGNED(1) =
{
    0, -2, -3, -4, -5, -6, -6, -6, -5, -5, -4, -3, -2, 0, 0, 0
};

const s8 sJumpY_Normal[] ALIGNED(1) =
{
    -2, -4, -6, -8, -9, -10, -10, -10, -9, -8, -6, -5, -3, -2, 0, 0
};

const s8 *const sJumpYTable[] =
{
    sJumpY_High,
    sJumpY_Low,
    sJumpY_Normal,
};

const s16 sJumpDistanceToTime[] = {16, 16, 32};
const u8 sJumpDistanceToShift[] ALIGNED(1) = {0, 0, 1};
const s16 sJumpSpecialDistanceToTime[] = {32, 32, 64};
const u8 sJumpSpecialDistanceToShift[] ALIGNED(1) = {1, 1, 2};
const char sEventObjectMovementSourceFile[] ALIGNED(4) = "evobjmv.c";
const char sVirtualObjectAnimAssertExpression[] ALIGNED(4) = "0";
