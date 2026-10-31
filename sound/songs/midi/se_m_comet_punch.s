.include "sound/MPlayDef.s"

	.section .rodata

se_m_comet_punch_1: @ 0x0886ACFC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 6
	.byte	VOL, 120
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N03, Cn3, v127
	.byte	W01
	.byte	PAN, 54
	.byte	BEND, 37
	.byte	W01
	.byte	PAN, 72
	.byte	BEND, 17
	.byte	W01
	.byte	0
	.byte	W01
	.byte	PAN, 64
	.byte	BEND, 65
	.byte	N02, Dn3, v084
	.byte	W02
	.byte	BEND, 32
	.byte	W18
	.byte	FINE

se_m_comet_punch_2: @ 0x0886AD26
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 120
	.byte	PAN, 73
	.byte	N03, An2, v052
	.byte	W04
	.byte	N02
	.byte	W02
	.byte	PAN, 56
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl se_m_comet_punch
se_m_comet_punch: @ 0x0886AD40
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886ACFC, 0x0886AD26  @ parts
