.include "sound/MPlayDef.s"

	.section .rodata

se_m_confuse_ray_1: @ 0x0886CAB4
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 52
	.byte	VOL, 127
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N03, As3, v120
	.byte	W01
	.byte	BEND, 56
	.byte	W01
	.byte	48
	.byte	W01
	.byte	63
	.byte	N12, As2, v127
	.byte	W03
	.byte	PAN, 68
	.byte	BEND, 72
	.byte	W02
	.byte	PAN, 60
	.byte	BEND, 75
	.byte	W01
	.byte	82
	.byte	W01
	.byte	PAN, 74
	.byte	BEND, 92
	.byte	W02
	.byte	99
	.byte	W01
	.byte	PAN, 54
	.byte	W02
	.byte	64
	.byte	BEND, 64
	.byte	N03, As3, v108
	.byte	W01
	.byte	BEND, 56
	.byte	W02
	.byte	47
	.byte	W01
	.byte	63
	.byte	N12, As2
	.byte	W02
	.byte	PAN, 68
	.byte	BEND, 72
	.byte	W03
	.byte	PAN, 60
	.byte	BEND, 75
	.byte	W01
	.byte	82
	.byte	W01
	.byte	PAN, 74
	.byte	BEND, 92
	.byte	W01
	.byte	99
	.byte	W01
	.byte	PAN, 54
	.byte	W03
	.byte	64
	.byte	BEND, 64
	.byte	N03, As3, v072
	.byte	W01
	.byte	BEND, 56
	.byte	W01
	.byte	48
	.byte	W01
	.byte	63
	.byte	N12, As2
	.byte	W03
	.byte	PAN, 68
	.byte	BEND, 72
	.byte	W02
	.byte	PAN, 60
	.byte	BEND, 75
	.byte	W01
	.byte	82
	.byte	W02
	.byte	PAN, 74
	.byte	BEND, 92
	.byte	W01
	.byte	99
	.byte	W01
	.byte	PAN, 54
	.byte	W04
	.byte	FINE

	.align 2, 0
	.globl se_m_confuse_ray
se_m_confuse_ray: @ 0x0886CB34
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_confuse_ray_1  @ parts
