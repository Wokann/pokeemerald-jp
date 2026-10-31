.include "sound/MPlayDef.s"

	.section .rodata

se_m_poison_powder_1: @ 0x0886BBBC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 18
	.byte	BENDR, 12
	.byte	VOL, 55
	.byte	PAN, 64
	.byte	BEND, 65
	.byte	N01, Cn6, v100
	.byte	W01
	.byte	VOL, 110
	.byte	W01
	.byte	VOICE, 36
	.byte	VOL, 55
	.byte	N02, Gn6, v080
	.byte	W01
	.byte	VOL, 110
	.byte	W04
	.byte	PAN, 84
	.byte	N01, Gn6, v024
	.byte	W03
	.byte	Gn6, v016
	.byte	W02
	.byte	PAN, 43
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_m_poison_powder
se_m_poison_powder: @ 0x0886BBEC
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_poison_powder_1  @ parts
