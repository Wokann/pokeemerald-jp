.include "sound/MPlayDef.s"

	.section .rodata

se_m_swagger2_1: @ 0x0886CA2C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 56
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 65
	.byte	BEND, 72
	.byte	N01, Cs6, v112
	.byte	W01
	.byte	BEND, 64
	.byte	N01, Dn6, v100
	.byte	W01
	.byte	Dn6, v060
	.byte	W04
	.byte	BEND, 56
	.byte	N01, Ds6, v112
	.byte	W01
	.byte	BEND, 64
	.byte	N01, En6, v100
	.byte	W01
	.byte	En6, v060
	.byte	W04
	.byte	FINE

	.align 2, 0
	.globl se_m_swagger2
se_m_swagger2: @ 0x0886CA58
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_swagger2_1  @ parts
