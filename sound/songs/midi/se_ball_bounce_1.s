.include "sound/MPlayDef.s"

	.section .rodata

se_ball_bounce_1_1: @ 0x0886906C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 16
	.byte	VOL, 100
	.byte	BEND, 65
	.byte	N12, Fn4, v112
	.byte	W12
	.byte	FINE

se_ball_bounce_1_2: @ 0x0886907B
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	N09, Fn4, v100
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_ball_bounce_1
se_ball_bounce_1: @ 0x08869088
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886906C, 0x0886907B  @ parts
