.include "sound/MPlayDef.s"

	.section .rodata

se_m_giga_drain_1: @ 0x0886CC20
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 36
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, Gn2, v127
	.byte	W02
	.byte	PAN, 67
	.byte	BEND, 66
	.byte	W01
	.byte	VOICE, 23
	.byte	N02, Cn3, v104
	.byte	W01
	.byte	PAN, 61
	.byte	BEND, 69
	.byte	W02
	.byte	VOICE, 36
	.byte	N02, Cn2, v127
	.byte	W01
	.byte	PAN, 71
	.byte	W01
	.byte	VOICE, 23
	.byte	BEND, 68
	.byte	N06, Cn3, v104
	.byte	W01
	.byte	PAN, 58
	.byte	BEND, 64
	.byte	W01
	.byte	59
	.byte	W02
	.byte	PAN, 64
	.byte	BEND, 52
	.byte	W01
	.byte	41
	.byte	W01
	.byte	VOICE, 36
	.byte	BEND, 64
	.byte	N03, An2, v100
	.byte	W04
	.byte	PAN, 69
	.byte	N03, Bn2, v076
	.byte	W03
	.byte	PAN, 58
	.byte	N02, Cs3, v040
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_giga_drain
se_m_giga_drain: @ 0x0886CC78
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_giga_drain_1  @ parts
