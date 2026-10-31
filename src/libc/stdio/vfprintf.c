#include "../rom_init.h"

#define LIBC_VFPRINTF_DATA __attribute__((section(".rodata.libc_vfprintf_data"), aligned(4)))

const char gVfprintfBlanks[16] LIBC_VFPRINTF_DATA = "                ";
const char gVfprintfZeroes[16] LIBC_VFPRINTF_DATA = "0000000000000000";
const char gVfprintfInfinity[4] LIBC_VFPRINTF_DATA = "Inf";
const char gVfprintfNaN[4] LIBC_VFPRINTF_DATA = "NaN";
const char gVfprintfLowercaseDigits[20] LIBC_VFPRINTF_DATA = "0123456789abcdef";
const char gVfprintfNullString[8] LIBC_VFPRINTF_DATA = "(null)";
const char gVfprintfUppercaseDigits[20] LIBC_VFPRINTF_DATA = "0123456789ABCDEF";
const char gVfprintfBadBase[28] LIBC_VFPRINTF_DATA = "bug in vfprintf: bad base";
const char gVfprintfZero[4] LIBC_VFPRINTF_DATA = "0";
const char gVfprintfDecimalPoint[4] LIBC_VFPRINTF_DATA = ".";

LIBC_INIT_ASSERT(sizeof(gVfprintfBlanks) == 16, LibcVfprintfPadJpSize);

#undef LIBC_VFPRINTF_DATA
