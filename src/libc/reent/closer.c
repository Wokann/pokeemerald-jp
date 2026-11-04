#include <reent.h>
#include <unistd.h>
#include <sys/stat.h>

#undef errno
extern int errno;


int _close_r(struct _reent *ptr, int fd)
{
    int ret;

    errno = 0;
    ret = _close(fd);
    if (ret == -1 && errno != 0)
        ptr->_errno = errno;
    return ret;
}
