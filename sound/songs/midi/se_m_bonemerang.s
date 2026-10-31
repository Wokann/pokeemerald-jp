.include "sound/MPlayDef.s"

	.section .rodata

se_m_bonemerang_1: @ 0x0886C63C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 24
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N01, Cn5, v127
	.byte	W01
	.byte	PAN, 74
	.byte	N01, Cn6
	.byte	W01
	.byte	PAN, 64
	.byte	N01, Cn5
	.byte	W04
	.byte	N01
	.byte	W01
	.byte	PAN, 53
	.byte	N01, Cn6
	.byte	W01
	.byte	PAN, 64
	.byte	N01, Cn5
	.byte	W04
	.byte	FINE

	.align 2, 0
	.globl se_m_bonemerang
se_m_bonemerang: @ 0x0886C668
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_bonemerang_1  @ parts
