.include "sound/MPlayDef.s"

	.section .rodata

se_sliding_door_1: @ 0x08868780
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 1
	.byte	VOL, 95
	.byte	N12, Cn2, v127
	.byte	W12
	.byte	VOL, 0
	.byte	FINE

	.align 2, 0
	.globl se_sliding_door
se_sliding_door: @ 0x08868790
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_sliding_door_1  @ parts
