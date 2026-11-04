#include <reent.h>
#include <unistd.h>
#include <sys/stat.h>

#undef errno
extern int errno;


_ssize_t _write_r(struct _reent *ptr, int fd, const void *buf, size_t len)
{
    int ret;

    errno = 0;
    ret = _write(fd, buf, len);
    if (ret == -1 && errno != 0)
        ptr->_errno = errno;
    return ret;
}
