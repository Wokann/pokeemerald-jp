.include "sound/MPlayDef.s"

	.section .rodata

se_m_bite_1: @ 0x0886B834
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 26
	.byte	BENDR, 12
	.byte	PAN, 70
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N02, Gn3, v112
	.byte	W02
	.byte	Gs3
	.byte	W01
	.byte	PAN, 57
	.byte	W01
	.byte	N02, An3
	.byte	W02
	.byte	PAN, 71
	.byte	W02
	.byte	56
	.byte	W02
	.byte	VOICE, 21
	.byte	PAN, 64
	.byte	N01, Cn5, v116
	.byte	W02
	.byte	PAN, 74
	.byte	N01, Cn4, v108
	.byte	W01
	.byte	PAN, 56
	.byte	N01, Gn4, v104
	.byte	W01
	.byte	PAN, 64
	.byte	N01, Gn3, v096
	.byte	W01
	.byte	PAN, 74
	.byte	N01, Cn4, v088
	.byte	W01
	.byte	PAN, 56
	.byte	N01, Cn3, v080
	.byte	W02
	.byte	PAN, 64
	.byte	N01, Gn3, v072
	.byte	W01
	.byte	PAN, 74
	.byte	N01, Gn2, v064
	.byte	W01
	.byte	PAN, 56
	.byte	N01, Cn3, v056
	.byte	W01
	.byte	PAN, 64
	.byte	N01, Gn2, v048
	.byte	W03
	.byte	FINE

se_m_bite_2: @ 0x0886B892
	.byte	KEYSH, 0
	.byte	VOICE, 27
	.byte	VOL, 110
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	W10
	.byte	N01, Gn2, v040
	.byte	W08
	.byte	N01
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_m_bite
se_m_bite: @ 0x0886B8A4
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886B834, 0x0886B892  @ parts
