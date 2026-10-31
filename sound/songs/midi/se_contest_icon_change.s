.include "sound/MPlayDef.s"

	.section .rodata

se_contest_icon_change_1: @ 0x08869B30
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 2
	.byte	BENDR, 12
	.byte	VOL, 110
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N02, Gn3, v112
	.byte	W04
	.byte	Gn4, v064
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_contest_icon_change
se_contest_icon_change: @ 0x08869B48
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_contest_icon_change_1  @ parts
