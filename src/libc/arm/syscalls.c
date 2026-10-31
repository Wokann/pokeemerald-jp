#include "../rom_init.h"

#define LIBC_SYSCALLS_DATA __attribute__((section(".rodata.libc_syscalls_data"), aligned(4)))

const char gArmMonitorTerminalName[4] LIBC_SYSCALLS_DATA = ":tt";
const char gSbrkHeapStackCollision[36] LIBC_SYSCALLS_DATA = "_sbrk: Heap and stack collision\n";

#undef LIBC_SYSCALLS_DATA
