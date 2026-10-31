#include <limits.h>
#include <locale.h>
#include "../rom_init.h"

#define LIBC_LOCALE_INIT_DATA __attribute__((section(".rodata.libc_locale_init"), aligned(4)))

// JP retains these locale initial values separately from NOLOAD runtime storage.
static const int sMbCurMaxInit LIBC_LOCALE_INIT_DATA = 1;
static const char sCTypeLocaleInit[8] LIBC_LOCALE_INIT_DATA = "C";
static const char sLastCTypeLocaleInit[8] LIBC_LOCALE_INIT_DATA = "C";

LIBC_INIT_ASSERT(sizeof(int) == 4, LibcLocaleIntJpLayout);

#undef LIBC_LOCALE_INIT_DATA

#define LIBC_LOCALE_DATA __attribute__((section(".rodata.libc_locale_data"), aligned(4)))

extern const char gLocaleEmptyString[4];
extern const char gLocaleDecimalPoint[4];

const struct lconv gCLocale LIBC_LOCALE_DATA =
{
    (char *)gLocaleDecimalPoint,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    (char *)gLocaleEmptyString,
    CHAR_MAX, CHAR_MAX, CHAR_MAX, CHAR_MAX,
    CHAR_MAX, CHAR_MAX, CHAR_MAX, CHAR_MAX,
};

const char gLocaleEmptyString[4] LIBC_LOCALE_DATA = "";
const char gLocaleDecimalPoint[4] LIBC_LOCALE_DATA = ".";
const char gDefaultLocaleName[4] LIBC_LOCALE_DATA = "C";

LIBC_INIT_ASSERT(sizeof(struct lconv) == 48, LibcCLocaleJpLayout);
LIBC_INIT_ASSERT(CHAR_MAX == 255, LibcCLocaleCharMaxJpValue);

#undef LIBC_LOCALE_DATA
