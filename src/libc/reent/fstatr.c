extern int gUnknown_300764C;
extern int _fstat(int fd, void *st);


int _fstat_r(void *ptr, int fd, void *st)
{
    int ret;

    gUnknown_300764C = 0;
    ret = _fstat(fd, st);
    if (ret == -1 && gUnknown_300764C != 0)
        *(int *)ptr = gUnknown_300764C;
    return ret;
}
