.include "sound/MPlayDef.s"

	.section .rodata

se_rg_bag_cursor_1: @ 0x0886F530
	.byte	KEYSH, 0
	.byte	TEMPO, 155
	.byte	VOICE, 10
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 127
	.byte	BEND, 66
	.byte	N01, Cs4, v072
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

se_rg_bag_cursor_2: @ 0x0886F546
	.byte	VOL, 127
	.byte	KEYSH, 0
	.byte	VOICE, 124
	.byte	N01, Cs5, v072
	.byte	W01
	.byte	Ds5, v104
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_rg_bag_cursor
se_rg_bag_cursor: @ 0x0886F558
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886F530, 0x0886F546  @ parts
