extern int gUnknown_300764C;
extern int _write(int fd, char *ptr, int len);


int _write_r(void *ptr, int fd, char *buf, int len)
{
    int ret;

    gUnknown_300764C = 0;
    ret = _write(fd, buf, len);
    if (ret == -1 && gUnknown_300764C != 0)
        *(int *)ptr = gUnknown_300764C;
    return ret;
}
