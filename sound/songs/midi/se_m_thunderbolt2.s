.include "sound/MPlayDef.s"

	.section .rodata

se_m_thunderbolt2_1: @ 0x0886A54C
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 18
	.byte	VOL, 100
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N03, Cn4, v088
	.byte	W06
	.byte	PAN, 55
	.byte	N03, Cn4, v080
	.byte	W06
	.byte	PAN, 73
	.byte	N03, Cn4, v072
	.byte	W06
	.byte	PAN, 48
	.byte	N03, Cn4, v064
	.byte	W06
	.byte	PAN, 80
	.byte	N03, Cn4, v060
	.byte	W06
	.byte	PAN, 48
	.byte	N03, Cn4, v052
	.byte	W18
	.byte	FINE

se_m_thunderbolt2_2: @ 0x0886A57D
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	VOL, 100
	.byte	PAN, 73
	.byte	N02, Gn3, v072
	.byte	W06
	.byte	PAN, 57
	.byte	N02, Gn3, v068
	.byte	W06
	.byte	PAN, 73
	.byte	N02, Gn3, v064
	.byte	W06
	.byte	PAN, 57
	.byte	N02, Gn3, v060
	.byte	W06
	.byte	PAN, 73
	.byte	N02, Gn3, v056
	.byte	W06
	.byte	PAN, 57
	.byte	N02, Gn3, v048
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl se_m_thunderbolt2
se_m_thunderbolt2: @ 0x0886A5A8
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886A54C, 0x0886A57D  @ parts
