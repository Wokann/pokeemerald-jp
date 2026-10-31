.include "sound/MPlayDef.s"

	.section .rodata

se_ball_bounce_3_1: @ 0x088690C4
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 16
	.byte	VOL, 100
	.byte	BEND, 65
	.byte	N12, Fn4, v088
	.byte	W12
	.byte	FINE

se_ball_bounce_3_2: @ 0x088690D3
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	N09, Fn4, v072
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_ball_bounce_3
se_ball_bounce_3: @ 0x088690E0
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x088690C4, 0x088690D3  @ parts
