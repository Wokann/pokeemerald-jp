.include "sound/MPlayDef.s"

	.section .rodata

mus_obtain_tmhm_1: @ 0x0887A548
	.byte	KEYSH, 0
	.byte	W12
	.byte	TEMPO, 70
	.byte	VOICE, 73
	.byte	PAN, 17
	.byte	VOL, 90
	.byte	N06, Dn4, v096
	.byte	W12
	.byte	Gn3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	N30, Dn4
	.byte	W12
	.byte	MOD, 6
	.byte	W18
	.byte	0
	.byte	W06
	.byte	N06, Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N48, Fs4
	.byte	W18
	.byte	MOD, 6
	.byte	W06
	.byte	W24
	.byte	W24
	.byte	FINE

mus_obtain_tmhm_2: @ 0x0887A573
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 73
	.byte	PAN, 64
	.byte	VOL, 90
	.byte	N06, Gn4, v116
	.byte	W12
	.byte	Dn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	N30, Bn4
	.byte	W12
	.byte	MOD, 6
	.byte	W18
	.byte	0
	.byte	W06
	.byte	N06, An4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	N48, Dn5
	.byte	W18
	.byte	MOD, 6
	.byte	W06
	.byte	W24
	.byte	W24
	.byte	FINE

mus_obtain_tmhm_3: @ 0x0887A59C
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 58
	.byte	VOL, 90
	.byte	N12, Gn1, v120
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	Fn1
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N48, Dn1
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

mus_obtain_tmhm_4: @ 0x0887A5B3
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 82
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 64
	.byte	VOL, 90
	.byte	N12, Dn3, v056
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	N06, Gn2, v068
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	N12, Fn3, v056
	.byte	W24
	.byte	N24
	.byte	W03
	.byte	VOL, 79
	.byte	W03
	.byte	76
	.byte	W02
	.byte	79
	.byte	W04
	.byte	80
	.byte	W02
	.byte	83
	.byte	W03
	.byte	86
	.byte	W03
	.byte	90
	.byte	W04
	.byte	N06, An2, v048
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	N08, Dn4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N06, Dn5
	.byte	W24
	.byte	FINE

mus_obtain_tmhm_5: @ 0x0887A5F7
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 83
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 112
	.byte	VOL, 90
	.byte	N12, Bn2, v048
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	N06, Dn2, v056
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N12, Cn3, v048
	.byte	W24
	.byte	N24
	.byte	W03
	.byte	VOL, 79
	.byte	W03
	.byte	76
	.byte	W02
	.byte	79
	.byte	W04
	.byte	80
	.byte	W02
	.byte	83
	.byte	W03
	.byte	86
	.byte	W03
	.byte	90
	.byte	W04
	.byte	BEND, 62
	.byte	W02
	.byte	N06, An2, v024
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An3
	.byte	W04
	.byte	W02
	.byte	N08, Dn4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	An4
	.byte	W06
	.byte	W02
	.byte	N06, Dn5
	.byte	W22
	.byte	FINE

mus_obtain_tmhm_6: @ 0x0887A640
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 87
	.byte	VOL, 90
	.byte	PAN, 112
	.byte	N12, Gn2, v048
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	Fn2
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N36, Dn2
	.byte	W24
	.byte	W12
	.byte	N12, Dn2, v024
	.byte	W12
	.byte	W24
	.byte	FINE

mus_obtain_tmhm_7: @ 0x0887A65D
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 0
	.byte	VOL, 90
	.byte	N04, En1, v100
	.byte	W12
	.byte	N04
	.byte	W04
	.byte	En1, v068
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v100
	.byte	W12
	.byte	N04
	.byte	W04
	.byte	En1, v072
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v100
	.byte	W12
	.byte	N04
	.byte	W04
	.byte	En1, v072
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v100
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W04
	.byte	En1, v040
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v044
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v072
	.byte	W04
	.byte	En1, v048
	.byte	W04
	.byte	En1, v056
	.byte	W04
	.byte	En1, v060
	.byte	W04
	.byte	En1, v064
	.byte	W04
	.byte	N05, En1, v068
	.byte	W04
	.byte	W02
	.byte	En1, v104
	.byte	W22
	.byte	FINE

	.align 2, 0
	.globl mus_obtain_tmhm
mus_obtain_tmhm: @ 0x0887A6B0
	.byte 0x07, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x0887A548, 0x0887A573, 0x0887A59C, 0x0887A5B3, 0x0887A5F7, 0x0887A640, 0x0887A65D  @ parts
