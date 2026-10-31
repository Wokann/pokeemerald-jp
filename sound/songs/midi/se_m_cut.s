.include "sound/MPlayDef.s"

	.section .rodata

se_m_cut_1: @ 0x0886A8B8
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 22
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 120
	.byte	BEND, 64
	.byte	N15, Cn3, v108
	.byte	W03
	.byte	VOL, 102
	.byte	BEND, 86
	.byte	W02
	.byte	72
	.byte	W01
	.byte	VOL, 88
	.byte	W03
	.byte	75
	.byte	BEND, 51
	.byte	W03
	.byte	VOL, 55
	.byte	W03
	.byte	VOICE, 18
	.byte	VOL, 120
	.byte	PAN, 78
	.byte	BEND, 64
	.byte	N09, Cn5, v092
	.byte	W03
	.byte	PAN, 49
	.byte	BEND, 32
	.byte	W03
	.byte	PAN, 64
	.byte	BEND, 92
	.byte	W03
	.byte	VOICE, 2
	.byte	BEND, 0
	.byte	N21, Cn3, v108
	.byte	W03
	.byte	BEND, 9
	.byte	W03
	.byte	PAN, 68
	.byte	BEND, 19
	.byte	W03
	.byte	PAN, 59
	.byte	BEND, 94
	.byte	W03
	.byte	PAN, 79
	.byte	BEND, 103
	.byte	W03
	.byte	PAN, 49
	.byte	BEND, 118
	.byte	W03
	.byte	PAN, 64
	.byte	BEND, 127
	.byte	W06
	.byte	FINE

se_m_cut_2: @ 0x0886A916
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	PAN, 64
	.byte	VOL, 120
	.byte	N15, Cn2, v040
	.byte	W15
	.byte	N06, Fs3
	.byte	W09
	.byte	N24, Gs3
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_m_cut
se_m_cut: @ 0x0886A92C
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886A8B8, 0x0886A916  @ parts
