extern int _read_r(void *reent, int fd, char *buf, int len);
extern int _lseek_r(void *reent, int fd, int offset, int whence);
extern int _write_r(void *reent, int fd, char *buf, int len);
extern int _close_r(void *reent, int fd);

int __sread(void *cookie, char *buf, int len)
{
    int result = _read_r(*(void **)((char *)cookie + 0x54), *(short *)((char *)cookie + 0x0E), buf, len);

    if (result >= 0)
        *(int *)((char *)cookie + 0x50) += result;
    else
        *(short *)((char *)cookie + 0x0C) &= ~0x1000;

    return result;
}

int __swrite(void *cookie, char *buf, int len)
{
    if (*(short *)((char *)cookie + 0x0C) & 0x100)
        _lseek_r(*(void **)((char *)cookie + 0x54), *(short *)((char *)cookie + 0x0E), 0, 2);

    *(short *)((char *)cookie + 0x0C) &= ~0x1000;
    return _write_r(*(void **)((char *)cookie + 0x54), *(short *)((char *)cookie + 0x0E), buf, len);
}

int __sseek(void *cookie, int offset, int whence)
{
    int result = _lseek_r(*(void **)((char *)cookie + 0x54), *(short *)((char *)cookie + 0x0E), offset, whence);

    if (result == -1)
        *(short *)((char *)cookie + 0x0C) &= ~0x1000;
    else
    {
        *(short *)((char *)cookie + 0x0C) |= 0x1000;
        *(int *)((char *)cookie + 0x50) = result;
    }

    return result;
}

int __sclose(void *cookie)
{
    return _close_r(*(void **)((char *)cookie + 0x54), *(short *)((char *)cookie + 0x0E));
}
