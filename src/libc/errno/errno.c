// Preserve the JP ARM monitor ABI and fixed runtime state.

struct RedbootFileHandle
{
    void *handle;
    int offset;
};

struct RedbootStream
{
    char unused[14];
    short fd;
};

struct RedbootReent
{
    int err;
    struct RedbootStream *stdin;
    struct RedbootStream *stdout;
    struct RedbootStream *stderr;
};

extern struct RedbootReent *_impure_ptr;
extern void *gUnknown_3001AA4;
extern void *gUnknown_3001AA8;
extern void *gUnknown_3001AAC;
extern int gUnknown_300764C;

int *__errno(void);

extern struct RedbootFileHandle gUnknown_3001AB0[];


int *__errno(void)
{
    return (int *)_impure_ptr;
}
