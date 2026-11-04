#include <reent.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

struct __suio;

__attribute__((naked)) int _mbtowc_r(struct _reent *ptr, wchar_t *wc, const char *s, size_t n, int *state)
{
    __asm__(".syntax unified\n\t"
        ".code 16\n\t"
        "sub sp, #4\n\t"
        "cmp r1, #0\n\t"
        "bne _0829AC50\n\t"
        "mov r1, sp\n\t"
        "_0829AC50:\n\t"
        "cmp r2, #0\n\t"
        "beq _0829AC6C\n\t"
        "cmp r3, #0\n\t"
        "bne _0829AC5E\n\t"
        "movs r0, #1\n\t"
        "rsbs r0, r0, #0\n\t"
        "b _0829AC6E\n\t"
        "_0829AC5E:\n\t"
        "ldrb r0, [r2]\n\t"
        "str r0, [r1]\n\t"
        "ldrb r0, [r2]\n\t"
        "cmp r0, #0\n\t"
        "beq _0829AC6C\n\t"
        "movs r0, #1\n\t"
        "b _0829AC6E\n\t"
        "_0829AC6C:\n\t"
        "movs r0, #0\n\t"
        "_0829AC6E:\n\t"
        "add sp, #4\n\t"
        "bx lr\n\t"
        ".align 2, 0\n\t"
        ".syntax divided\n\t"
    );
}
