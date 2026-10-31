.include "sound/MPlayDef.s"

	.section .rodata

se_m_rock_throw_1: @ 0x0886AA38
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 26
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 105
	.byte	BEND, 64
	.byte	N06, En3, v127
	.byte	W03
	.byte	PAN, 56
	.byte	BEND, 30
	.byte	W03
	.byte	PAN, 71
	.byte	N03, Gn3, v100
	.byte	W03
	.byte	PAN, 49
	.byte	BEND, 68
	.byte	N06, En3, v127
	.byte	W03
	.byte	PAN, 80
	.byte	BEND, 51
	.byte	W03
	.byte	PAN, 63
	.byte	BEND, 64
	.byte	N06, Cn3, v084
	.byte	W06
	.byte	BEND, 44
	.byte	N06, En3, v068
	.byte	W03
	.byte	BEND, 23
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_m_rock_throw
se_m_rock_throw: @ 0x0886AA74
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_rock_throw_1  @ parts
