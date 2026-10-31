.include "sound/MPlayDef.s"

	.section .rodata

se_contest_heart_1: @ 0x08869A40
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 14
	.byte	VOL, 90
	.byte	BEND, 57
	.byte	N02, Cn5, v112
	.byte	W02
	.byte	N09, Gn4
	.byte	W04
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_contest_heart
se_contest_heart: @ 0x08869A54
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_contest_heart_1  @ parts
