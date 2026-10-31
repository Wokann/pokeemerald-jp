.include "sound/MPlayDef.s"

	.section .rodata

se_dex_page_1: @ 0x0886A054
	.byte	KEYSH, 0
	.byte	TEMPO, 50
	.byte	VOICE, 4
	.byte	BENDR, 12
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	BEND, 68
	.byte	N01, Cn5, v064
	.byte	W01
	.byte	Cn5, v020
	.byte	W01
	.byte	Cn5, v064
	.byte	W01
	.byte	Cn5, v020
	.byte	W01
	.byte	Cn6, v064
	.byte	W02
	.byte	Cn6, v020
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_dex_page
se_dex_page: @ 0x0886A07C
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_dex_page_1  @ parts
