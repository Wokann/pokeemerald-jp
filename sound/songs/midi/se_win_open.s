.include "sound/MPlayDef.s"

	.section .rodata

se_win_open_1: @ 0x088684CC
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 127
	.byte	VOL, 110
	.byte	N03, Ds3, v127
	.byte	W03
	.byte	N15, Gn4
	.byte	W21
	.byte	FINE

	.align 2, 0
	.globl se_win_open
se_win_open: @ 0x088684DC
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_win_open_1  @ parts
