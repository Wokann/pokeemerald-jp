#ifndef GUARD_LIBC_ROM_INIT_H
#define GUARD_LIBC_ROM_INIT_H

#define LIBC_INIT_ASSERT(expr, name) typedef char name[(expr) ? 1 : -1]

#endif // GUARD_LIBC_ROM_INIT_H
