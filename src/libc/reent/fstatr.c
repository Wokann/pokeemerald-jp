#include <reent.h>
#include <unistd.h>
#include <sys/stat.h>

#undef errno
extern int errno;


int _fstat_r(struct _reent *ptr, int fd, struct stat *st)
{
    int ret;

    errno = 0;
    ret = _fstat(fd, st);
    if (ret == -1 && errno != 0)
        ptr->_errno = errno;
    return ret;
}
