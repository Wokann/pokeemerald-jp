.include "sound/MPlayDef.s"

	.section .rodata

se_rg_bag_pocket_1: @ 0x0886F568
	.byte	KEYSH, 0
	.byte	TEMPO, 211
	.byte	VOICE, 80
	.byte	VOL, 64
	.byte	BEND, 64
	.byte	N02, Dn4, v084
	.byte	W02
	.byte	BEND, 81
	.byte	N03, Fs4, v080
	.byte	W01
	.byte	BEND, 24
	.byte	W03
	.byte	FINE

se_rg_bag_pocket_2: @ 0x0886F580
	.byte	KEYSH, 0
	.byte	VOICE, 2
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 127
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N04, En3, v127
	.byte	W03
	.byte	W01
	.byte	VOICE, 2
	.byte	N02, Bn3
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_rg_bag_pocket
se_rg_bag_pocket: @ 0x0886F59C
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886F568, 0x0886F580  @ parts
