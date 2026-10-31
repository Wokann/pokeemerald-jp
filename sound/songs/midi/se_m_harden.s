.include "sound/MPlayDef.s"

	.section .rodata

se_m_harden_1: @ 0x0886A5B8
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 28
	.byte	VOL, 100
	.byte	PAN, 64
	.byte	BEND, 80
	.byte	N03, Gs3, v080
	.byte	W01
	.byte	BEND, 102
	.byte	W01
	.byte	126
	.byte	W02
	.byte	N17, Gs4, v096
	.byte	W03
	.byte	PAN, 70
	.byte	W02
	.byte	64
	.byte	W03
	.byte	56
	.byte	W02
	.byte	64
	.byte	W02
	.byte	70
	.byte	W03
	.byte	64
	.byte	W05
	.byte	FINE

se_m_harden_2: @ 0x0886A5DF
	.byte	KEYSH, 0
	.byte	VOICE, 4
	.byte	VOL, 100
	.byte	PAN, 64
	.byte	N01, En4, v060
	.byte	W04
	.byte	N17, Gs4, v096
	.byte	W20
	.byte	FINE

	.align 2, 0
	.globl se_m_harden
se_m_harden: @ 0x0886A5F0
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886A5B8, 0x0886A5DF  @ parts
