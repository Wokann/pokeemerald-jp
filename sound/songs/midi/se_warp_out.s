.include "sound/MPlayDef.s"

	.section .rodata

se_warp_out_1: @ 0x08868D54
	.byte	KEYSH, 0
	.byte	TEMPO, 55
	.byte	VOICE, 93
	.byte	XCMD, xIECV, 9
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	N06, En5, v064
	.byte	W03
	.byte	W03
	.byte	N03, En5, v016
	.byte	W03
	.byte	N06, En5, v088
	.byte	W03
	.byte	W03
	.byte	N03, En5, v016
	.byte	W03
	.byte	N06, En5, v112
	.byte	W03
	.byte	W03
	.byte	N03, En5, v016
	.byte	W03
	.byte	N06, En5, v127
	.byte	W03
	.byte	W03
	.byte	N03, En5, v016
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_warp_out
se_warp_out: @ 0x08868D88
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_warp_out_1  @ parts
