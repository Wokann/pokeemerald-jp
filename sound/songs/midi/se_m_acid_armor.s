.include "sound/MPlayDef.s"

	.section .rodata

se_m_acid_armor_1: @ 0x0886DC50
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 31
	.byte	VOL, 110
	.byte	BENDR, 24
	.byte	PAN, 64
	.byte	BEND, 27
	.byte	N06, Gn0, v127
	.byte	W01
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W01
	.byte	91
	.byte	W01
	.byte	110
	.byte	W02
	.byte	VOICE, 23
	.byte	PAN, 75
	.byte	N01, Cn1
	.byte	W01
	.byte	PAN, 54
	.byte	N01, Cn2
	.byte	W01
	.byte	VOICE, 31
	.byte	PAN, 70
	.byte	BEND, 27
	.byte	N06, Dn1
	.byte	W01
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W02
	.byte	91
	.byte	W01
	.byte	110
	.byte	W01
	.byte	VOICE, 23
	.byte	PAN, 63
	.byte	N01, Fn1
	.byte	W01
	.byte	PAN, 54
	.byte	N01, Fn2
	.byte	W01
	.byte	VOICE, 31
	.byte	PAN, 64
	.byte	BEND, 27
	.byte	N02, Gn0
	.byte	W02
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W01
	.byte	PAN, 69
	.byte	BEND, 91
	.byte	N02
	.byte	W01
	.byte	BEND, 110
	.byte	W01
	.byte	VOICE, 23
	.byte	PAN, 74
	.byte	N01, Cn1
	.byte	W02
	.byte	PAN, 55
	.byte	N01, Cn2
	.byte	W01
	.byte	VOICE, 31
	.byte	PAN, 64
	.byte	BEND, 27
	.byte	N06, Dn1
	.byte	W01
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W01
	.byte	91
	.byte	W02
	.byte	110
	.byte	W01
	.byte	VOICE, 23
	.byte	PAN, 69
	.byte	N01, Cn1
	.byte	W01
	.byte	PAN, 56
	.byte	N01, Cn2
	.byte	W01
	.byte	VOICE, 31
	.byte	PAN, 64
	.byte	BEND, 27
	.byte	N06, Gn0, v112
	.byte	W01
	.byte	BEND, 48
	.byte	W02
	.byte	64
	.byte	W01
	.byte	91
	.byte	W01
	.byte	110
	.byte	W01
	.byte	VOICE, 23
	.byte	PAN, 75
	.byte	N01, Cn1, v100
	.byte	W01
	.byte	PAN, 54
	.byte	N01, Cn2, v096
	.byte	W02
	.byte	VOICE, 31
	.byte	PAN, 70
	.byte	BEND, 27
	.byte	N06, Dn1
	.byte	W01
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W01
	.byte	91
	.byte	W01
	.byte	110
	.byte	W02
	.byte	VOICE, 23
	.byte	PAN, 63
	.byte	N01, Fn1, v084
	.byte	W01
	.byte	PAN, 54
	.byte	N01, Fn2
	.byte	W01
	.byte	VOICE, 31
	.byte	PAN, 64
	.byte	BEND, 27
	.byte	N02, Gn0, v080
	.byte	W01
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W02
	.byte	PAN, 69
	.byte	BEND, 91
	.byte	N02, Gn0, v072
	.byte	W01
	.byte	BEND, 110
	.byte	W01
	.byte	VOICE, 23
	.byte	PAN, 74
	.byte	N01, Cn1, v068
	.byte	W01
	.byte	PAN, 55
	.byte	N01, Cn2
	.byte	W01
	.byte	VOICE, 31
	.byte	PAN, 64
	.byte	BEND, 27
	.byte	N06, Dn1, v064
	.byte	W02
	.byte	BEND, 48
	.byte	W01
	.byte	64
	.byte	W01
	.byte	91
	.byte	W01
	.byte	110
	.byte	W01
	.byte	VOICE, 23
	.byte	PAN, 69
	.byte	N01, Cn1, v056
	.byte	W02
	.byte	PAN, 56
	.byte	N01, Cn2, v052
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_m_acid_armor
se_m_acid_armor: @ 0x0886DD60
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_acid_armor_1  @ parts
