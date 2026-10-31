.include "sound/MPlayDef.s"

	.section .rodata

se_m_sand_tomb_1: @ 0x0886E428
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 22
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 64
	.byte	BEND, 64
	.byte	N96, En2, v127
	.byte	W03
	.byte	VOL, 79
	.byte	BEND, 86
	.byte	W02
	.byte	72
	.byte	W01
	.byte	VOL, 84
	.byte	PAN, 60
	.byte	W03
	.byte	VOL, 91
	.byte	BEND, 64
	.byte	W03
	.byte	VOL, 100
	.byte	PAN, 56
	.byte	W03
	.byte	VOL, 110
	.byte	W03
	.byte	PAN, 52
	.byte	W06
	.byte	47
	.byte	BEND, 64
	.byte	W03
	.byte	57
	.byte	W03
	.byte	PAN, 55
	.byte	BEND, 52
	.byte	W03
	.byte	44
	.byte	W03
	.byte	PAN, 61
	.byte	W03
	.byte	70
	.byte	BEND, 51
	.byte	W03
	.byte	PAN, 74
	.byte	W03
	.byte	BEND, 58
	.byte	W03
	.byte	PAN, 80
	.byte	W03
	.byte	BEND, 70
	.byte	W03
	.byte	PAN, 77
	.byte	BEND, 75
	.byte	W03
	.byte	84
	.byte	W03
	.byte	PAN, 72
	.byte	W03
	.byte	64
	.byte	BEND, 76
	.byte	W03
	.byte	PAN, 56
	.byte	BEND, 71
	.byte	W03
	.byte	PAN, 53
	.byte	W03
	.byte	47
	.byte	VOL, 98
	.byte	BEND, 64
	.byte	W03
	.byte	VOL, 90
	.byte	BEND, 57
	.byte	W03
	.byte	PAN, 55
	.byte	BEND, 52
	.byte	W01
	.byte	VOL, 80
	.byte	W02
	.byte	BEND, 44
	.byte	W01
	.byte	VOL, 71
	.byte	W02
	.byte	PAN, 61
	.byte	W02
	.byte	VOL, 58
	.byte	W01
	.byte	PAN, 70
	.byte	BEND, 51
	.byte	W03
	.byte	PAN, 74
	.byte	VOL, 45
	.byte	W02
	.byte	27
	.byte	W01
	.byte	BEND, 58
	.byte	W01
	.byte	VOL, 11
	.byte	W02
	.byte	FINE

se_m_sand_tomb_2: @ 0x0886E4BE
	.byte	KEYSH, 0
	.byte	VOICE, 57
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	N03, Cn3, v100
	.byte	W03
	.byte	En3, v080
	.byte	W04
	.byte	Dn3
	.byte	W03
	.byte	Cn3, v100
	.byte	W04
	.byte	En3, v080
	.byte	W04
	.byte	Dn3
	.byte	W03
	.byte	Cn3, v100
	.byte	W03
	.byte	W01
	.byte	En3, v080
	.byte	W03
	.byte	Dn3
	.byte	W04
	.byte	Cn3, v100
	.byte	W04
	.byte	En3, v080
	.byte	W03
	.byte	Dn3
	.byte	W04
	.byte	Cn3, v100
	.byte	W03
	.byte	En3, v080
	.byte	W02
	.byte	W02
	.byte	Dn3
	.byte	W04
	.byte	Cn3, v100
	.byte	W03
	.byte	En3, v080
	.byte	W04
	.byte	Dn3
	.byte	W03
	.byte	Cn3, v100
	.byte	W04
	.byte	En3, v080
	.byte	W04
	.byte	Dn3
	.byte	W03
	.byte	Cn3, v092
	.byte	W04
	.byte	En3, v060
	.byte	W03
	.byte	Dn3, v052
	.byte	W04
	.byte	Cn3, v060
	.byte	W04
	.byte	En3, v032
	.byte	W03
	.byte	N02, Dn3, v020
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_sand_tomb
se_m_sand_tomb: @ 0x0886E518
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886E428, 0x0886E4BE  @ parts
