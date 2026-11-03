extern int gUnknown_300764C;
extern int _close(int fd);


int _close_r(void *ptr, int fd)
{
    int ret;

    gUnknown_300764C = 0;
    ret = _close(fd);
    if (ret == -1 && gUnknown_300764C != 0)
        *(int *)ptr = gUnknown_300764C;
    return ret;
}
