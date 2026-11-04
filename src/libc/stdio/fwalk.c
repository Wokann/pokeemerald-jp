#include <reent.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

__attribute__((naked)) int _fwalk(struct _reent *ptr, int (*fn)(FILE *))
{
    __asm__(".syntax unified\n\t"
        ".code 16\n\t"
        "push {r4, r5, r6, r7, lr}\n\t"
        "mov r7, r8\n\t"
        "push {r7}\n\t"
        "mov r8, r1\n\t"
        "movs r7, #0\n\t"
        "movs r1, #0xec\n\t"
        "lsls r1, r1, #1\n\t"
        "adds r6, r0, r1\n\t"
        "cmp r6, #0\n\t"
        "beq _0829A5DC\n\t"
        "_0829A5B8:\n\t"
        "ldr r5, [r6, #8]\n\t"
        "ldr r4, [r6, #4]\n\t"
        "b _0829A5D0\n\t"
        "_0829A5BE:\n\t"
        "movs r1, #0xc\n\t"
        "ldrsh r0, [r5, r1]\n\t"
        "cmp r0, #0\n\t"
        "beq _0829A5CE\n\t"
        "adds r0, r5, #0\n\t"
        "bl _call_via_r8\n\t"
        "orrs r7, r0\n\t"
        "_0829A5CE:\n\t"
        "adds r5, #0x58\n\t"
        "_0829A5D0:\n\t"
        "subs r4, #1\n\t"
        "cmp r4, #0\n\t"
        "bge _0829A5BE\n\t"
        "ldr r6, [r6]\n\t"
        "cmp r6, #0\n\t"
        "bne _0829A5B8\n\t"
        "_0829A5DC:\n\t"
        "adds r0, r7, #0\n\t"
        "pop {r3}\n\t"
        "mov r8, r3\n\t"
        "pop {r4, r5, r6, r7, pc}\n\t"
        ".syntax divided\n\t"
    );
}
