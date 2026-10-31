.include "sound/MPlayDef.s"

	.section .rodata

se_pc_login_1: @ 0x0886840C
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	VOICE, 4
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 100
	.byte	BEND, 58
	.byte	N08, Cn4, v112
	.byte	W08
	.byte	N04, Cn4, v028
	.byte	W04
	.byte	N08, Cn4, v112
	.byte	W08
	.byte	N04, Cn4, v024
	.byte	W04
	.byte	FINE

	.align 2, 0
	.globl se_pc_login
se_pc_login: @ 0x0886842C
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_pc_login_1  @ parts
