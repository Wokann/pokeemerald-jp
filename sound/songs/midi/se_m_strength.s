.include "sound/MPlayDef.s"

	.section .rodata

se_m_strength_1: @ 0x0886D8DC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 26
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, Gn2, v127
	.byte	W03
	.byte	PAN, 70
	.byte	N03, Fs2, v120
	.byte	W04
	.byte	PAN, 58
	.byte	N03, Fn2, v116
	.byte	W03
	.byte	PAN, 75
	.byte	N03, En2, v112
	.byte	W04
	.byte	PAN, 53
	.byte	N03, Ds2, v108
	.byte	W04
	.byte	PAN, 64
	.byte	N03, Dn2, v100
	.byte	W06
	.byte	FINE

se_m_strength_2: @ 0x0886D90D
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	N02, Fn2, v072
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	N02, Gn2
	.byte	W03
	.byte	N01, Gs2, v060
	.byte	W01
	.byte	N02, Cn3, v040
	.byte	W03
	.byte	Cn3, v032
	.byte	W04
	.byte	N01, Cn3, v028
	.byte	W04
	.byte	Cn3, v020
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_m_strength
se_m_strength: @ 0x0886D934
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886D8DC, 0x0886D90D  @ parts
