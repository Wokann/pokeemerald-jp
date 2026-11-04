#include "../rom_init.h"
#include <reent.h>

#define LIBC_REENT_RUNTIME_DATA __attribute__((section(".ewram.libc_reent_runtime"), aligned(4)))

struct _reent impure_data LIBC_REENT_RUNTIME_DATA = _REENT_INIT(impure_data);
struct _reent *_impure_ptr LIBC_REENT_RUNTIME_DATA = &impure_data;

#undef LIBC_REENT_RUNTIME_DATA

// JP retains the newlib initializer image in ROM; runtime storage remains NOLOAD EWRAM.
#define LIBC_REENT_INIT_DATA __attribute__((section(".rodata.libc_reent_init"), aligned(4)))

static const struct _reent sImpureDataInit LIBC_REENT_INIT_DATA = _REENT_INIT(impure_data);
static struct _reent *const sImpurePtrInit LIBC_REENT_INIT_DATA = &impure_data;

LIBC_INIT_ASSERT(sizeof(struct _reent) == 748, LibcReentJpLayout);
LIBC_INIT_ASSERT(sizeof(impure_data.__sf[0]) == 88, LibcFileJpLayout);

#undef LIBC_REENT_INIT_DATA
