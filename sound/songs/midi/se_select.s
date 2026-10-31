.include "sound/MPlayDef.s"

	.section .rodata

se_select_1: @ 0x088684A0
	.byte	KEYSH, 0
	.byte	TEMPO, 150
	.byte	VOICE, 87
	.byte	VOL, 80
	.byte	BEND, 77
	.byte	N03, As5, v068
	.byte	W03
	.byte	Gn6, v127
	.byte	W03
	.byte	Gn6, v068
	.byte	W03
	.byte	Gn6, v127
	.byte	W03
	.byte	VOICE, 88
	.byte	N06, Gn6, v068
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_select
se_select: @ 0x088684C0
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_select_1  @ parts
