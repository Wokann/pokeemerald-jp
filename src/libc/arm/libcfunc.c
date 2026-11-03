
__attribute__((naked)) void abort(void)
{
    __asm__(".syntax unified\n\t"
        ".code 16\n\t"
        "mov ip, r3\n\t"
        "mov r3, r8\n\t"
        "push {r3}\n\t"
        "mov r3, ip\n\t"
        "movs r2, #0x18\n\t"
        "ldr r3, _0829BD38\n\t"
        "adds r0, r2, #0\n\t"
        "adds r1, r3, #0\n\t"
        "svc #0xab\n\t"
        "mov r8, r0\n\t"
        "pop {r3}\n\t"
        "mov r8, r3\n\t"
        "bx lr\n\t"
        ".align 2, 0\n\t"
        "_0829BD38: .4byte 0x00020022\n\t"
        ".syntax divided\n\t"
    );
}


int isatty(int fd)
{
    return 1;
}


int alarm(int sec)
{
    return sec;
}
