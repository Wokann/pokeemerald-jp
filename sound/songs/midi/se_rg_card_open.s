.include "sound/MPlayDef.s"

	.section .rodata

se_rg_card_open_1: @ 0x0886F4A0
	.byte	KEYSH, 0
	.byte	TEMPO, 87
	.byte	VOICE, 46
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 112
	.byte	PAN, 64
	.byte	VOL, 112
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N03, An5, v112
	.byte	W03
	.byte	VOL, 64
	.byte	N03, Bn5
	.byte	W03
	.byte	VOL, 112
	.byte	PAN, 16
	.byte	N06, En6
	.byte	W03
	.byte	VOL, 64
	.byte	W03
	.byte	112
	.byte	PAN, 112
	.byte	N06, En6, v040
	.byte	W03
	.byte	VOL, 64
	.byte	W03
	.byte	PAN, 16
	.byte	VOL, 97
	.byte	N06, En6, v032
	.byte	W03
	.byte	VOL, 64
	.byte	W03
	.byte	PAN, 112
	.byte	VOL, 96
	.byte	N06, En6, v024
	.byte	W03
	.byte	VOL, 64
	.byte	W03
	.byte	PAN, 16
	.byte	VOL, 80
	.byte	N06, En6, v016
	.byte	W03
	.byte	VOL, 64
	.byte	W03
	.byte	PAN, 112
	.byte	VOL, 80
	.byte	N06, En6, v012
	.byte	W03
	.byte	VOL, 48
	.byte	W03
	.byte	N06, En6, v008
	.byte	W03
	.byte	VOL, 2
	.byte	W03
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

se_rg_card_open_2: @ 0x0886F509
	.byte	KEYSH, 0
	.byte	VOICE, 124
	.byte	PAN, 64
	.byte	VOL, 64
	.byte	N03, Cn5, v092
	.byte	W06
	.byte	Cn5, v032
	.byte	W18
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_rg_card_open
se_rg_card_open: @ 0x0886F520
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886F4A0, 0x0886F509  @ parts
