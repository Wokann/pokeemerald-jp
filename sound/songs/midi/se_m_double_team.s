.include "sound/MPlayDef.s"

	.section .rodata

se_m_double_team_1: @ 0x0886AB7C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 22
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 46
	.byte	N19, Dn3, v108
	.byte	W02
	.byte	BEND, 57
	.byte	W01
	.byte	VOL, 101
	.byte	W01
	.byte	PAN, 55
	.byte	BEND, 72
	.byte	W02
	.byte	VOL, 84
	.byte	BEND, 68
	.byte	W02
	.byte	PAN, 64
	.byte	W01
	.byte	VOL, 64
	.byte	BEND, 51
	.byte	W01
	.byte	PAN, 72
	.byte	W02
	.byte	VOL, 45
	.byte	BEND, 33
	.byte	W02
	.byte	VOL, 32
	.byte	PAN, 64
	.byte	W01
	.byte	VOICE, 2
	.byte	W01
	.byte	VOL, 13
	.byte	BEND, 12
	.byte	W08
	.byte	FINE

	.align 2, 0
	.globl se_m_double_team
se_m_double_team: @ 0x0886ABBC
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_double_team_1  @ parts
