.include "sound/MPlayDef.s"

	.section .rodata

se_m_nightmare_1: @ 0x0886A600
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 3
	.byte	VOL, 110
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	W06
	.byte	N03, Gn2, v092
	.byte	W06
	.byte	PAN, 48
	.byte	N03, Gn2, v088
	.byte	W09
	.byte	PAN, 63
	.byte	N03, Fs3, v104
	.byte	W03
	.byte	W03
	.byte	PAN, 80
	.byte	N03, Fs3, v088
	.byte	W06
	.byte	PAN, 64
	.byte	N03, Ds3
	.byte	W06
	.byte	PAN, 48
	.byte	N03
	.byte	W09
	.byte	PAN, 63
	.byte	N03, An2, v096
	.byte	W06
	.byte	PAN, 81
	.byte	N03, An2, v088
	.byte	W09
	.byte	PAN, 63
	.byte	N03, Gs3, v104
	.byte	W06
	.byte	PAN, 48
	.byte	N03, Gs3, v088
	.byte	W03
	.byte	W03
	.byte	PAN, 63
	.byte	N03, Fn3
	.byte	W06
	.byte	PAN, 80
	.byte	N03
	.byte	W15
	.byte	FINE

se_m_nightmare_2: @ 0x0886A652
	.byte	KEYSH, 0
	.byte	VOICE, 20
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 110
	.byte	PAN, 57
	.byte	BEND, 119
	.byte	N03, Cn2, v100
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 100
	.byte	N03
	.byte	W06
	.byte	PAN, 57
	.byte	BEND, 81
	.byte	N03
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 66
	.byte	N03
	.byte	W06
	.byte	PAN, 57
	.byte	BEND, 56
	.byte	N03
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 76
	.byte	N03
	.byte	W06
	.byte	PAN, 57
	.byte	BEND, 70
	.byte	N03
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 64
	.byte	N03
	.byte	W06
	.byte	PAN, 57
	.byte	BEND, 58
	.byte	N03
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 45
	.byte	N03
	.byte	W06
	.byte	PAN, 57
	.byte	BEND, 33
	.byte	N03
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 20
	.byte	N03
	.byte	W06
	.byte	PAN, 57
	.byte	BEND, 9
	.byte	N03
	.byte	W06
	.byte	PAN, 70
	.byte	BEND, 0
	.byte	N03
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl se_m_nightmare
se_m_nightmare: @ 0x0886A6B4
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886A600, 0x0886A652  @ parts
