.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_victory_wild_1: @ 0x088F8540
	.byte	KEYSH, 0
	.byte	TEMPO, 70
	.byte	W09
	.byte	VOICE, 73
	.byte	VOL, 90
	.byte	BENDR, 3
	.byte	PAN, 56
	.byte	BEND, 64
	.byte	N06, En4, v112
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	N68, Bn4
	.byte	W06
	.byte	VOL, 77
	.byte	W03
	.byte	68
	.byte	W03
	.byte	59
	.byte	W06
	.byte	51
	.byte	W06
	.byte	42
	.byte	W12
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 50
	.byte	W06
	.byte	55
	.byte	W03
	.byte	63
	.byte	W03
	.byte	71
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W15
mus_rg_victory_wild_1_B1:
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N06, Bn4, v112
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	Cs5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Bn4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	Cs5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Bn4
	.byte	W24
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	As4
	.byte	W06
mus_rg_victory_wild_1_000:
	.byte	N06, Cn5, v112
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	PEND
	.byte	Dn5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Cn5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_victory_wild_1_000
	.byte	N06, Dn5, v112
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Cn5
	.byte	W24
	.byte	Bn3
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_victory_wild_1_B1
	.byte	FINE

mus_rg_victory_wild_2: @ 0x088F8603
	.byte	KEYSH, 0
	.byte	W09
	.byte	VOICE, 56
	.byte	VOL, 90
	.byte	PAN, 74
	.byte	N06, Gs3, v080
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N68, En4, v100
	.byte	W06
	.byte	VOL, 77
	.byte	W03
	.byte	68
	.byte	W03
	.byte	59
	.byte	W06
	.byte	51
	.byte	W06
	.byte	42
	.byte	W12
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 50
	.byte	W06
	.byte	55
	.byte	W03
	.byte	63
	.byte	W03
	.byte	71
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W15
mus_rg_victory_wild_2_B1:
	.byte	VOICE, 56
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	W12
	.byte	N06, En3, v092
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W36
	.byte	VOICE, 47
	.byte	PAN, 74
	.byte	N12, An1, v112
	.byte	W12
	.byte	Bn1
	.byte	W48
	.byte	VOICE, 56
	.byte	PAN, 64
	.byte	W12
	.byte	N06, En3, v092
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	VOICE, 47
	.byte	PAN, 74
	.byte	N12, An1, v112
	.byte	W24
	.byte	Bn1
	.byte	W48
mus_rg_victory_wild_2_000:
	.byte	VOICE, 56
	.byte	PAN, 64
	.byte	W12
	.byte	N06, Fn3, v092
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W36
	.byte	VOICE, 47
	.byte	PAN, 74
	.byte	N12, As1, v112
	.byte	W12
	.byte	Cn2
	.byte	W48
	.byte	PATT
	.4byte	mus_rg_victory_wild_2_000
	.byte	N06, Fn3, v092
	.byte	W24
	.byte	VOICE, 47
	.byte	PAN, 74
	.byte	N12, As1, v112
	.byte	W24
	.byte	Cn2
	.byte	W48
	.byte	GOTO
	.4byte	mus_rg_victory_wild_2_B1
	.byte	FINE

mus_rg_victory_wild_3: @ 0x088F86A2
	.byte	KEYSH, 0
	.byte	W09
	.byte	VOICE, 58
	.byte	VOL, 90
	.byte	W24
	.byte	N21, En1, v127
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Bn0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Gs0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
mus_rg_victory_wild_3_B1:
	.byte	VOL, 90
	.byte	N21, En1, v127
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Bn0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, En1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Bn0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N48, An1
	.byte	W06
	.byte	VOL, 75
	.byte	W03
	.byte	65
	.byte	W06
	.byte	60
	.byte	W06
	.byte	65
	.byte	W06
	.byte	72
	.byte	W03
	.byte	77
	.byte	W03
	.byte	86
	.byte	W06
	.byte	90
	.byte	W09
	.byte	70
	.byte	N48, Bn1
	.byte	W06
	.byte	VOL, 73
	.byte	W06
	.byte	75
	.byte	W06
	.byte	78
	.byte	W06
	.byte	82
	.byte	W09
	.byte	86
	.byte	W06
	.byte	90
	.byte	W09
	.byte	N21, En1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Bn0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, En1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Bn0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N24, An1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W30
	.byte	90
	.byte	N21, En1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Cn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Fn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Cn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Fn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Cn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N48, As1
	.byte	W06
	.byte	VOL, 75
	.byte	W03
	.byte	65
	.byte	W06
	.byte	60
	.byte	W06
	.byte	65
	.byte	W06
	.byte	72
	.byte	W03
	.byte	77
	.byte	W03
	.byte	86
	.byte	W06
	.byte	90
	.byte	W09
	.byte	70
	.byte	N48, Cn2
	.byte	W06
	.byte	VOL, 73
	.byte	W06
	.byte	75
	.byte	W06
	.byte	78
	.byte	W06
	.byte	82
	.byte	W09
	.byte	86
	.byte	W06
	.byte	90
	.byte	W09
	.byte	N21, Fn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Cn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Fn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N21, Cn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N24, As1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W30
	.byte	90
	.byte	N24, Fn1
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	90
	.byte	N24, Bn0
	.byte	W12
	.byte	VOL, 82
	.byte	W03
	.byte	68
	.byte	W03
	.byte	41
	.byte	W03
	.byte	28
	.byte	W03
	.byte	GOTO
	.4byte	mus_rg_victory_wild_3_B1
	.byte	FINE

mus_rg_victory_wild_4: @ 0x088F883D
	.byte	KEYSH, 0
	.byte	W09
	.byte	VOICE, 82
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 16
	.byte	VOL, 90
	.byte	N06, Bn2, v052
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	N72, Gs3
	.byte	W06
	.byte	VOL, 77
	.byte	W03
	.byte	68
	.byte	W03
	.byte	59
	.byte	W06
	.byte	51
	.byte	W06
	.byte	42
	.byte	W15
	.byte	50
	.byte	W06
	.byte	55
	.byte	W03
	.byte	63
	.byte	W03
	.byte	71
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W15
mus_rg_victory_wild_4_B1:
	.byte	PAN, 64
	.byte	W12
	.byte	N06, Bn2, v060
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Cs3
	.byte	W96
	.byte	W12
	.byte	Bn2
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Cs3
	.byte	W96
mus_rg_victory_wild_4_000:
	.byte	W12
	.byte	N06, Cn3, v060
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	Dn3
	.byte	W96
	.byte	PATT
	.4byte	mus_rg_victory_wild_4_000
	.byte	N06, Dn3, v060
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_victory_wild_4_B1
	.byte	FINE

mus_rg_victory_wild_5: @ 0x088F88A6
	.byte	KEYSH, 0
	.byte	W09
	.byte	VOICE, 80
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 112
	.byte	VOL, 90
	.byte	N06, Gs2, v052
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N72, En3
	.byte	W06
	.byte	VOL, 77
	.byte	W03
	.byte	68
	.byte	W03
	.byte	59
	.byte	W06
	.byte	51
	.byte	W06
	.byte	42
	.byte	W15
	.byte	50
	.byte	W06
	.byte	55
	.byte	W03
	.byte	63
	.byte	W03
	.byte	71
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W15
mus_rg_victory_wild_5_B1:
	.byte	VOICE, 83
	.byte	PAN, 112
	.byte	N03, Bn5, v032
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	Cs6
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	Bn5
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	Cs6
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	Bn5
	.byte	W48
mus_rg_victory_wild_5_000:
	.byte	N03, Cn6, v032
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	Cn6
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	PEND
	.byte	Dn6
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	Cn6
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_victory_wild_5_000
	.byte	N03, Dn6, v032
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	Cn6
	.byte	W48
	.byte	GOTO
	.4byte	mus_rg_victory_wild_5_B1
	.byte	FINE

mus_rg_victory_wild_6: @ 0x088F8940
	.byte	KEYSH, 0
	.byte	W09
	.byte	VOICE, 81
	.byte	VOL, 90
	.byte	W36
	.byte	N06, Ds5, v080
	.byte	W06
	.byte	Ds5, v032
	.byte	W06
	.byte	BEND, 66
	.byte	N06, En5, v080
	.byte	W12
	.byte	En5, v032
	.byte	W12
	.byte	En5, v080
	.byte	W12
	.byte	En5, v032
	.byte	W12
mus_rg_victory_wild_6_B1:
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	W96
	.byte	N06, An4, v048
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Fs4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	W96
	.byte	An4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Gs4
	.byte	W48
	.byte	W96
	.byte	As4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Gn4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	W96
	.byte	As4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, An4
	.byte	W48
	.byte	GOTO
	.4byte	mus_rg_victory_wild_6_B1
	.byte	FINE

mus_rg_victory_wild_7: @ 0x088F89AA
	.byte	KEYSH, 0
	.byte	W09
	.byte	VOICE, 0
	.byte	VOL, 90
	.byte	W24
	.byte	N03, En1, v112
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, En1, v092
	.byte	W06
	.byte	En1, v060
	.byte	W06
	.byte	En1, v064
	.byte	W06
	.byte	En1, v072
	.byte	W12
	.byte	En1, v084
	.byte	W06
	.byte	En1, v096
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	En1, v084
	.byte	W06
	.byte	En1, v112
	.byte	W06
	.byte	En1, v084
	.byte	W06
mus_rg_victory_wild_7_B1:
	.byte	N06, En1, v076
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	En1, v064
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v064
	.byte	W12
	.byte	En1, v076
	.byte	W06
	.byte	En1, v064
	.byte	W06
	.byte	En1, v076
	.byte	W12
	.byte	En1, v084
	.byte	W06
	.byte	En1, v064
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v064
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	En1, v076
	.byte	W06
	.byte	En1, v064
	.byte	W06
	.byte	PEND
mus_rg_victory_wild_7_000:
	.byte	N06, En1, v112
	.byte	W24
	.byte	Fs2, v064
	.byte	W24
	.byte	N12, Bn2, v092
	.byte	W24
	.byte	N06, En1, v112
	.byte	N03, Fs2, v064
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, Fs2, v040
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v052
	.byte	W06
	.byte	En1, v088
	.byte	N06, Fs2, v060
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_victory_wild_7_B1
	.byte	PATT
	.4byte	mus_rg_victory_wild_7_000
	.byte	PATT
	.4byte	mus_rg_victory_wild_7_B1
	.byte	PATT
	.4byte	mus_rg_victory_wild_7_000
	.byte	PATT
	.4byte	mus_rg_victory_wild_7_B1
	.byte	PATT
	.4byte	mus_rg_victory_wild_7_000
	.byte	GOTO
	.4byte	mus_rg_victory_wild_7_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_victory_wild
mus_rg_victory_wild: @ 0x088F8A4C
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_victory_wild  @ tone
	.4byte mus_rg_victory_wild_1, mus_rg_victory_wild_2, mus_rg_victory_wild_3, mus_rg_victory_wild_4, mus_rg_victory_wild_5, mus_rg_victory_wild_6, mus_rg_victory_wild_7  @ parts
