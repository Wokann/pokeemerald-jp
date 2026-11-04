#include <reent.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

__attribute__((naked)) int vsprintf(char *s, const char *fmt, __VALIST ap)
{
    __asm__(".syntax unified\n\t"
        ".code 16\n\t"
        "push {r4, r5, lr}\n\t"
        "sub sp, #0x58\n\t"
        "mov r4, sp\n\t"
        "movs r5, #0\n\t"
        "movs r3, #0x82\n\t"
        "lsls r3, r3, #2\n\t"
        "strh r3, [r4, #0xc]\n\t"
        "str r0, [sp]\n\t"
        "str r0, [sp, #0x10]\n\t"
        "ldr r0, _08297E94\n\t"
        "str r0, [sp, #8]\n\t"
        "str r0, [sp, #0x14]\n\t"
        "ldr r0, _08297E98\n\t"
        "ldr r0, [r0]\n\t"
        "str r0, [sp, #0x54]\n\t"
        "mov r0, sp\n\t"
        "bl vfprintf\n\t"
        "ldr r1, [sp]\n\t"
        "strb r5, [r1]\n\t"
        "add sp, #0x58\n\t"
        "pop {r4, r5, pc}\n\t"
        ".align 2, 0\n\t"
        "_08297E94: .4byte 0x7FFFFFFF\n\t"
        "_08297E98: .4byte _impure_ptr\n\t"
        ".syntax divided\n\t"
    );
}
