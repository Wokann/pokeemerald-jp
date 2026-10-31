.include "sound/MPlayDef.s"

	.section .rodata

se_click_1: @ 0x08868AF0
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 126
	.byte	VOL, 110
	.byte	N01, Gs3, v127
	.byte	W01
	.byte	Cn4, v068
	.byte	W02
	.byte	W02
	.byte	N03, Gs4, v127
	.byte	W01
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_click
se_click: @ 0x08868B08
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_click_1  @ parts
