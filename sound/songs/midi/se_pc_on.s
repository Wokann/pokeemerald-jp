.include "sound/MPlayDef.s"

	.section .rodata

se_pc_on_1: @ 0x0886845C
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	VOICE, 4
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 100
	.byte	BEND, 53
	.byte	N12, Cn6, v112
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	N04, Cn5, v080
	.byte	W03
	.byte	W01
	.byte	Cn4
	.byte	W02
	.byte	W02
	.byte	Gn4
	.byte	W01
	.byte	W03
	.byte	Cn4
	.byte	W03
	.byte	W01
	.byte	Cn5
	.byte	W02
	.byte	W02
	.byte	Cn4
	.byte	W01
	.byte	W03
	.byte	Cn6, v100
	.byte	W03
	.byte	W01
	.byte	Cn4, v080
	.byte	W02
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_pc_on
se_pc_on: @ 0x08868494
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_pc_on_1  @ parts
