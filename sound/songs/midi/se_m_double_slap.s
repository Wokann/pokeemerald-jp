.include "sound/MPlayDef.s"

	.section .rodata

se_m_double_slap_1: @ 0x0886AB48
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 2
	.byte	BENDR, 12
	.byte	VOL, 110
	.byte	PAN, 73
	.byte	BEND, 64
	.byte	N02, Bn3, v112
	.byte	W04
	.byte	PAN, 55
	.byte	N02, Fn5, v064
	.byte	W02
	.byte	PAN, 64
	.byte	N02, Bn3, v036
	.byte	W03
	.byte	VOICE, 18
	.byte	N02, Cn6, v096
	.byte	W15
	.byte	FINE

	.align 2, 0
	.globl se_m_double_slap
se_m_double_slap: @ 0x0886AB70
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_double_slap_1  @ parts
