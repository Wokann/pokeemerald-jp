.include "sound/MPlayDef.s"

	.section .rodata

mus_obtain_berry_1: @ 0x088813FC
	.byte	KEYSH, 0
	.byte	W12
	.byte	TEMPO, 70
	.byte	VOICE, 13
	.byte	PAN, 54
	.byte	VOL, 90
	.byte	N04, Fn4, v092
	.byte	W04
	.byte	Fn4, v080
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	Cn4, v092
	.byte	W04
	.byte	Cn4, v080
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	Cn5, v092
	.byte	W08
	.byte	Dn5
	.byte	W08
	.byte	Cn5
	.byte	W08
	.byte	Fn5
	.byte	W04
	.byte	Fn5, v080
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W36
	.byte	FINE

mus_obtain_berry_2: @ 0x08881429
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 13
	.byte	PAN, 95
	.byte	VOL, 90
	.byte	W24
	.byte	N04, Gn4, v092
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	N16, An4
	.byte	W48
	.byte	FINE

mus_obtain_berry_3: @ 0x0888143F
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 1
	.byte	VOL, 90
	.byte	PAN, 32
	.byte	N24, Fn3, v080
	.byte	W24
	.byte	N04, Gn3
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N16, Fn3
	.byte	W48
	.byte	FINE

mus_obtain_berry_4: @ 0x08881457
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 1
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	N24, An2, v080
	.byte	W24
	.byte	N04, As2
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N16, An2
	.byte	W48
	.byte	FINE

mus_obtain_berry_5: @ 0x0888146F
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 100
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	N04, Cn5, v060
	.byte	W08
	.byte	PAN, 15
	.byte	N04, Cn5, v020
	.byte	W16
	.byte	VOICE, 101
	.byte	PAN, 63
	.byte	N04, As3, v060
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	PAN, 114
	.byte	N04, Gn3, v020
	.byte	W08
	.byte	VOICE, 100
	.byte	PAN, 64
	.byte	N04, An3, v060
	.byte	W08
	.byte	PAN, 16
	.byte	N04, An3, v020
	.byte	W16
	.byte	VOICE, 101
	.byte	PAN, 64
	.byte	N04, An3, v060
	.byte	W08
	.byte	PAN, 114
	.byte	N04, An3, v020
	.byte	W16
	.byte	FINE

	.align 2, 0
	.globl mus_obtain_berry
mus_obtain_berry: @ 0x088814B0
	.byte 0x05, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x088813FC, 0x08881429, 0x0888143F, 0x08881457, 0x0888146F  @ parts
