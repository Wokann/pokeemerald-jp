extern void *_sbrk(int incr);

void *_sbrk_r(void *ptr, int incr)
{
    int *err = (int *)0x0300764C;
    void *result;

    *err = 0;
    result = _sbrk(incr);
    if (result == (void *)-1 && *err)
        *(int *)ptr = *err;

    return result;
}
