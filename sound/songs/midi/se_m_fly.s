.include "sound/MPlayDef.s"

	.section .rodata

se_m_fly_1: @ 0x0886B628
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 2
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 90
	.byte	BEND, 64
	.byte	N01, En2, v127
	.byte	W01
	.byte	VOL, 55
	.byte	PAN, 74
	.byte	BEND, 48
	.byte	N07, An1
	.byte	W01
	.byte	VOL, 71
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	W01
	.byte	VOL, 86
	.byte	PAN, 55
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 110
	.byte	PAN, 64
	.byte	BEND, 97
	.byte	W02
	.byte	PAN, 74
	.byte	BEND, 118
	.byte	W01
	.byte	PAN, 64
	.byte	BEND, 127
	.byte	W02
	.byte	VOL, 90
	.byte	PAN, 74
	.byte	BEND, 65
	.byte	N04
	.byte	W01
	.byte	VOL, 54
	.byte	PAN, 64
	.byte	BEND, 102
	.byte	W02
	.byte	VOL, 83
	.byte	PAN, 55
	.byte	BEND, 112
	.byte	W01
	.byte	VOL, 110
	.byte	PAN, 64
	.byte	BEND, 127
	.byte	W03
	.byte	VOL, 90
	.byte	BEND, 64
	.byte	N01, Ds2, v104
	.byte	W02
	.byte	PAN, 74
	.byte	VOL, 55
	.byte	BEND, 48
	.byte	N07, Gs1, v100
	.byte	W01
	.byte	PAN, 64
	.byte	VOL, 71
	.byte	BEND, 64
	.byte	W01
	.byte	PAN, 55
	.byte	VOL, 86
	.byte	BEND, 81
	.byte	W01
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 97
	.byte	W01
	.byte	PAN, 74
	.byte	BEND, 118
	.byte	W02
	.byte	PAN, 64
	.byte	BEND, 127
	.byte	W02
	.byte	PAN, 74
	.byte	VOL, 90
	.byte	BEND, 65
	.byte	N04
	.byte	W01
	.byte	PAN, 64
	.byte	VOL, 54
	.byte	BEND, 102
	.byte	W01
	.byte	PAN, 55
	.byte	VOL, 83
	.byte	BEND, 112
	.byte	W02
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 127
	.byte	W03
	.byte	VOL, 90
	.byte	BEND, 64
	.byte	N01, Dn2, v088
	.byte	W01
	.byte	PAN, 74
	.byte	VOL, 55
	.byte	BEND, 48
	.byte	N07, Gn1, v060
	.byte	W02
	.byte	PAN, 64
	.byte	VOL, 71
	.byte	BEND, 64
	.byte	W01
	.byte	PAN, 55
	.byte	VOL, 86
	.byte	BEND, 81
	.byte	W01
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 97
	.byte	W01
	.byte	PAN, 74
	.byte	BEND, 118
	.byte	W01
	.byte	PAN, 64
	.byte	BEND, 127
	.byte	W03
	.byte	PAN, 74
	.byte	VOL, 90
	.byte	BEND, 65
	.byte	N04
	.byte	W01
	.byte	PAN, 64
	.byte	VOL, 54
	.byte	BEND, 102
	.byte	W01
	.byte	PAN, 55
	.byte	VOL, 83
	.byte	BEND, 112
	.byte	W01
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 127
	.byte	W02
	.byte	FINE

se_m_fly_2: @ 0x0886B71C
	.byte	KEYSH, 0
	.byte	VOICE, 25
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	N08, Cn2, v040
	.byte	W01
	.byte	VOL, 72
	.byte	W01
	.byte	87
	.byte	W01
	.byte	110
	.byte	W01
	.byte	89
	.byte	W02
	.byte	49
	.byte	W01
	.byte	14
	.byte	W02
	.byte	110
	.byte	N04, Gn4
	.byte	W01
	.byte	VOL, 84
	.byte	W02
	.byte	110
	.byte	W02
	.byte	55
	.byte	W02
	.byte	110
	.byte	N08, Cn2, v032
	.byte	W02
	.byte	VOL, 72
	.byte	W01
	.byte	87
	.byte	W01
	.byte	110
	.byte	W01
	.byte	89
	.byte	W01
	.byte	49
	.byte	W02
	.byte	14
	.byte	W02
	.byte	110
	.byte	N04, Gn4
	.byte	W01
	.byte	VOL, 84
	.byte	W01
	.byte	110
	.byte	W03
	.byte	55
	.byte	W02
	.byte	110
	.byte	N08, Cn2, v020
	.byte	W01
	.byte	VOL, 72
	.byte	W02
	.byte	87
	.byte	W01
	.byte	110
	.byte	W01
	.byte	89
	.byte	W01
	.byte	49
	.byte	W01
	.byte	14
	.byte	W03
	.byte	110
	.byte	N04, Gn4
	.byte	W01
	.byte	VOL, 84
	.byte	W01
	.byte	110
	.byte	W03
	.byte	55
	.byte	FINE

	.align 2, 0
	.globl se_m_fly
se_m_fly: @ 0x0886B77C
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886B628, 0x0886B71C  @ parts
