#include <reent.h>
#include <unistd.h>
#include <sys/stat.h>

#undef errno
extern int errno;


_off_t _lseek_r(struct _reent *ptr, int fd, _off_t off, int dir)
{
    int ret;

    errno = 0;
    ret = _lseek(fd, off, dir);
    if (ret == -1 && errno != 0)
        ptr->_errno = errno;
    return ret;
}
