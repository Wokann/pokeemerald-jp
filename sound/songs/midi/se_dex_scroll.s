.include "sound/MPlayDef.s"

	.section .rodata

se_dex_scroll_1: @ 0x0886A02C
	.byte	KEYSH, 0
	.byte	TEMPO, 50
	.byte	VOICE, 4
	.byte	BENDR, 12
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 40
	.byte	BEND, 68
	.byte	N01, Gn4, v127
	.byte	W01
	.byte	Gn4, v020
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_dex_scroll
se_dex_scroll: @ 0x0886A048
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_dex_scroll_1  @ parts
