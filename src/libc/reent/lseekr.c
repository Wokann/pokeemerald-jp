extern int gUnknown_300764C;
extern int _lseek(int fd, long ptr, int dir);


int _lseek_r(void *ptr, int fd, long off, int dir)
{
    int ret;

    gUnknown_300764C = 0;
    ret = _lseek(fd, off, dir);
    if (ret == -1 && gUnknown_300764C != 0)
        *(int *)ptr = gUnknown_300764C;
    return ret;
}
