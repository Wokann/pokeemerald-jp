.include "sound/MPlayDef.s"

	.section .rodata

se_sudowoodo_shake_1: @ 0x0886FCF4
	.byte	KEYSH, 0
	.byte	TEMPO, 50
	.byte	VOICE, 127
	.byte	PAN, 64
	.byte	VOL, 77
	.byte	N03, Cn5, v096
	.byte	W06
	.byte	N01, Gn5, v064
	.byte	W06
	.byte	N03, Cn5, v100
	.byte	W06
	.byte	N01, Gn5, v064
	.byte	W06
se_sudowoodo_shake_1_000:
	.byte	N03, Cn5, v096
	.byte	W06
	.byte	N01, Gn5, v064
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	se_sudowoodo_shake_1_000
	.byte	FINE
	.byte	CnM2, v000, 0

	.align 2, 0
	.globl se_sudowoodo_shake
se_sudowoodo_shake: @ 0x0886FD20
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte se_sudowoodo_shake_1  @ parts
