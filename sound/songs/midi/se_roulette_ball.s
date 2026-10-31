.include "sound/MPlayDef.s"

	.section .rodata

se_roulette_ball_1: @ 0x088698F8
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 63
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	TIE, Dn3, v127
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	EOT
	.byte	FINE

	.align 2, 0
	.globl se_roulette_ball
se_roulette_ball: @ 0x0886990C
	.byte 0x01, 0x00, 0x02, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_roulette_ball_1  @ parts
