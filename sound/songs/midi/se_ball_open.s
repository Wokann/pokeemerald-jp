.include "sound/MPlayDef.s"

	.section .rodata

se_ball_open_1: @ 0x0886868C
	.byte	KEYSH, 0
	.byte	TEMPO, 45
	.byte	VOICE, 86
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	N02, Gn1, v100
	.byte	W03
	.byte	N05, Fn2
	.byte	W03
	.byte	W03
	.byte	N06, Fn2, v052
	.byte	W03
	.byte	W03
	.byte	FINE

se_ball_open_2: @ 0x088686A4
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 100
	.byte	BENDR, 12
	.byte	BEND, 64
	.byte	N03, Gn3, v052
	.byte	W03
	.byte	Cn2, v112
	.byte	W03
	.byte	W03
	.byte	Cn1, v092
	.byte	W03
	.byte	W03
	.byte	FINE

se_ball_open_3: @ 0x088686BB
	.byte	KEYSH, 0
	.byte	VOICE, 124
	.byte	VOL, 100
	.byte	N03, Gn3, v052
	.byte	W03
	.byte	N06, Gs4
	.byte	W03
	.byte	W03
	.byte	Gs4, v020
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_ball_open
se_ball_open: @ 0x088686D0
	.byte 0x03, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x0886868C, 0x088686A4, 0x088686BB  @ parts
