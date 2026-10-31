.include "sound/MPlayDef.s"

	.section .rodata

se_wall_hit_1: @ 0x088684E8
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 89
	.byte	VOL, 80
	.byte	BEND, 64
	.byte	N18, Gn1, v127
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_wall_hit
se_wall_hit: @ 0x088684F8
	.byte 0x01, 0x00, 0x02, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_wall_hit_1  @ parts
