#include "../rom_init.h"

#define LIBC_LOCALE_INIT_DATA __attribute__((section(".rodata.libc_locale_init"), aligned(4)))

// JP retains these locale initial values separately from NOLOAD runtime storage.
static const int sMbCurMaxInit LIBC_LOCALE_INIT_DATA = 1;
static const char sCTypeLocaleInit[8] LIBC_LOCALE_INIT_DATA = "C";
static const char sLastCTypeLocaleInit[8] LIBC_LOCALE_INIT_DATA = "C";

LIBC_INIT_ASSERT(sizeof(int) == 4, LibcLocaleIntJpLayout);

#undef LIBC_LOCALE_INIT_DATA
