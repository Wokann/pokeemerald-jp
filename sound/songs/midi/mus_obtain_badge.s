.include "sound/MPlayDef.s"

	.section .rodata

mus_obtain_badge_1: @ 0x08879F80
	.byte	KEYSH, 0
	.byte	W12
	.byte	TEMPO, 72
	.byte	VOICE, 82
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	PAN, 111
	.byte	N09, Fn4, v060
	.byte	W18
	.byte	N03, Dn4
	.byte	W06
	.byte	N24
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	VOICE, 80
	.byte	MOD, 0
	.byte	PAN, 64
	.byte	N06, Fn3, v072
	.byte	W06
	.byte	As2, v060
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Dn3, v072
	.byte	W06
	.byte	Fn3, v060
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 111
	.byte	N09, Gn4, v056
	.byte	W18
	.byte	N03, En4, v060
	.byte	W06
	.byte	N24
	.byte	W12
	.byte	MOD, 6
	.byte	W12
	.byte	VOICE, 80
	.byte	MOD, 0
	.byte	PAN, 64
	.byte	N06, Gn3, v072
	.byte	W06
	.byte	Cn3, v060
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En3, v072
	.byte	W06
	.byte	Gn3, v060
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 17
	.byte	N48, An4
	.byte	W05
	.byte	VOL, 76
	.byte	W04
	.byte	65
	.byte	W05
	.byte	68
	.byte	W01
	.byte	MOD, 6
	.byte	W04
	.byte	VOL, 71
	.byte	W05
	.byte	75
	.byte	W05
	.byte	77
	.byte	W04
	.byte	MOD, 8
	.byte	W01
	.byte	VOL, 80
	.byte	W05
	.byte	84
	.byte	W05
	.byte	87
	.byte	W04
	.byte	90
	.byte	MOD, 0
	.byte	N09
	.byte	W48
	.byte	FINE

mus_obtain_badge_2: @ 0x0887A00B
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 56
	.byte	VOL, 90
	.byte	PAN, 75
	.byte	N09, As4, v116
	.byte	W18
	.byte	N03, Fn4
	.byte	W06
	.byte	N44
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	VOL, 78
	.byte	W05
	.byte	63
	.byte	W05
	.byte	38
	.byte	W05
	.byte	14
	.byte	W03
	.byte	0
	.byte	W03
	.byte	90
	.byte	MOD, 0
	.byte	N03, An4, v100
	.byte	W03
	.byte	N06, As4, v116
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N09, Cn5
	.byte	W18
	.byte	N03, Gn4
	.byte	W06
	.byte	N44
	.byte	W12
	.byte	MOD, 6
	.byte	W12
	.byte	VOL, 78
	.byte	W05
	.byte	63
	.byte	W05
	.byte	38
	.byte	W05
	.byte	14
	.byte	W03
	.byte	0
	.byte	W03
	.byte	90
	.byte	MOD, 0
	.byte	N03, Bn4, v100
	.byte	W03
	.byte	N24, Cn5, v116
	.byte	W15
	.byte	MOD, 6
	.byte	W09
	.byte	0
	.byte	N48, Dn5
	.byte	W05
	.byte	VOL, 76
	.byte	W04
	.byte	65
	.byte	W05
	.byte	68
	.byte	W01
	.byte	MOD, 6
	.byte	W04
	.byte	VOL, 71
	.byte	W05
	.byte	75
	.byte	W05
	.byte	77
	.byte	W04
	.byte	MOD, 8
	.byte	W01
	.byte	VOL, 80
	.byte	W05
	.byte	84
	.byte	W05
	.byte	87
	.byte	W04
	.byte	90
	.byte	MOD, 0
	.byte	N09
	.byte	W48
	.byte	FINE

mus_obtain_badge_3: @ 0x0887A081
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 88
	.byte	VOL, 90
	.byte	N09, As1, v080
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N24
	.byte	W24
	.byte	N18, Dn2
	.byte	W18
	.byte	Cn2
	.byte	W18
	.byte	N12, As1
	.byte	W12
	.byte	N09, Cn2
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N24
	.byte	W24
	.byte	N18, En2
	.byte	W18
	.byte	Dn2
	.byte	W18
	.byte	N12, Cn2
	.byte	W12
	.byte	N06, Dn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N09, Dn2
	.byte	W48
	.byte	FINE

mus_obtain_badge_4: @ 0x0887A0B4
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 47
	.byte	VOL, 90
	.byte	PAN, 51
	.byte	N06, As1, v127
	.byte	W36
	.byte	As1, v100
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	As1, v127
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	As1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W36
	.byte	Cn2, v100
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Cn2, v127
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	Gn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Dn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn2
	.byte	W48
	.byte	FINE

mus_obtain_badge_5: @ 0x0887A0EC
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 83
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	PAN, 16
	.byte	BEND, 64
	.byte	N09, Dn4, v060
	.byte	W18
	.byte	N03, As3
	.byte	W06
	.byte	N24
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	0
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 112
	.byte	BEND, 62
	.byte	N06, Fn3, v052
	.byte	W06
	.byte	PAN, 16
	.byte	N06, As2
	.byte	W06
	.byte	PAN, 112
	.byte	N06, Dn3
	.byte	W06
	.byte	PAN, 16
	.byte	N06, Fn3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, Dn3
	.byte	W06
	.byte	PAN, 16
	.byte	N06, Fn3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, As3
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 16
	.byte	BEND, 64
	.byte	N09, En4, v060
	.byte	W18
	.byte	N03, Cn4
	.byte	W06
	.byte	N24
	.byte	W12
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 112
	.byte	BEND, 62
	.byte	N06, Gn3, v052
	.byte	W06
	.byte	PAN, 16
	.byte	N06, Cn3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, En3
	.byte	W06
	.byte	PAN, 16
	.byte	N06, Gn3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, En3
	.byte	W06
	.byte	PAN, 16
	.byte	N06, Gn3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, Cn4
	.byte	W06
	.byte	VOICE, 83
	.byte	BEND, 64
	.byte	N48, Fs4, v060
	.byte	W05
	.byte	VOL, 76
	.byte	W04
	.byte	65
	.byte	W05
	.byte	68
	.byte	W01
	.byte	MOD, 6
	.byte	W04
	.byte	VOL, 71
	.byte	W05
	.byte	75
	.byte	W05
	.byte	77
	.byte	W04
	.byte	MOD, 8
	.byte	W01
	.byte	VOL, 80
	.byte	W05
	.byte	84
	.byte	W05
	.byte	87
	.byte	W04
	.byte	90
	.byte	MOD, 0
	.byte	N09
	.byte	W48
	.byte	FINE

mus_obtain_badge_6: @ 0x0887A197
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 56
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	W68
	.byte	W01
	.byte	N03, En4, v080
	.byte	W03
	.byte	N06, Fn4, v100
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	W68
	.byte	W01
	.byte	N03, Fs4, v080
	.byte	W03
	.byte	N24, Gn4, v100
	.byte	W24
	.byte	W96
	.byte	FINE

mus_obtain_badge_7: @ 0x0887A1B8
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 0
	.byte	VOL, 90
	.byte	N06, En1, v096
	.byte	N24, Bn2, v100
	.byte	W18
	.byte	N06, En1, v096
	.byte	W06
	.byte	En1, v120
	.byte	W12
	.byte	N03, En1, v100
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N03, En1, v084
	.byte	W03
	.byte	En1, v080
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, En1, v096
	.byte	N24, Bn2, v100
	.byte	W18
	.byte	N06, En1, v096
	.byte	W06
	.byte	En1, v120
	.byte	W12
	.byte	N03, En1, v100
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N03, En1, v084
	.byte	W03
	.byte	En1, v080
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, En1, v096
	.byte	N24, Bn2, v100
	.byte	W18
	.byte	N06, En1, v096
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	En1, v120
	.byte	N24, Bn2, v100
	.byte	W48
	.byte	FINE

	.align 2, 0
	.globl mus_obtain_badge
mus_obtain_badge: @ 0x0887A234
	.byte 0x07, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x08879F80, 0x0887A00B, 0x0887A081, 0x0887A0B4, 0x0887A0EC, 0x0887A197, 0x0887A1B8  @ parts
