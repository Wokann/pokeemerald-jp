.include "sound/MPlayDef.s"

	.section .rodata

se_rg_card_flip_1: @ 0x0886F43C
	.byte	KEYSH, 0
	.byte	TEMPO, 91
	.byte	VOICE, 125
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 64
	.byte	VOL, 127
	.byte	BEND, 66
	.byte	N01, Cn4, v127
	.byte	W03
	.byte	VOICE, 124
	.byte	N01, Cn5, v064
	.byte	W21
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_rg_card_flip
se_rg_card_flip: @ 0x0886F45C
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte se_rg_card_flip_1  @ parts
