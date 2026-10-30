#include "../rom_init.h"
#include <malloc.h>

struct malloc_chunk;
typedef struct malloc_chunk *mbinptr;

#define NAV 128
#define SIZE_SZ sizeof(size_t)
#define av_ __malloc_av_

extern mbinptr __malloc_av_[NAV * 2 + 2];

#define bin_at(i) ((mbinptr)((char *)&(av_[2 * (i) + 2]) - 2 * SIZE_SZ))
#define IAV(i) bin_at(i), bin_at(i)

#define DEFAULT_TRIM_THRESHOLD (128L * 1024L)
#define DEFAULT_TOP_PAD 0
#define LIBC_MALLOC_INIT_DATA __attribute__((section(".rodata.libc_malloc_init"), aligned(4)))

// These are the retained JP ROM initializers for the matching NOLOAD runtime objects.
static mbinptr const sMallocAvInit[NAV * 2 + 2] LIBC_MALLOC_INIT_DATA = {
 0, 0,
 IAV(0),   IAV(1),   IAV(2),   IAV(3),   IAV(4),   IAV(5),   IAV(6),   IAV(7),
 IAV(8),   IAV(9),   IAV(10),  IAV(11),  IAV(12),  IAV(13),  IAV(14),  IAV(15),
 IAV(16),  IAV(17),  IAV(18),  IAV(19),  IAV(20),  IAV(21),  IAV(22),  IAV(23),
 IAV(24),  IAV(25),  IAV(26),  IAV(27),  IAV(28),  IAV(29),  IAV(30),  IAV(31),
 IAV(32),  IAV(33),  IAV(34),  IAV(35),  IAV(36),  IAV(37),  IAV(38),  IAV(39),
 IAV(40),  IAV(41),  IAV(42),  IAV(43),  IAV(44),  IAV(45),  IAV(46),  IAV(47),
 IAV(48),  IAV(49),  IAV(50),  IAV(51),  IAV(52),  IAV(53),  IAV(54),  IAV(55),
 IAV(56),  IAV(57),  IAV(58),  IAV(59),  IAV(60),  IAV(61),  IAV(62),  IAV(63),
 IAV(64),  IAV(65),  IAV(66),  IAV(67),  IAV(68),  IAV(69),  IAV(70),  IAV(71),
 IAV(72),  IAV(73),  IAV(74),  IAV(75),  IAV(76),  IAV(77),  IAV(78),  IAV(79),
 IAV(80),  IAV(81),  IAV(82),  IAV(83),  IAV(84),  IAV(85),  IAV(86),  IAV(87),
 IAV(88),  IAV(89),  IAV(90),  IAV(91),  IAV(92),  IAV(93),  IAV(94),  IAV(95),
 IAV(96),  IAV(97),  IAV(98),  IAV(99),  IAV(100), IAV(101), IAV(102), IAV(103),
 IAV(104), IAV(105), IAV(106), IAV(107), IAV(108), IAV(109), IAV(110), IAV(111),
 IAV(112), IAV(113), IAV(114), IAV(115), IAV(116), IAV(117), IAV(118), IAV(119),
 IAV(120), IAV(121), IAV(122), IAV(123), IAV(124), IAV(125), IAV(126), IAV(127)
};

static const unsigned long sMallocTrimThresholdInit LIBC_MALLOC_INIT_DATA = DEFAULT_TRIM_THRESHOLD;
static const unsigned long sMallocTopPadInit LIBC_MALLOC_INIT_DATA = DEFAULT_TOP_PAD;
static char *const sMallocSbrkBaseInit LIBC_MALLOC_INIT_DATA = (char *)(-1);
static const unsigned long sMallocMaxSbrkedMemInit LIBC_MALLOC_INIT_DATA = 0;
static const unsigned long sMallocMaxTotalMemInit LIBC_MALLOC_INIT_DATA = 0;
static const struct mallinfo sMallocCurrentMallinfoInit LIBC_MALLOC_INIT_DATA = {0};

LIBC_INIT_ASSERT(sizeof(size_t) == 4, LibcMallocSizeJpLayout);
LIBC_INIT_ASSERT(sizeof(struct mallinfo) == 40, LibcMallinfoJpLayout);
LIBC_INIT_ASSERT(sizeof(sMallocAvInit) == 1032, LibcMallocBinsJpLayout);

#undef LIBC_MALLOC_INIT_DATA
#undef DEFAULT_TOP_PAD
#undef DEFAULT_TRIM_THRESHOLD
#undef IAV
#undef bin_at
#undef av_
#undef SIZE_SZ
#undef NAV
