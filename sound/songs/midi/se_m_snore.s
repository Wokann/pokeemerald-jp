.include "sound/MPlayDef.s"

	.section .rodata

se_m_snore_1: @ 0x0886CB40
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 38
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 27
	.byte	BEND, 64
	.byte	N10, An1, v127
	.byte	W01
	.byte	VOL, 75
	.byte	W01
	.byte	120
	.byte	W04
	.byte	W02
	.byte	75
	.byte	W01
	.byte	28
	.byte	W03
	.byte	VOICE, 36
	.byte	VOL, 83
	.byte	N18, En2, v112
	.byte	W02
	.byte	VOL, 87
	.byte	W02
	.byte	91
	.byte	W02
	.byte	W01
	.byte	97
	.byte	W02
	.byte	102
	.byte	W01
	.byte	109
	.byte	W02
	.byte	113
	.byte	W01
	.byte	120
	.byte	W05
	.byte	FINE

se_m_snore_2: @ 0x0886CB75
	.byte	VOL, 120
	.byte	KEYSH, 0
	.byte	VOICE, 27
	.byte	N01, En2, v052
	.byte	W02
	.byte	Dn2
	.byte	W02
	.byte	En2
	.byte	W02
	.byte	W01
	.byte	Dn2
	.byte	W02
	.byte	En2
	.byte	W03
	.byte	W01
	.byte	En2, v064
	.byte	W02
	.byte	Gs2
	.byte	W03
	.byte	Dn3
	.byte	W02
	.byte	En2
	.byte	W02
	.byte	Gs2
	.byte	W02
	.byte	W01
	.byte	Dn3
	.byte	W05
	.byte	FINE

	.align 2, 0
	.globl se_m_snore
se_m_snore: @ 0x0886CB98
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886CB40, 0x0886CB75  @ parts
