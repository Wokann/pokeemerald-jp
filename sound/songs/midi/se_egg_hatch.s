.include "sound/MPlayDef.s"

	.section .rodata

se_egg_hatch_1: @ 0x0886A354
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 21
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 120
	.byte	BEND, 65
	.byte	N01, Bn5, v127
	.byte	W01
	.byte	Cn5, v100
	.byte	W01
	.byte	VOICE, 18
	.byte	N01, Cn4, v127
	.byte	W02
	.byte	VOICE, 36
	.byte	N19, Cn6, v040
	.byte	W02
	.byte	VOL, 63
	.byte	BEND, 69
	.byte	W01
	.byte	VOL, 77
	.byte	BEND, 77
	.byte	W01
	.byte	VOL, 91
	.byte	BEND, 85
	.byte	W01
	.byte	VOL, 106
	.byte	BEND, 97
	.byte	W01
	.byte	VOL, 120
	.byte	W05
	.byte	109
	.byte	W01
	.byte	102
	.byte	W02
	.byte	84
	.byte	W01
	.byte	68
	.byte	W01
	.byte	56
	.byte	W01
	.byte	24
	.byte	W01
	.byte	10
	.byte	W02
	.byte	FINE

se_egg_hatch_2: @ 0x0886A39B
	.byte	KEYSH, 0
	.byte	VOL, 120
	.byte	PAN, 64
	.byte	BEND, 65
	.byte	W07
	.byte	VOICE, 46
	.byte	N01, Cn6, v100
	.byte	W02
	.byte	BEND, 68
	.byte	N01, Gn5, v088
	.byte	W03
	.byte	BEND, 72
	.byte	N01, Cn6, v072
	.byte	W02
	.byte	BEND, 80
	.byte	N01, Gn5, v056
	.byte	W02
	.byte	BEND, 87
	.byte	N01, Cn6, v040
	.byte	W03
	.byte	BEND, 97
	.byte	N01, Gn5, v028
	.byte	W02
	.byte	BEND, 117
	.byte	N01, Cn6, v012
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_egg_hatch
se_egg_hatch: @ 0x0886A3D0
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886A354, 0x0886A39B  @ parts
