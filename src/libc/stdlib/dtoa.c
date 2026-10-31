#include "../rom_init.h"

#define LIBC_DTOA_DATA __attribute__((section(".rodata.libc_dtoa_data"), aligned(4)))

const char gDtoaInfinity[12] LIBC_DTOA_DATA = "Infinity";
const char gDtoaNaN[4] LIBC_DTOA_DATA = "NaN";
const char gDtoaZero[4] LIBC_DTOA_DATA = "0";

#undef LIBC_DTOA_DATA
