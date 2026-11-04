#include <reent.h>
#include <unistd.h>
#include "../rom_init.h"

#undef errno
#define LIBC_SYSTEM_ERRNO_DATA __attribute__((section(".iwram.libc_system_errno"), aligned(4)))

int errno LIBC_SYSTEM_ERRNO_DATA = 0;

LIBC_INIT_ASSERT(sizeof(errno) == 4, LibcSystemErrnoJpSize);

#undef LIBC_SYSTEM_ERRNO_DATA

void *_sbrk_r(struct _reent *ptr, size_t incr)
{
    int *err = &errno;
    void *result;

    *err = 0;
    result = _sbrk(incr);
    if (result == (void *)-1 && *err)
        ptr->_errno = *err;

    return result;
}
