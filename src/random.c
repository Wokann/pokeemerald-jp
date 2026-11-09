#include "global.h"
#include "random.h"

static u8 sUnknown __attribute__((section(".bss.sUnknown"), aligned(1), used)) = 0;
static u32 sRandCount __attribute__((section(".bss.sRandCount"), aligned(4), used)) = 0;
u32 gRngValue __attribute__((section(".bss.gRngValue"), aligned(4), used)) = 0;
u32 gRng2Value __attribute__((section(".bss.gRng2Value"), aligned(4), used)) = 0;


u16 Random(void)
{
    gRngValue = ISO_RANDOMIZE1(gRngValue);
    sRandCount++;
    return gRngValue >> 16;
}

void SeedRng(u16 seed)
{
    gRngValue = seed;
    sUnknown = 0;
}

void SeedRng2(u16 seed)
{
    gRng2Value = seed;
}

u16 Random2(void)
{
    gRng2Value = ISO_RANDOMIZE1(gRng2Value);
    return gRng2Value >> 16;
}
