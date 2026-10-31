.include "sound/MPlayDef.s"

	.section .rodata

mus_b_factory_1: @ 0x088C4AE8
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	VOICE, 29
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 62
	.byte	W72
	.byte	W96
mus_b_factory_1_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 29
	.byte	PAN, 32
	.byte	BEND, 64
	.byte	N06, Cn2, v112
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N12, Cn3
	.byte	W06
	.byte	PAN, 64
	.byte	W06
	.byte	N06, En2
	.byte	W01
	.byte	PAN, 96
	.byte	W05
	.byte	N06, Fn2
	.byte	W06
	.byte	Cn2
	.byte	W01
	.byte	PAN, 32
	.byte	W05
	.byte	N06, Dn2
	.byte	W04
	.byte	PAN, 64
	.byte	W02
	.byte	N06, Fn2
	.byte	W06
	.byte	Gn2
	.byte	W01
	.byte	PAN, 95
	.byte	W05
	.byte	N06, Bn2
	.byte	W06
	.byte	PAN, 48
	.byte	BEND, 127
	.byte	N24, Dn2
	.byte	W03
	.byte	BEND, 102
	.byte	W03
	.byte	90
	.byte	W02
	.byte	64
	.byte	W04
	.byte	48
	.byte	W03
	.byte	32
	.byte	W03
	.byte	16
	.byte	W03
	.byte	1
	.byte	W03
	.byte	64
	.byte	W96
	.byte	W96
	.byte	VOICE, 12
	.byte	VOL, 50
	.byte	PAN, 46
	.byte	N05, Fn3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	Cn3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	VOL, 56
	.byte	BEND, 65
	.byte	N05, Dn3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	BEND, 66
	.byte	N05, En3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	VOL, 62
	.byte	BEND, 64
	.byte	N05, Gn3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	Dn3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	BEND, 64
	.byte	N05, En3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	BEND, 65
	.byte	N05, Fs3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	VOL, 50
	.byte	BEND, 64
	.byte	W96
	.byte	W96
	.byte	VOICE, 60
	.byte	PAN, 41
	.byte	N06, Gs3
	.byte	W18
	.byte	En3
	.byte	W06
	.byte	N24, Bn3
	.byte	W15
	.byte	MOD, 7
	.byte	W06
	.byte	VOL, 37
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 50
	.byte	N24, An3
	.byte	W24
	.byte	Gs3
	.byte	W24
	.byte	N06, Ds3
	.byte	W18
	.byte	En3
	.byte	W06
	.byte	N48, Fs3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	VOL, 37
	.byte	W02
	.byte	28
	.byte	W04
	.byte	19
	.byte	W02
	.byte	15
	.byte	W01
	.byte	11
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 50
	.byte	W24
	.byte	VOICE, 14
	.byte	PAN, 82
	.byte	VOL, 75
	.byte	W12
	.byte	N84, Gs3, v120
	.byte	W36
	.byte	PAN, 80
	.byte	W02
	.byte	80
	.byte	W04
	.byte	76
	.byte	W02
	.byte	73
	.byte	W04
	.byte	70
	.byte	W02
	.byte	66
	.byte	W04
	.byte	64
	.byte	W02
	.byte	62
	.byte	W04
	.byte	57
	.byte	VOL, 70
	.byte	W02
	.byte	PAN, 53
	.byte	VOL, 59
	.byte	W04
	.byte	PAN, 50
	.byte	VOL, 50
	.byte	W02
	.byte	PAN, 46
	.byte	VOL, 44
	.byte	W04
	.byte	PAN, 41
	.byte	VOL, 32
	.byte	W02
	.byte	PAN, 35
	.byte	VOL, 22
	.byte	W04
	.byte	PAN, 32
	.byte	VOL, 15
	.byte	W02
	.byte	PAN, 27
	.byte	VOL, 14
	.byte	W01
	.byte	6
	.byte	W03
	.byte	PAN, 96
	.byte	VOL, 79
	.byte	W96
	.byte	GOTO
	.4byte	mus_b_factory_1_B1
	.byte	FINE

mus_b_factory_2: @ 0x088C4C24
	.byte	KEYSH, 0
	.byte	VOICE, 4
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 100
	.byte	N01, En2, v112
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 5
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En3
	.byte	W06
mus_b_factory_2_B1:
	.byte	N04, Gn2, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	VOICE, 1
	.byte	N04, En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 3
	.byte	W06
	.byte	N04, En3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	VOICE, 2
	.byte	N01, En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	En3
	.byte	W06
mus_b_factory_2_000:
	.byte	VOICE, 4
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
mus_b_factory_2_001:
	.byte	VOICE, 5
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
mus_b_factory_2_002:
	.byte	VOICE, 1
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
mus_b_factory_2_003:
	.byte	VOICE, 3
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 2
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
mus_b_factory_2_004:
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 3
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_2_002
	.byte	PATT
	.4byte	mus_b_factory_2_001
mus_b_factory_2_005:
	.byte	VOICE, 4
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 39
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
mus_b_factory_2_006:
	.byte	VOICE, 87
	.byte	N01, En1, v048
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_2_002
	.byte	PATT
	.4byte	mus_b_factory_2_002
	.byte	VOICE, 3
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 2
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 87
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 2
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 3
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
mus_b_factory_2_007:
	.byte	VOICE, 1
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 39
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_2_001
	.byte	PATT
	.4byte	mus_b_factory_2_000
	.byte	VOICE, 4
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 87
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 5
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 39
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 2
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PATT
	.4byte	mus_b_factory_2_007
	.byte	PATT
	.4byte	mus_b_factory_2_003
	.byte	PATT
	.4byte	mus_b_factory_2_004
	.byte	PATT
	.4byte	mus_b_factory_2_002
	.byte	PATT
	.4byte	mus_b_factory_2_001
	.byte	PATT
	.4byte	mus_b_factory_2_005
	.byte	PATT
	.4byte	mus_b_factory_2_006
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 39
	.byte	W06
	.byte	N06, En1
	.byte	W06
	.byte	N12, En2
	.byte	W12
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N04, En1, v032
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	PATT
	.4byte	mus_b_factory_2_002
	.byte	VOICE, 3
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 2
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 87
	.byte	BEND, 64
	.byte	N06, Gn1
	.byte	W06
	.byte	N03, Gn2
	.byte	W06
	.byte	N12, Gn1
	.byte	W12
	.byte	N72, Bn3, v052
	.byte	W12
	.byte	MOD, 9
	.byte	W12
	.byte	32
	.byte	W24
	.byte	64
	.byte	W01
	.byte	BEND, 66
	.byte	W01
	.byte	67
	.byte	W01
	.byte	70
	.byte	W01
	.byte	73
	.byte	W02
	.byte	77
	.byte	W01
	.byte	81
	.byte	W01
	.byte	86
	.byte	W01
	.byte	89
	.byte	W01
	.byte	95
	.byte	W02
	.byte	MOD, 127
	.byte	BEND, 101
	.byte	W01
	.byte	107
	.byte	W01
	.byte	116
	.byte	W01
	.byte	123
	.byte	W01
	.byte	126
	.byte	W02
	.byte	127
	.byte	W06
	.byte	VOICE, 39
	.byte	BEND, 67
	.byte	N01, En1, v048
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	VOICE, 4
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 6
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 7
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 8
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 39
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 9
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 10
	.byte	W06
	.byte	N03, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_factory_2_B1
	.byte	FINE

mus_b_factory_3: @ 0x088C4FB2
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 88
	.byte	PAN, 64
	.byte	W72
	.byte	W96
mus_b_factory_3_B1:
	.byte	PAN, 96
	.byte	N04, Gn4, v056
	.byte	W06
	.byte	PAN, 32
	.byte	N04, En4, v060
	.byte	W18
	.byte	PAN, 96
	.byte	W18
	.byte	N04, En4, v052
	.byte	W06
	.byte	VOICE, 38
	.byte	W24
	.byte	PAN, 11
	.byte	N01, En1, v076
	.byte	W01
	.byte	Fn1
	.byte	W01
	.byte	Fs1, v080
	.byte	W01
	.byte	Gn1
	.byte	W01
	.byte	Gs1
	.byte	W02
	.byte	PAN, 11
	.byte	N01, An1, v084
	.byte	W01
	.byte	PAN, 15
	.byte	N01, As1
	.byte	W01
	.byte	PAN, 22
	.byte	N01, Bn1
	.byte	W01
	.byte	PAN, 30
	.byte	N01, Cn2, v088
	.byte	W01
	.byte	PAN, 32
	.byte	N01, Cs2
	.byte	W02
	.byte	PAN, 37
	.byte	N01, Dn2
	.byte	W01
	.byte	PAN, 44
	.byte	N01, Ds2
	.byte	W01
	.byte	PAN, 48
	.byte	N01, En2, v092
	.byte	W01
	.byte	PAN, 55
	.byte	N01, Fn2
	.byte	W01
	.byte	PAN, 64
	.byte	N01, Fs2
	.byte	W02
	.byte	PAN, 71
	.byte	N01, Gn2, v096
	.byte	W01
	.byte	PAN, 76
	.byte	N01, Gs2
	.byte	W01
	.byte	PAN, 80
	.byte	N01, An2
	.byte	W01
	.byte	PAN, 87
	.byte	N01, As2
	.byte	W01
	.byte	PAN, 104
	.byte	N01, Bn2, v112
	.byte	W02
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W72
	.byte	VOICE, 47
	.byte	PAN, 80
	.byte	W12
	.byte	N06, En4, v048
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PAN, 32
	.byte	N24, En3, v060
	.byte	W96
	.byte	PAN, 79
	.byte	N06, En4, v048
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	PAN, 32
	.byte	N06
	.byte	W06
	.byte	Bn3, v056
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	PAN, 96
	.byte	N06, Bn3, v052
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PAN, 32
	.byte	N24, En3, v060
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	BEND, 64
	.byte	W96
	.byte	VOICE, 35
	.byte	PAN, 32
	.byte	VOL, 64
	.byte	BEND, 65
	.byte	N01, En1, v064
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 96
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 95
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 32
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 95
	.byte	N01, Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	En1, v080
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 95
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 95
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 32
	.byte	N01, Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 32
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 96
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 95
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 32
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 95
	.byte	N04, Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 95
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 95
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 32
	.byte	N04, Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	VOICE, 38
	.byte	PAN, 32
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 96
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 95
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 32
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 95
	.byte	N04, Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	BEND, 66
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 95
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 95
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 32
	.byte	N04, Gn2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	PAN, 32
	.byte	MOD, 127
	.byte	VOL, 81
	.byte	BEND, 127
	.byte	N48, Dn2, v088
	.byte	W02
	.byte	BEND, 126
	.byte	W01
	.byte	124
	.byte	W01
	.byte	121
	.byte	W02
	.byte	117
	.byte	W01
	.byte	110
	.byte	W01
	.byte	PAN, 37
	.byte	W01
	.byte	40
	.byte	W01
	.byte	47
	.byte	BEND, 107
	.byte	W02
	.byte	PAN, 51
	.byte	BEND, 105
	.byte	W01
	.byte	PAN, 57
	.byte	BEND, 99
	.byte	W01
	.byte	PAN, 60
	.byte	BEND, 96
	.byte	W01
	.byte	PAN, 64
	.byte	BEND, 91
	.byte	W01
	.byte	PAN, 72
	.byte	W02
	.byte	BEND, 89
	.byte	W01
	.byte	PAN, 77
	.byte	BEND, 86
	.byte	W01
	.byte	PAN, 80
	.byte	BEND, 84
	.byte	W01
	.byte	PAN, 82
	.byte	BEND, 78
	.byte	W01
	.byte	PAN, 88
	.byte	BEND, 75
	.byte	W02
	.byte	70
	.byte	W01
	.byte	PAN, 93
	.byte	BEND, 68
	.byte	W01
	.byte	PAN, 96
	.byte	BEND, 59
	.byte	W01
	.byte	54
	.byte	W01
	.byte	VOL, 81
	.byte	PAN, 102
	.byte	BEND, 46
	.byte	W02
	.byte	VOL, 75
	.byte	PAN, 105
	.byte	BEND, 42
	.byte	W01
	.byte	VOL, 71
	.byte	PAN, 108
	.byte	BEND, 36
	.byte	W01
	.byte	VOL, 66
	.byte	BEND, 27
	.byte	W01
	.byte	VOL, 65
	.byte	BEND, 24
	.byte	W01
	.byte	VOL, 59
	.byte	BEND, 14
	.byte	W02
	.byte	VOL, 57
	.byte	BEND, 10
	.byte	W01
	.byte	VOL, 52
	.byte	BEND, 4
	.byte	W01
	.byte	VOL, 48
	.byte	BEND, 1
	.byte	W01
	.byte	VOL, 44
	.byte	W01
	.byte	40
	.byte	W02
	.byte	37
	.byte	W01
	.byte	33
	.byte	W01
	.byte	31
	.byte	W01
	.byte	27
	.byte	W01
	.byte	24
	.byte	W24
	.byte	W02
	.byte	MOD, 0
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	W72
	.byte	VOICE, 38
	.byte	W24
	.byte	PAN, 64
	.byte	VOL, 69
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N04
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 0
	.byte	BEND, 65
	.byte	N06, En1, v080
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	PAN, 127
	.byte	N06, En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 64
	.byte	W06
	.byte	N06, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	N12, En1
	.byte	W06
	.byte	PAN, 0
	.byte	W06
	.byte	N06, En2
	.byte	W06
	.byte	PAN, 127
	.byte	N06, Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 64
	.byte	VOL, 75
	.byte	BEND, 64
	.byte	W24
	.byte	N06, Fs2, v112
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Bn0
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	VOL, 100
	.byte	N04, Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N04
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N48, Fs3, v100
	.byte	W12
	.byte	MOD, 8
	.byte	W06
	.byte	18
	.byte	W06
	.byte	127
	.byte	BEND, 58
	.byte	W01
	.byte	56
	.byte	W01
	.byte	54
	.byte	W01
	.byte	52
	.byte	W01
	.byte	50
	.byte	W02
	.byte	46
	.byte	W01
	.byte	41
	.byte	W01
	.byte	39
	.byte	W01
	.byte	VOL, 87
	.byte	BEND, 34
	.byte	W01
	.byte	VOL, 81
	.byte	BEND, 31
	.byte	W02
	.byte	VOL, 79
	.byte	BEND, 26
	.byte	W01
	.byte	VOL, 70
	.byte	BEND, 23
	.byte	W01
	.byte	VOL, 59
	.byte	BEND, 19
	.byte	W01
	.byte	VOL, 55
	.byte	BEND, 15
	.byte	W01
	.byte	VOL, 47
	.byte	BEND, 10
	.byte	W02
	.byte	VOL, 41
	.byte	BEND, 7
	.byte	W01
	.byte	VOL, 32
	.byte	BEND, 4
	.byte	W01
	.byte	VOL, 26
	.byte	BEND, 0
	.byte	W01
	.byte	VOL, 21
	.byte	W01
	.byte	17
	.byte	W02
	.byte	75
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	W48
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 56
	.byte	VOL, 100
	.byte	PAN, 32
	.byte	N04, En3, v084
	.byte	W06
	.byte	En4
	.byte	W12
	.byte	PAN, 96
	.byte	N04, En3
	.byte	W06
	.byte	En4
	.byte	W12
	.byte	PAN, 32
	.byte	N04, En3
	.byte	W06
	.byte	En4
	.byte	W12
	.byte	PAN, 96
	.byte	N04, En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	PAN, 32
	.byte	N04
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 96
	.byte	N04, Gn4
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_factory_3_B1
	.byte	FINE

mus_b_factory_4: @ 0x088C5357
	.byte	KEYSH, 0
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 37
	.byte	PAN, 46
	.byte	W72
	.byte	W96
mus_b_factory_4_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 73
	.byte	W96
	.byte	W96
	.byte	PAN, 40
	.byte	VOL, 25
	.byte	N02, Ds6, v112
	.byte	W02
	.byte	N22, Dn6
	.byte	W22
	.byte	N06, Cn6
	.byte	W16
	.byte	As5
	.byte	W08
	.byte	N24, An5
	.byte	W24
	.byte	N06, Gn5
	.byte	W16
	.byte	As5
	.byte	W08
	.byte	N24, Gn5
	.byte	W24
	.byte	N02, Ds5
	.byte	W02
	.byte	N44, Dn5
	.byte	W68
	.byte	W02
	.byte	W96
	.byte	W96
	.byte	VOICE, 47
	.byte	VOL, 100
	.byte	PAN, 43
	.byte	N06, En2, v096
	.byte	W24
	.byte	N03, Bn1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, En2
	.byte	W24
	.byte	N06
	.byte	W36
	.byte	Bn1
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W36
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_b_factory_4_B1
	.byte	FINE

mus_b_factory_5: @ 0x088C53CC
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 23
	.byte	PAN, 0
	.byte	W24
	.byte	N01, En2, v112
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 126
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	PAN, 0
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 127
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	PAN, 0
	.byte	N01, En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 127
	.byte	W06
	.byte	N01, En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
mus_b_factory_5_B1:
	.byte	PAN, 0
	.byte	N01, En1, v112
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N01, Gn2
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	PAN, 0
	.byte	N01, En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 92
	.byte	VOL, 50
	.byte	BEND, 67
	.byte	N18, En1, v127
	.byte	W01
	.byte	BEND, 68
	.byte	W01
	.byte	73
	.byte	W02
	.byte	76
	.byte	W01
	.byte	82
	.byte	W01
	.byte	87
	.byte	W01
	.byte	90
	.byte	W01
	.byte	96
	.byte	W02
	.byte	98
	.byte	W01
	.byte	103
	.byte	W01
	.byte	108
	.byte	W01
	.byte	117
	.byte	W01
	.byte	124
	.byte	W01
	.byte	127
	.byte	W03
	.byte	64
	.byte	W06
	.byte	VOICE, 80
	.byte	VOL, 37
	.byte	W18
	.byte	N01, Cs4, v048
	.byte	W01
	.byte	Dn4
	.byte	W01
	.byte	En4
	.byte	W01
	.byte	Fn4
	.byte	W01
	.byte	Fs4
	.byte	W02
	.byte	N28, Gn4, v112
	.byte	W28
	.byte	PAN, 127
	.byte	N01, Gs4, v048
	.byte	W02
	.byte	An4
	.byte	W01
	.byte	As4
	.byte	W01
	.byte	Bn4
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	Cs5
	.byte	W02
	.byte	N14, Dn5, v112
	.byte	W14
	.byte	PAN, 0
	.byte	N01, Cs5, v048
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	Bn4
	.byte	W02
	.byte	As4
	.byte	W01
	.byte	An4
	.byte	W01
	.byte	Gs4
	.byte	W01
	.byte	Gn4
	.byte	W01
	.byte	Fs4
	.byte	W02
	.byte	N21, Fn4, v112
	.byte	W12
	.byte	W09
	.byte	PAN, 127
	.byte	N01, En4, v048
	.byte	W01
	.byte	Ds4
	.byte	W02
	.byte	N48, Dn4, v112
	.byte	W60
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	VOICE, 93
	.byte	PAN, 127
	.byte	VOL, 25
	.byte	N03, En4
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 0
	.byte	N03, Gn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOICE, 92
	.byte	N03, En4
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	PAN, 127
	.byte	N03, Bn2
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOICE, 80
	.byte	N03, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N03, Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	PAN, 127
	.byte	N03, Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	PAN, 0
	.byte	VOL, 25
	.byte	N06, Dn5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	PAN, 127
	.byte	N06, En4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 93
	.byte	PAN, 0
	.byte	VOL, 37
	.byte	N32, Bn4
	.byte	W32
	.byte	PAN, 127
	.byte	N01, As4, v064
	.byte	W01
	.byte	An4
	.byte	W01
	.byte	Gs4
	.byte	W02
	.byte	N30, Gn4
	.byte	W30
	.byte	W01
	.byte	PAN, 0
	.byte	N01, Fs4
	.byte	W01
	.byte	Fn4
	.byte	W01
	.byte	En4
	.byte	W01
	.byte	Ds4
	.byte	W02
	.byte	N20, Dn4
	.byte	W20
	.byte	PAN, 127
	.byte	N01, Ds4
	.byte	W01
	.byte	En4
	.byte	W01
	.byte	Fn4
	.byte	W02
	.byte	N24, Fs4, v112
	.byte	W24
	.byte	W03
	.byte	PAN, 0
	.byte	N01, Gn4, v064
	.byte	W01
	.byte	Gs4
	.byte	W02
	.byte	An4
	.byte	W01
	.byte	As4
	.byte	W01
	.byte	Bn4
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	Cs5
	.byte	W02
	.byte	N32, Dn5, v112
	.byte	W32
	.byte	W01
	.byte	PAN, 127
	.byte	N01, Cs5, v064
	.byte	W01
	.byte	Cn5
	.byte	W02
	.byte	N18, Bn4, v112
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Cn5, v064
	.byte	W01
	.byte	Cs5
	.byte	W01
	.byte	Dn5
	.byte	W01
	.byte	Ds5
	.byte	W01
	.byte	En5
	.byte	W02
	.byte	N48, Fn5, v112
	.byte	W48
	.byte	VOICE, 80
	.byte	VOL, 25
	.byte	N03, Fn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	VOICE, 93
	.byte	PAN, 127
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	PAN, 0
	.byte	W24
	.byte	W24
	.byte	VOL, 37
	.byte	N03, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	PAN, 126
	.byte	N03, En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 25
	.byte	N03, En4
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 0
	.byte	N06, As3
	.byte	W06
	.byte	N03, Bn3
	.byte	W06
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, En1
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N06, Fs3
	.byte	W06
	.byte	N03, Gn3
	.byte	W06
	.byte	N06, Dn3
	.byte	W06
	.byte	N03, En2
	.byte	W06
	.byte	VOICE, 80
	.byte	PAN, 0
	.byte	N06, Ds3
	.byte	W06
	.byte	N03, En3
	.byte	W06
	.byte	N06, Fs3
	.byte	W06
	.byte	N03, Gn3
	.byte	W06
	.byte	VOICE, 92
	.byte	VOL, 37
	.byte	N36, Bn2
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 24
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 37
	.byte	PAN, 127
	.byte	N36, En3
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 24
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 37
	.byte	PAN, 0
	.byte	N24, Bn3
	.byte	W24
	.byte	PAN, 127
	.byte	N36, Ds4
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 24
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 37
	.byte	PAN, 0
	.byte	N36, Bn3
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 24
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 37
	.byte	PAN, 127
	.byte	N24, Gs3
	.byte	W24
	.byte	PAN, 0
	.byte	N48, Fn4
	.byte	W36
	.byte	MOD, 32
	.byte	VOL, 24
	.byte	W12
	.byte	VOICE, 80
	.byte	MOD, 0
	.byte	VOL, 24
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N12, Dn5
	.byte	W12
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Dn5
	.byte	W06
	.byte	N03, Dn4
	.byte	W06
	.byte	VOICE, 93
	.byte	PAN, 127
	.byte	N03
	.byte	W06
	.byte	N06, Dn5
	.byte	W06
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W30
	.byte	PAN, 0
	.byte	VOL, 37
	.byte	W24
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N01, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 80
	.byte	PAN, 127
	.byte	N01, Dn4
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOL, 37
	.byte	PAN, 0
	.byte	N01, Gn3
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	VOICE, 80
	.byte	PAN, 126
	.byte	N03, En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 0
	.byte	N03, Gn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 127
	.byte	N03, En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 91
	.byte	VOL, 37
	.byte	PAN, 0
	.byte	N03, En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 92
	.byte	N32, Bn2
	.byte	W12
	.byte	MOD, 32
	.byte	W20
	.byte	0
	.byte	PAN, 127
	.byte	N01, As2, v064
	.byte	W01
	.byte	An2
	.byte	W01
	.byte	Gs2
	.byte	W02
	.byte	N30, Gn2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W19
	.byte	0
	.byte	PAN, 0
	.byte	N01, Fs2, v064
	.byte	W01
	.byte	Fn2
	.byte	W01
	.byte	En2
	.byte	W01
	.byte	Ds2
	.byte	W02
	.byte	N20, Dn2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W08
	.byte	0
	.byte	PAN, 127
	.byte	N01, Ds2, v064
	.byte	W01
	.byte	En2
	.byte	W01
	.byte	Fn2
	.byte	W02
	.byte	N28, Fs2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W16
	.byte	0
	.byte	PAN, 0
	.byte	N01, Gn2, v064
	.byte	W02
	.byte	Gs2
	.byte	W01
	.byte	An2
	.byte	W01
	.byte	As2
	.byte	W01
	.byte	Bn2
	.byte	W01
	.byte	Cn3
	.byte	W02
	.byte	N28, Cs3, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W16
	.byte	0
	.byte	PAN, 127
	.byte	N01, Cn3, v064
	.byte	W02
	.byte	Bn2
	.byte	W01
	.byte	As2
	.byte	W01
	.byte	An2
	.byte	W01
	.byte	Gs2
	.byte	W01
	.byte	Gn2
	.byte	W02
	.byte	N21, Fs2, v112
	.byte	W12
	.byte	MOD, 0
	.byte	PAN, 0
	.byte	W09
	.byte	N01, Fn2, v064
	.byte	W01
	.byte	En2
	.byte	W02
	.byte	N48, Ds2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W36
	.byte	VOL, 37
	.byte	MOD, 0
	.byte	W24
	.byte	VOL, 24
	.byte	W24
	.byte	VOICE, 80
	.byte	N03, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N09
	.byte	W12
	.byte	N03, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N09
	.byte	W12
	.byte	VOICE, 91
	.byte	PAN, 126
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 93
	.byte	PAN, 0
	.byte	N03, Gn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N03, Bn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N03, Bn2
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	VOICE, 91
	.byte	N03, Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOL, 12
	.byte	N96, Fs4, v048
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	PAN, 127
	.byte	VOL, 12
	.byte	N96, Bn4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	PAN, 0
	.byte	VOL, 12
	.byte	N96, Ds4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	PAN, 127
	.byte	VOL, 12
	.byte	N96, An4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 37
	.byte	N01, En3, v112
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Gn3
	.byte	W03
	.byte	En3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Bn3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Fs3
	.byte	W24
	.byte	W03
	.byte	VOICE, 80
	.byte	VOL, 37
	.byte	W16
	.byte	N05
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	Fs3, v112
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	Fs3, v112
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	Fs3, v112
	.byte	W08
	.byte	VOICE, 92
	.byte	PAN, 1
	.byte	W04
	.byte	N05, An3, v064
	.byte	W12
	.byte	Gs3, v112
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Gs3, v112
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Gs3, v112
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Gs3, v112
	.byte	W08
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	W04
	.byte	N05, Bn3, v064
	.byte	W12
	.byte	An3, v112
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	An3, v112
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	An3, v112
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	An3, v112
	.byte	W08
	.byte	PAN, 1
	.byte	W04
	.byte	N05, Cn4, v064
	.byte	W12
	.byte	Bn3, v112
	.byte	W12
	.byte	Dn4, v064
	.byte	W12
	.byte	Bn3, v112
	.byte	W12
	.byte	Dn4, v064
	.byte	W12
	.byte	Bn3, v112
	.byte	W12
	.byte	Dn4, v064
	.byte	W12
	.byte	Bn3, v112
	.byte	W08
	.byte	VOL, 25
	.byte	W24
	.byte	N04, Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N04
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Fn3
	.byte	W78
mus_b_factory_5_000:
	.byte	VOL, 24
	.byte	W24
	.byte	VOICE, 80
	.byte	N03, As1, v112
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 91
	.byte	PAN, 127
	.byte	N09
	.byte	W12
	.byte	N03, As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N09
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_5_000
	.byte	N03, Bn1, v112
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N09
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	N07
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	N06
	.byte	W36
	.byte	VOICE, 91
	.byte	W24
	.byte	N04, En2
	.byte	W06
	.byte	En3
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_factory_5_B1
	.byte	FINE

mus_b_factory_6: @ 0x088C59F4
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 37
	.byte	BEND, 65
	.byte	N01, En2, v112
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	VOICE, 83
	.byte	VOL, 50
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	BEND, 66
	.byte	N01
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En3
	.byte	W06
mus_b_factory_6_B1:
	.byte	VOICE, 82
	.byte	PAN, 64
	.byte	BEND, 65
	.byte	N04, Gn2, v112
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	BEND, 66
	.byte	W12
	.byte	N04
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	VOL, 62
	.byte	BEND, 62
	.byte	N18, En1, v127
	.byte	W01
	.byte	BEND, 68
	.byte	W01
	.byte	73
	.byte	W02
	.byte	76
	.byte	W01
	.byte	82
	.byte	W01
	.byte	87
	.byte	W01
	.byte	90
	.byte	W01
	.byte	96
	.byte	W02
	.byte	98
	.byte	W01
	.byte	103
	.byte	W01
	.byte	108
	.byte	W01
	.byte	117
	.byte	W01
	.byte	124
	.byte	W01
	.byte	127
	.byte	W03
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N01, Cs4, v064
	.byte	W01
	.byte	Dn4
	.byte	W01
	.byte	En4, v076
	.byte	W01
	.byte	Fn4
	.byte	W01
	.byte	Fs4, v084
	.byte	W02
	.byte	VOICE, 81
	.byte	VOL, 50
	.byte	N28, Gn4, v112
	.byte	W28
	.byte	N01, Gs4, v048
	.byte	W02
	.byte	An4
	.byte	W01
	.byte	As4
	.byte	W01
	.byte	Bn4
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	Cs5
	.byte	W02
	.byte	N14, Dn5, v112
	.byte	W14
	.byte	N01, Cs5, v048
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	Bn4
	.byte	W02
	.byte	As4
	.byte	W01
	.byte	An4
	.byte	W01
	.byte	Gs4
	.byte	W01
	.byte	Gn4
	.byte	W01
	.byte	Fs4
	.byte	W02
	.byte	N21, Fn4, v112
	.byte	W21
	.byte	N01, En4, v048
	.byte	W01
	.byte	Ds4
	.byte	W02
	.byte	N48, Dn4, v112
	.byte	W12
	.byte	W48
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	PAN, 127
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 82
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	PAN, 0
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 127
	.byte	VOL, 50
	.byte	N03, En4
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 0
	.byte	N03, En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	N03, En4
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 0
	.byte	N03, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	VOL, 50
	.byte	N06, Dn5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	PAN, 0
	.byte	N06, En4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 83
	.byte	VOL, 62
	.byte	PAN, 64
	.byte	N32, Bn4
	.byte	W32
	.byte	N01, As4, v064
	.byte	W01
	.byte	An4
	.byte	W01
	.byte	Gs4
	.byte	W02
	.byte	N30, Gn4
	.byte	W30
	.byte	W01
	.byte	N01, Fs4
	.byte	W01
	.byte	Fn4
	.byte	W01
	.byte	En4
	.byte	W01
	.byte	Ds4
	.byte	W02
	.byte	N20, Dn4
	.byte	W20
	.byte	N01, Ds4
	.byte	W01
	.byte	En4
	.byte	W01
	.byte	Fn4
	.byte	W02
	.byte	N24, Fs4, v112
	.byte	W24
	.byte	W03
	.byte	N01, Gn4, v064
	.byte	W01
	.byte	Gs4
	.byte	W02
	.byte	An4
	.byte	W01
	.byte	As4
	.byte	W01
	.byte	Bn4
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	Cs5
	.byte	W02
	.byte	N32, Dn5, v112
	.byte	W32
	.byte	W01
	.byte	N01, Cs5, v064
	.byte	W01
	.byte	Cn5
	.byte	W02
	.byte	N18, Bn4, v112
	.byte	W18
	.byte	N01, Cn5, v064
	.byte	W01
	.byte	Cs5
	.byte	W01
	.byte	Dn5
	.byte	W01
	.byte	Ds5
	.byte	W01
	.byte	En5
	.byte	W02
	.byte	N48, Fn5, v112
	.byte	W48
	.byte	VOICE, 81
	.byte	VOL, 50
	.byte	N03, Fn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 82
	.byte	VOL, 49
	.byte	N12
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 83
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	VOICE, 84
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W60
	.byte	VOL, 62
	.byte	N03, En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 37
	.byte	N03, En4
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 0
	.byte	N06, As3
	.byte	W06
	.byte	N03, Bn3
	.byte	W06
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, En1
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	N06, Fs3
	.byte	W06
	.byte	N03, Gn3
	.byte	W06
	.byte	N06, Dn3
	.byte	W06
	.byte	N03, En2
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 0
	.byte	N06, Ds3
	.byte	W06
	.byte	N03, En3
	.byte	W06
	.byte	N06, Fs3
	.byte	W06
	.byte	N03, Gn3
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 64
	.byte	VOL, 49
	.byte	N36, Bn2
	.byte	W24
	.byte	VOL, 37
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 50
	.byte	MOD, 0
	.byte	N36, En3
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 37
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 50
	.byte	N24, Bn3
	.byte	W24
	.byte	N36, Ds4
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 37
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 50
	.byte	N36, Bn3
	.byte	W24
	.byte	MOD, 32
	.byte	VOL, 37
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 49
	.byte	N24, Gs3
	.byte	W24
	.byte	N48, Fn4
	.byte	W36
	.byte	MOD, 32
	.byte	VOL, 37
	.byte	W12
	.byte	VOICE, 81
	.byte	MOD, 0
	.byte	VOL, 49
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 82
	.byte	N12, Dn5
	.byte	W12
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 83
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Dn5
	.byte	W06
	.byte	N03, Dn4
	.byte	W06
	.byte	VOICE, 84
	.byte	N03
	.byte	W06
	.byte	N06, Dn5
	.byte	W06
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W54
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	VOL, 50
	.byte	N01, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 0
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 127
	.byte	N01, Dn4
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	PAN, 0
	.byte	N01, Gn3
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 64
	.byte	VOL, 50
	.byte	N03, En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 0
	.byte	N03, Gn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 127
	.byte	N03, En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 0
	.byte	N03, En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 64
	.byte	VOL, 50
	.byte	N32, Bn2
	.byte	W12
	.byte	MOD, 32
	.byte	W20
	.byte	0
	.byte	N01, As2, v064
	.byte	W01
	.byte	An2
	.byte	W01
	.byte	Gs2
	.byte	W02
	.byte	N30, Gn2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W19
	.byte	0
	.byte	N01, Fs2, v064
	.byte	W01
	.byte	Fn2
	.byte	W01
	.byte	En2
	.byte	W01
	.byte	Ds2
	.byte	W02
	.byte	N20, Dn2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W08
	.byte	0
	.byte	N01, Ds2, v064
	.byte	W01
	.byte	En2
	.byte	W01
	.byte	Fn2
	.byte	W02
	.byte	N28, Fs2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W16
	.byte	0
	.byte	N01, Gn2, v064
	.byte	W02
	.byte	Gs2
	.byte	W01
	.byte	An2
	.byte	W01
	.byte	As2
	.byte	W01
	.byte	Bn2
	.byte	W01
	.byte	Cn3
	.byte	W02
	.byte	N28, Cs3, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W16
	.byte	0
	.byte	N01, Cn3, v064
	.byte	W02
	.byte	Bn2
	.byte	W01
	.byte	As2
	.byte	W01
	.byte	An2
	.byte	W01
	.byte	Gs2
	.byte	W01
	.byte	Gn2, v068
	.byte	W02
	.byte	N21, Fs2, v112
	.byte	W12
	.byte	MOD, 0
	.byte	W09
	.byte	N01, Fn2, v064
	.byte	W01
	.byte	En2
	.byte	W02
	.byte	N48, Ds2, v112
	.byte	W12
	.byte	MOD, 32
	.byte	W36
	.byte	VOL, 49
	.byte	MOD, 0
	.byte	W48
	.byte	VOICE, 81
	.byte	VOL, 37
	.byte	N03, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 82
	.byte	N09
	.byte	W12
	.byte	N03, As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 83
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N09
	.byte	W12
	.byte	VOICE, 82
	.byte	N03, Dn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	VOICE, 84
	.byte	PAN, 0
	.byte	N03, Gn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	N03, Bn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 0
	.byte	N03, Bn2
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	N03, Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	PAN, 64
	.byte	VOL, 12
	.byte	N96, Fs4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 12
	.byte	N96, Bn4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 12
	.byte	N96, Ds4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 12
	.byte	N96, An4
	.byte	W01
	.byte	VOL, 14
	.byte	W01
	.byte	17
	.byte	W01
	.byte	24
	.byte	W01
	.byte	25
	.byte	W02
	.byte	29
	.byte	W01
	.byte	35
	.byte	W01
	.byte	37
	.byte	W01
	.byte	44
	.byte	W01
	.byte	49
	.byte	W02
	.byte	50
	.byte	W12
	.byte	44
	.byte	W12
	.byte	37
	.byte	W12
	.byte	MOD, 32
	.byte	W12
	.byte	VOL, 31
	.byte	W12
	.byte	MOD, 64
	.byte	W03
	.byte	VOL, 29
	.byte	W03
	.byte	25
	.byte	W02
	.byte	19
	.byte	W01
	.byte	MOD, 127
	.byte	W03
	.byte	VOL, 15
	.byte	W02
	.byte	11
	.byte	W04
	.byte	6
	.byte	W03
	.byte	1
	.byte	W03
	.byte	50
	.byte	MOD, 0
	.byte	N01, En3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Gn3
	.byte	W03
	.byte	En3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Bn3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	Fs2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	Cs2
	.byte	W03
	.byte	Bn1
	.byte	W03
	.byte	An1
	.byte	W03
	.byte	Fs1
	.byte	W03
	.byte	N06, En1, v080
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 127
	.byte	VOL, 37
	.byte	N05, Dn3, v112
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	PAN, 64
	.byte	N05, An2
	.byte	W12
	.byte	PAN, 2
	.byte	W04
	.byte	N05, An3
	.byte	W08
	.byte	Bn2
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	Cs3
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	VOICE, 83
	.byte	N05, En3
	.byte	W16
	.byte	Bn3
	.byte	W08
	.byte	PAN, 64
	.byte	N05, Bn2
	.byte	W12
	.byte	PAN, 127
	.byte	W04
	.byte	N05, Bn3
	.byte	W08
	.byte	Cs3
	.byte	W16
	.byte	Bn3
	.byte	W08
	.byte	Ds3
	.byte	W16
	.byte	Bn3
	.byte	W08
	.byte	VOICE, 82
	.byte	N05, Fn3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	PAN, 64
	.byte	N05, Cn3
	.byte	W12
	.byte	PAN, 1
	.byte	W04
	.byte	N05, Cn4
	.byte	W08
	.byte	Dn3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	En3
	.byte	W16
	.byte	Cn4
	.byte	W08
	.byte	Gn3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	PAN, 64
	.byte	N05, Dn3
	.byte	W12
	.byte	PAN, 127
	.byte	W04
	.byte	N05, Dn4
	.byte	W08
	.byte	En3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	Fs3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	PAN, 2
	.byte	VOL, 50
	.byte	N04, Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	PAN, 127
	.byte	N04, Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	PAN, 2
	.byte	N04, Bn1
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	PAN, 127
	.byte	N04, Bn1
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	PAN, 3
	.byte	N04
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Bn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	W96
	.byte	VOICE, 81
	.byte	VOL, 37
	.byte	PAN, 64
	.byte	N03, As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 2
	.byte	N09
	.byte	W12
	.byte	N03, As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 127
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N09
	.byte	W12
	.byte	VOICE, 82
	.byte	PAN, 2
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	VOICE, 81
	.byte	VOL, 37
	.byte	PAN, 64
	.byte	N03, As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	N09
	.byte	W12
	.byte	N03, As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	VOICE, 83
	.byte	PAN, 2
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N09
	.byte	W12
	.byte	VOICE, 82
	.byte	PAN, 127
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	VOL, 50
	.byte	PAN, 64
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	VOL, 62
	.byte	BEND, 65
	.byte	N01, Dn2
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	BEND, 67
	.byte	N01, Dn2
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Bn1
	.byte	W30
	.byte	VOICE, 82
	.byte	VOL, 50
	.byte	BEND, 64
	.byte	N04, En2
	.byte	W06
	.byte	En3
	.byte	W10
	.byte	PAN, 2
	.byte	W02
	.byte	N04, En2
	.byte	W06
	.byte	En3
	.byte	W10
	.byte	PAN, 127
	.byte	W02
	.byte	N04, En2
	.byte	W06
	.byte	En3
	.byte	W12
	.byte	PAN, 2
	.byte	N04, En2
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	PAN, 127
	.byte	N04
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W01
	.byte	PAN, 2
	.byte	W05
	.byte	N04, En2
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_factory_6_B1
	.byte	FINE

mus_b_factory_7: @ 0x088C6056
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 100
	.byte	N03, Fs2, v068
	.byte	W12
	.byte	Fs2, v040
	.byte	W06
	.byte	Fs2, v068
	.byte	W06
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W12
	.byte	Fs2, v040
	.byte	W06
	.byte	Fs2, v068
	.byte	W06
	.byte	N03
	.byte	W18
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W12
	.byte	Fs2, v040
	.byte	W06
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Fs2, v040
	.byte	W06
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v040
	.byte	W06
	.byte	Fs2, v068
	.byte	W03
	.byte	Fs2, v028
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v024
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W06
	.byte	Fs2, v040
	.byte	W06
	.byte	N06, Cn1, v112
	.byte	W06
	.byte	N03, Fs2, v068
	.byte	W06
mus_b_factory_7_B1:
	.byte	N06, Cn1, v112
	.byte	N06, Ds1, v056
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N06, Ds1, v056
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v056
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v056
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v056
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N01, Gs1, v056
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	N01, Gs1, v060
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	N01, Gs1, v064
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	N01, Gs1, v064
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	N06, Cn1, v112
	.byte	N06, Ds1, v056
	.byte	N01, Gs1, v068
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	N01, Gs1, v072
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	N01, Gs1, v076
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	N01, Gs1, v088
	.byte	N03, Fs2, v020
	.byte	W03
mus_b_factory_7_000:
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v060
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v060
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v060
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	N06, Gs4, v028
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N06, Gs4, v016
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N12, An4, v024
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	N06, Gs4, v028
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N06, Gs4, v016
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N12, An4, v024
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	N06, Gs4, v028
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N06, Gs4, v016
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N12, An4, v024
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	N06, Gs4, v028
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N06, Gs4, v016
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	N12, An4, v024
	.byte	W03
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N06, Ds1, v072
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N06, Ds1, v072
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N06, Ds1, v072
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N06, Ds1, v072
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, Ds1, v072
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
mus_b_factory_7_001:
	.byte	N12, Cn1, v112
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_7_001
	.byte	W72
	.byte	N03, En1, v100
	.byte	W03
	.byte	En1, v044
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	En1, v040
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N04, En1
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W01
	.byte	N04, En1, v080
	.byte	W02
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N04, En1
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W02
	.byte	N04, En1, v080
	.byte	W01
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W01
	.byte	N04, En1, v112
	.byte	W02
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N04, En1
	.byte	N03, Fs2, v068
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W01
	.byte	N04, En1, v080
	.byte	W02
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N12, Cn1, v112
	.byte	N03, En1, v100
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	En1, v044
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	En1, v044
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	En1, v044
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	En1, v044
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	En1, v044
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	En1, v040
	.byte	N03, Fs2
	.byte	W03
	.byte	En1
	.byte	N03, Fs2, v020
	.byte	W03
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W15
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W15
	.byte	N06, Cn1, v112
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W15
	.byte	N12, Cn1, v112
	.byte	N06, En1
	.byte	N03, Fs2, v056
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, En1, v112
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, En1, v112
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	N06, En1, v112
	.byte	N03, Fs2, v040
	.byte	W03
	.byte	Fs2, v020
	.byte	W03
	.byte	PATT
	.4byte	mus_b_factory_7_000
	.byte	GOTO
	.4byte	mus_b_factory_7_B1
	.byte	FINE

mus_b_factory_8: @ 0x088C6586
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 0
	.byte	VOL, 47
	.byte	W24
	.byte	PAN, 127
	.byte	W24
	.byte	0
	.byte	W24
	.byte	127
	.byte	W24
	.byte	0
	.byte	W24
	.byte	127
	.byte	W24
	.byte	0
	.byte	W24
mus_b_factory_8_B1:
	.byte	PAN, 127
	.byte	W24
	.byte	0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
mus_b_factory_8_000:
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PEND
mus_b_factory_8_001:
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W03
	.byte	N01
	.byte	W15
	.byte	PEND
mus_b_factory_8_002:
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W03
	.byte	En3, v032
	.byte	W03
	.byte	N01
	.byte	W18
	.byte	PEND
mus_b_factory_8_003:
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W03
	.byte	En3, v032
	.byte	W03
	.byte	En3, v048
	.byte	W03
	.byte	En3, v032
	.byte	W15
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_8_000
	.byte	PATT
	.4byte	mus_b_factory_8_001
	.byte	PATT
	.4byte	mus_b_factory_8_002
	.byte	PATT
	.4byte	mus_b_factory_8_003
	.byte	PATT
	.4byte	mus_b_factory_8_000
	.byte	PATT
	.4byte	mus_b_factory_8_001
	.byte	PATT
	.4byte	mus_b_factory_8_002
	.byte	PATT
	.4byte	mus_b_factory_8_003
	.byte	PATT
	.4byte	mus_b_factory_8_000
	.byte	PATT
	.4byte	mus_b_factory_8_001
	.byte	PATT
	.4byte	mus_b_factory_8_002
	.byte	PATT
	.4byte	mus_b_factory_8_003
	.byte	PATT
	.4byte	mus_b_factory_8_000
	.byte	PATT
	.4byte	mus_b_factory_8_001
	.byte	PATT
	.4byte	mus_b_factory_8_002
	.byte	PATT
	.4byte	mus_b_factory_8_003
	.byte	PATT
	.4byte	mus_b_factory_8_000
	.byte	PATT
	.4byte	mus_b_factory_8_001
	.byte	PAN, 0
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, En3, v064
	.byte	W06
	.byte	En3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	N01
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	Fn3, v048
	.byte	W03
	.byte	Fn3, v032
	.byte	W15
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
mus_b_factory_8_004:
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PEND
	.byte	Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
mus_b_factory_8_005:
	.byte	N01, Cn5, v064
	.byte	W06
	.byte	Cn5, v032
	.byte	W18
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v032
	.byte	W18
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v032
	.byte	W18
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v032
	.byte	W18
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_8_005
	.byte	W96
	.byte	W96
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	Fn3, v096
	.byte	W03
	.byte	Fn3, v036
	.byte	W03
	.byte	Fn3, v080
	.byte	W03
	.byte	Fn3, v056
	.byte	W15
	.byte	PATT
	.4byte	mus_b_factory_8_004
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W03
	.byte	N01
	.byte	W15
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	N01
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	N01
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	N01
	.byte	W18
	.byte	PAN, 0
	.byte	N01, Fn3, v064
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	N01
	.byte	W18
	.byte	PAN, 127
	.byte	N01, Fn3, v064
	.byte	W06
	.byte	Fn3, v032
	.byte	W18
	.byte	PATT
	.4byte	mus_b_factory_8_004
	.byte	GOTO
	.4byte	mus_b_factory_8_B1
	.byte	FINE

mus_b_factory_9: @ 0x088C680D
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 50
	.byte	W24
	.byte	PAN, 0
	.byte	W24
	.byte	127
	.byte	W24
	.byte	0
	.byte	W24
	.byte	127
	.byte	W24
	.byte	0
	.byte	W24
	.byte	127
	.byte	W24
mus_b_factory_9_B1:
	.byte	PAN, 0
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12
	.byte	W12
mus_b_factory_9_000:
	.byte	PAN, 127
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PAN, 127
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
mus_b_factory_9_001:
	.byte	PAN, 127
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12, Cn4
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	PEND
mus_b_factory_9_002:
	.byte	PAN, 127
	.byte	VOL, 50
	.byte	W12
	.byte	N12, Cn5, v064
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12, Gn5
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PAN, 127
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 66
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PATT
	.4byte	mus_b_factory_9_001
	.byte	PATT
	.4byte	mus_b_factory_9_002
	.byte	PATT
	.4byte	mus_b_factory_9_000
mus_b_factory_9_003:
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_factory_9_003
	.byte	PATT
	.4byte	mus_b_factory_9_003
	.byte	W96
	.byte	W96
	.byte	W12
	.byte	N12, Gn5, v064
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	Gn5, v096
	.byte	W12
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	PATT
	.4byte	mus_b_factory_9_000
	.byte	GOTO
	.4byte	mus_b_factory_9_B1
	.byte	FINE

	.align 2, 0
	.globl mus_b_factory
mus_b_factory: @ 0x088C6968
	.byte 0x09, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_b_factory  @ tone
	.4byte mus_b_factory_1, mus_b_factory_2, mus_b_factory_3, mus_b_factory_4, mus_b_factory_5, mus_b_factory_6, mus_b_factory_7, mus_b_factory_8, mus_b_factory_9  @ parts
