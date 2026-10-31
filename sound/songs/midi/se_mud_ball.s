.include "sound/MPlayDef.s"

	.section .rodata

se_mud_ball_1: @ 0x08869550
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 36
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N01, Cn4, v112
	.byte	W01
	.byte	VOICE, 26
	.byte	W01
	.byte	N01, Fn4, v127
	.byte	W01
	.byte	W01
	.byte	VOICE, 36
	.byte	W02
	.byte	N01, Cn3, v056
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_mud_ball
se_mud_ball: @ 0x08869574
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_mud_ball_1  @ parts
