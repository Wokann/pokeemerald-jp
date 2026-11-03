extern int gUnknown_300764C;
extern int _read(int fd, void *ptr, unsigned int len);


int _read_r(void *ptr, int fd, void *buf, int len)
{
    int ret;

    gUnknown_300764C = 0;
    ret = _read(fd, buf, len);
    if (ret == -1 && gUnknown_300764C != 0)
        *(int *)ptr = gUnknown_300764C;
    return ret;
}
