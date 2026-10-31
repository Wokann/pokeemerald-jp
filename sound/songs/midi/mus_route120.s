.include "sound/MPlayDef.s"

	.section .rodata

mus_route120_1: @ 0x088755C4
	.byte	KEYSH, 0
mus_route120_1_B1:
	.byte	TEMPO, 67
	.byte	VOICE, 81
	.byte	VOL, 80
	.byte	N88, An1, v080
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N72, Gn1
	.byte	W80
	.byte	VOICE, 83
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	VOICE, 81
	.byte	N96
	.byte	W96
	.byte	N88, Fn1
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N88, En1
	.byte	W96
	.byte	N96
	.byte	W96
mus_route120_1_000:
	.byte	N12, An1, v080
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_1_000
mus_route120_1_001:
	.byte	N12, Gn1, v080
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_1_001
mus_route120_1_002:
	.byte	N12, Fn1, v080
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_1_002
	.byte	N12, En1, v080
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N24
	.byte	W24
	.byte	Gs1
	.byte	W24
	.byte	N16, Bn1
	.byte	W16
	.byte	En1
	.byte	W16
	.byte	Gs1
	.byte	W16
mus_route120_1_003:
	.byte	VOICE, 83
	.byte	N36, An1, v080
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N28
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
mus_route120_1_004:
	.byte	N36, Gs1, v080
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	VOICE, 81
	.byte	N12
	.byte	W16
	.byte	En2
	.byte	W16
	.byte	N16, Cs2
	.byte	W16
	.byte	PEND
mus_route120_1_005:
	.byte	VOICE, 83
	.byte	N36, Gn1, v080
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N28
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
mus_route120_1_006:
	.byte	N36, Fs1, v080
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	VOICE, 81
	.byte	N12
	.byte	W16
	.byte	Dn2
	.byte	W16
	.byte	N16, Bn1
	.byte	W16
	.byte	PEND
mus_route120_1_007:
	.byte	VOICE, 83
	.byte	N36, Fn1, v080
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N28
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
mus_route120_1_008:
	.byte	N36, En1, v080
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	VOICE, 81
	.byte	N12
	.byte	W16
	.byte	Cs2
	.byte	W16
	.byte	N16, An1
	.byte	W16
	.byte	PEND
	.byte	VOICE, 83
	.byte	N36, Fs1
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	VOICE, 81
	.byte	N12, An1
	.byte	W16
	.byte	Gs1
	.byte	W16
	.byte	N16, Fs1
	.byte	W16
	.byte	VOICE, 83
	.byte	N36, En1
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	VOICE, 81
	.byte	N12
	.byte	W16
	.byte	Fs1
	.byte	W16
	.byte	N16, Gs1
	.byte	W16
	.byte	PATT
	.4byte	mus_route120_1_003
	.byte	PATT
	.4byte	mus_route120_1_004
	.byte	PATT
	.4byte	mus_route120_1_005
	.byte	PATT
	.4byte	mus_route120_1_006
	.byte	PATT
	.4byte	mus_route120_1_007
	.byte	PATT
	.4byte	mus_route120_1_008
	.byte	VOICE, 83
	.byte	N28, En2, v080
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N32
	.byte	W32
	.byte	N04, Bn1
	.byte	W08
	.byte	N08
	.byte	W08
	.byte	N48, En2
	.byte	W48
	.byte	VOICE, 81
	.byte	N12, En1
	.byte	W16
	.byte	Fs1
	.byte	W16
	.byte	N16, Gs1
	.byte	W16
	.byte	GOTO
	.4byte	mus_route120_1_B1
	.byte	FINE

mus_route120_2: @ 0x088756EE
	.byte	KEYSH, 0
mus_route120_2_B1:
	.byte	VOICE, 60
	.byte	VOL, 80
	.byte	PAN, 55
	.byte	W24
	.byte	N24, En4, v096
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	N44, Gn3
	.byte	W18
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 73
	.byte	W03
	.byte	66
	.byte	W03
	.byte	54
	.byte	W03
	.byte	42
	.byte	W03
	.byte	30
	.byte	W06
	.byte	80
	.byte	MOD, 0
	.byte	N12, Bn3
	.byte	W16
	.byte	Cs4
	.byte	W16
	.byte	N16, Dn4
	.byte	W16
	.byte	N32, Bn3
	.byte	W18
	.byte	VOL, 73
	.byte	W03
	.byte	66
	.byte	W03
	.byte	54
	.byte	W03
	.byte	42
	.byte	W03
	.byte	30
	.byte	W06
	.byte	80
	.byte	N36, An3
	.byte	W36
	.byte	N24, Gn3
	.byte	W24
	.byte	N80, An3
	.byte	W24
	.byte	VOL, 80
	.byte	W05
	.byte	74
	.byte	W05
	.byte	69
	.byte	W02
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 63
	.byte	W05
	.byte	57
	.byte	W05
	.byte	52
	.byte	W05
	.byte	47
	.byte	W05
	.byte	41
	.byte	W05
	.byte	35
	.byte	W05
	.byte	30
	.byte	W05
	.byte	24
	.byte	W05
	.byte	18
	.byte	W02
	.byte	MOD, 0
	.byte	W03
	.byte	VOL, 13
	.byte	W05
	.byte	8
	.byte	W05
	.byte	2
	.byte	W02
	.byte	80
	.byte	N12, Fn3
	.byte	W16
	.byte	Gn3
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	Cn4
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	N44, Bn3
	.byte	W18
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 73
	.byte	W03
	.byte	66
	.byte	W03
	.byte	54
	.byte	W03
	.byte	42
	.byte	W03
	.byte	30
	.byte	W06
	.byte	80
	.byte	MOD, 0
	.byte	N12
	.byte	W16
	.byte	Cn4
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	N92, Bn3
	.byte	W24
	.byte	VOL, 80
	.byte	W05
	.byte	74
	.byte	W05
	.byte	69
	.byte	W02
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 63
	.byte	W05
	.byte	57
	.byte	W05
	.byte	52
	.byte	W05
	.byte	47
	.byte	W05
	.byte	51
	.byte	W05
	.byte	58
	.byte	W05
	.byte	65
	.byte	W05
	.byte	71
	.byte	W05
	.byte	75
	.byte	W02
	.byte	MOD, 0
	.byte	W03
	.byte	VOL, 77
	.byte	W05
	.byte	80
	.byte	W07
	.byte	VOICE, 56
	.byte	W24
	.byte	N24, En4, v108
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N24, Dn4
	.byte	W24
	.byte	Cs4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N20, Bn3
	.byte	W12
	.byte	MOD, 4
	.byte	W08
	.byte	0
	.byte	W04
	.byte	N20, Cs4
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	En4
	.byte	W08
	.byte	MOD, 4
	.byte	W12
	.byte	0
	.byte	W04
	.byte	TIE, Bn3
	.byte	W48
	.byte	MOD, 6
	.byte	W24
	.byte	VOL, 80
	.byte	W05
	.byte	74
	.byte	W05
	.byte	69
	.byte	W05
	.byte	63
	.byte	W05
	.byte	57
	.byte	W04
mus_route120_2_000:
	.byte	W01
	.byte	VOL, 52
	.byte	W05
	.byte	47
	.byte	W05
	.byte	41
	.byte	W05
	.byte	35
	.byte	W05
	.byte	30
	.byte	W05
	.byte	24
	.byte	W05
	.byte	18
	.byte	W05
	.byte	13
	.byte	W05
	.byte	8
	.byte	W05
	.byte	2
	.byte	W02
	.byte	PEND
	.byte	EOT, Bn3
	.byte	MOD, 0
	.byte	W08
	.byte	VOICE, 46
	.byte	VOL, 80
	.byte	PAN, 41
	.byte	N04, Gn3, v044
	.byte	W04
	.byte	An3
	.byte	W04
	.byte	Bn3
	.byte	W04
	.byte	Cn4
	.byte	W04
	.byte	Dn4
	.byte	W04
	.byte	Gn4
	.byte	W04
	.byte	An4
	.byte	W04
	.byte	Bn4
	.byte	W04
	.byte	Cn5
	.byte	W04
	.byte	Dn5
	.byte	W04
	.byte	Gn5
	.byte	W24
	.byte	VOICE, 56
	.byte	PAN, 54
	.byte	N24, Fn4, v108
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N24, Gn4
	.byte	W24
	.byte	Fn4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N20, En4
	.byte	W12
	.byte	MOD, 4
	.byte	W08
	.byte	0
	.byte	W04
	.byte	N20, Dn4
	.byte	W24
	.byte	Cn4
	.byte	W24
	.byte	Fn4
	.byte	W08
	.byte	MOD, 4
	.byte	W12
	.byte	0
	.byte	W04
	.byte	TIE, En4
	.byte	W48
	.byte	MOD, 5
	.byte	W24
	.byte	VOL, 80
	.byte	W05
	.byte	74
	.byte	W05
	.byte	69
	.byte	W05
	.byte	63
	.byte	W05
	.byte	57
	.byte	W04
	.byte	PATT
	.4byte	mus_route120_2_000
	.byte	EOT, En4
	.byte	MOD, 0
	.byte	W08
	.byte	VOICE, 46
	.byte	VOL, 80
	.byte	PAN, 40
	.byte	N04, Bn3, v044
	.byte	W04
	.byte	Cs4
	.byte	W04
	.byte	En4
	.byte	W04
	.byte	Fs4
	.byte	W04
	.byte	Gs4
	.byte	W04
	.byte	Bn4
	.byte	W04
	.byte	Cs5
	.byte	W04
	.byte	En5
	.byte	W04
	.byte	Gs5
	.byte	W04
	.byte	Bn5
	.byte	W04
	.byte	VOICE, 56
	.byte	PAN, 55
	.byte	N28, An3, v108
	.byte	W15
	.byte	MOD, 5
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08, Cs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	N12, An4
	.byte	W16
	.byte	Gs4
	.byte	W16
	.byte	N16, An4
	.byte	W16
	.byte	N84, En4
	.byte	W36
	.byte	MOD, 5
	.byte	W06
	.byte	VOL, 71
	.byte	W05
	.byte	68
	.byte	W05
	.byte	62
	.byte	W05
	.byte	52
	.byte	W05
	.byte	47
	.byte	W05
	.byte	29
	.byte	W05
	.byte	13
	.byte	W06
	.byte	6
	.byte	W06
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 80
	.byte	N28
	.byte	W15
	.byte	MOD, 5
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	N12, Gn4
	.byte	W16
	.byte	An4
	.byte	W16
	.byte	N16, Cs4
	.byte	W16
	.byte	N84, Dn4
	.byte	W36
	.byte	MOD, 5
	.byte	W06
	.byte	VOL, 71
	.byte	W05
	.byte	68
	.byte	W05
	.byte	62
	.byte	W05
	.byte	52
	.byte	W05
	.byte	47
	.byte	W05
	.byte	29
	.byte	W05
	.byte	13
	.byte	W06
	.byte	6
	.byte	W06
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 80
	.byte	N28, Fn4
	.byte	W15
	.byte	MOD, 5
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08, Dn4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	N12, Fn4
	.byte	W16
	.byte	Gn4
	.byte	W16
	.byte	N16, Fn4
	.byte	W16
	.byte	N28, An4
	.byte	W15
	.byte	MOD, 5
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08, Gs4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N44, En4
	.byte	W15
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 74
	.byte	W06
	.byte	68
	.byte	W06
	.byte	58
	.byte	W03
	.byte	43
	.byte	W03
	.byte	34
	.byte	W03
	.byte	13
	.byte	W06
	.byte	MOD, 0
	.byte	W03
	.byte	VOL, 80
	.byte	N28, Fs4
	.byte	W15
	.byte	MOD, 5
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08, Gs4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N12, Dn5
	.byte	W16
	.byte	Cs5
	.byte	W16
	.byte	N16, Bn4
	.byte	W16
	.byte	N08, En5
	.byte	W15
	.byte	MOD, 5
	.byte	W01
	.byte	N12, Dn5
	.byte	W14
	.byte	MOD, 0
	.byte	W02
	.byte	N08, Cs5
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N44, Bn4
	.byte	W15
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 74
	.byte	W06
	.byte	68
	.byte	W06
	.byte	58
	.byte	W03
	.byte	43
	.byte	W03
	.byte	34
	.byte	W03
	.byte	13
	.byte	W06
	.byte	MOD, 0
	.byte	W03
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	N28, An3, v096
	.byte	W15
	.byte	MOD, 3
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08, Cs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	N12, An4
	.byte	W16
	.byte	Gs4
	.byte	W16
	.byte	N16, An4
	.byte	W16
	.byte	N84, En4
	.byte	W36
	.byte	MOD, 3
	.byte	W24
	.byte	W03
	.byte	VOL, 78
	.byte	W06
	.byte	71
	.byte	W03
	.byte	66
	.byte	W03
	.byte	60
	.byte	W03
	.byte	45
	.byte	W03
	.byte	30
	.byte	W03
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 80
	.byte	N28
	.byte	W15
	.byte	MOD, 3
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	N12, Gn4
	.byte	W16
	.byte	An4
	.byte	W16
	.byte	N16, Gn4
	.byte	W16
	.byte	N88, Fs4
	.byte	W36
	.byte	MOD, 3
	.byte	W24
	.byte	W03
	.byte	VOL, 78
	.byte	W06
	.byte	71
	.byte	W03
	.byte	66
	.byte	W03
	.byte	60
	.byte	W03
	.byte	45
	.byte	W03
	.byte	30
	.byte	W03
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 80
	.byte	N28, Fn4
	.byte	W15
	.byte	MOD, 3
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	N12, An4
	.byte	W16
	.byte	Bn4
	.byte	W16
	.byte	N16, An4
	.byte	W16
	.byte	N28, Cs5
	.byte	W15
	.byte	MOD, 3
	.byte	W15
	.byte	0
	.byte	W02
	.byte	N08, Dn5
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	N44, An4
	.byte	W15
	.byte	MOD, 3
	.byte	W09
	.byte	VOL, 78
	.byte	W06
	.byte	71
	.byte	W03
	.byte	66
	.byte	W03
	.byte	60
	.byte	W03
	.byte	45
	.byte	W03
	.byte	30
	.byte	W03
	.byte	MOD, 0
	.byte	W03
	.byte	VOL, 80
	.byte	N32, Bn4
	.byte	W32
	.byte	N08, Fs4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	N12, An4
	.byte	W16
	.byte	Bn4
	.byte	W16
	.byte	An4
	.byte	W16
	.byte	N28, Bn4
	.byte	W32
	.byte	N08
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	VOL, 77
	.byte	N44, Dn5
	.byte	W06
	.byte	VOL, 74
	.byte	W03
	.byte	69
	.byte	W06
	.byte	MOD, 3
	.byte	VOL, 72
	.byte	W06
	.byte	75
	.byte	W06
	.byte	78
	.byte	W06
	.byte	80
	.byte	W12
	.byte	MOD, 0
	.byte	W03
	.byte	GOTO
	.4byte	mus_route120_2_B1
	.byte	FINE

mus_route120_3: @ 0x08875A2C
	.byte	KEYSH, 0
mus_route120_3_B1:
	.byte	VOICE, 82
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 112
	.byte	VOL, 80
	.byte	BEND, 64
	.byte	N12, Cs3, v052
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N16
	.byte	W16
	.byte	VOICE, 82
	.byte	W08
	.byte	N12
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	VOICE, 82
	.byte	N24, An2
	.byte	W24
	.byte	N12, Bn2
	.byte	W16
	.byte	An2
	.byte	W16
	.byte	Gn2
	.byte	W16
	.byte	N24, Bn2
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N28, Gn2
	.byte	W36
	.byte	An2
	.byte	W36
	.byte	N24, Bn2
	.byte	W24
	.byte	N12, An2
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N16
	.byte	W16
	.byte	VOICE, 82
	.byte	W08
	.byte	N12
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	VOICE, 82
	.byte	N12, Cn3
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	An2
	.byte	W16
	.byte	N12
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W04
	.byte	N12
	.byte	W16
	.byte	N12
	.byte	W16
	.byte	N12
	.byte	W16
	.byte	Gs2, v060
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	VOICE, 7
	.byte	PAN, 65
	.byte	BEND, 60
	.byte	W04
	.byte	N08, An2, v032
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	An3
	.byte	W04
	.byte	W04
	.byte	Cs4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Cs3
	.byte	W04
	.byte	W04
	.byte	Gn2
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Gn3
	.byte	W04
	.byte	W04
	.byte	Bn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Gn2
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Bn2
	.byte	W04
	.byte	W04
	.byte	Fn2
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Fn3
	.byte	W04
	.byte	W04
	.byte	An3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Fn2
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	An2
	.byte	W04
	.byte	W04
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	An3
	.byte	W04
	.byte	W04
	.byte	Gs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	N04, Gs2
	.byte	W04
	.byte	VOICE, 82
	.byte	PAN, 111
	.byte	N16, En2, v056
	.byte	W16
	.byte	Gs2
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	BEND, 64
	.byte	N12, Cs3, v044
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, En3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	N12, Cs3
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W04
	.byte	VOL, 74
	.byte	W04
	.byte	66
	.byte	W04
	.byte	45
	.byte	W08
	.byte	PAN, 64
	.byte	W08
	.byte	VOICE, 5
	.byte	VOL, 80
	.byte	BEND, 60
	.byte	N08, Gs4, v032
	.byte	W08
	.byte	BEND, 62
	.byte	N08, Cs5
	.byte	W08
	.byte	N04, En5
	.byte	W04
	.byte	VOICE, 82
	.byte	PAN, 112
	.byte	BEND, 64
	.byte	N12, Cs3, v044
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	N12, An2, v048
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	N08, Cs3
	.byte	W08
	.byte	Fs2
	.byte	W08
	.byte	N24, An2
	.byte	W04
	.byte	VOL, 74
	.byte	W04
	.byte	66
	.byte	W04
	.byte	45
	.byte	W08
	.byte	VOICE, 5
	.byte	PAN, 64
	.byte	W08
	.byte	VOL, 80
	.byte	BEND, 60
	.byte	N08, Fs4, v032
	.byte	W08
	.byte	BEND, 62
	.byte	N08, An4
	.byte	W08
	.byte	N04, Dn5
	.byte	W04
	.byte	VOICE, 82
	.byte	PAN, 112
	.byte	BEND, 64
	.byte	N12, An2, v044
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, Dn3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	N12, An2
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24, An2, v056
	.byte	W04
	.byte	VOL, 74
	.byte	W04
	.byte	66
	.byte	W04
	.byte	45
	.byte	W08
	.byte	VOICE, 5
	.byte	PAN, 64
	.byte	W08
	.byte	VOL, 80
	.byte	BEND, 60
	.byte	N08, En4, v032
	.byte	W08
	.byte	BEND, 62
	.byte	N08, An4
	.byte	W08
	.byte	N04, Cs5
	.byte	W04
	.byte	VOICE, 82
	.byte	PAN, 112
	.byte	BEND, 64
	.byte	N12, Fs3, v064
	.byte	W12
	.byte	VOICE, 84
	.byte	N16
	.byte	W08
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N04, En3
	.byte	W04
	.byte	VOICE, 82
	.byte	W04
	.byte	N04, Fs3
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	Gs3
	.byte	W16
	.byte	N16, Fs3
	.byte	W16
	.byte	N12, Gs3
	.byte	W12
	.byte	VOICE, 84
	.byte	N16
	.byte	W08
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	VOICE, 82
	.byte	VOL, 36
	.byte	W04
	.byte	80
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	N16, Bn3
	.byte	W16
	.byte	N12, An3, v044
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04, Cs3
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, En3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	N12, Cs3
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Cs3, v056
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	N16, Gs3
	.byte	W16
	.byte	N12, Cs3, v044
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	N12, An2
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	N08, Cs3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	N12, An3, v056
	.byte	W16
	.byte	Fs3
	.byte	W16
	.byte	N16, Dn3
	.byte	W16
	.byte	N12, An2, v044
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N08
	.byte	W08
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, Dn3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	N12, An2
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	VOICE, 82
	.byte	N08, An2, v024
	.byte	W08
	.byte	N04, An2, v044
	.byte	W08
	.byte	N08, Bn2
	.byte	W08
	.byte	N12, Cs3
	.byte	W16
	.byte	An2
	.byte	W16
	.byte	N16, En2
	.byte	W16
	.byte	N12, An2
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	VOICE, 82
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N16
	.byte	W24
	.byte	VOICE, 82
	.byte	N12, Gs2
	.byte	W12
	.byte	VOICE, 84
	.byte	N12
	.byte	W12
	.byte	N16
	.byte	W16
	.byte	VOICE, 82
	.byte	W08
	.byte	N12, Dn3, v060
	.byte	W16
	.byte	Cs3
	.byte	W16
	.byte	N16, Bn2
	.byte	W16
	.byte	GOTO
	.4byte	mus_route120_3_B1
	.byte	FINE

mus_route120_4: @ 0x08875DA4
	.byte	KEYSH, 0
mus_route120_4_B1:
	.byte	VOICE, 80
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 16
	.byte	VOL, 80
	.byte	N88, En3, v052
	.byte	W96
	.byte	N72
	.byte	W72
	.byte	N24, Cs3
	.byte	W24
	.byte	N12, Dn3
	.byte	W16
	.byte	Cs3
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	N24, Dn3
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N28, Bn2
	.byte	W36
	.byte	Cs3
	.byte	W36
	.byte	N24, Dn3
	.byte	W24
	.byte	N88, Cn3
	.byte	W96
	.byte	N48
	.byte	W48
	.byte	N12, Fn3
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	Dn3
	.byte	W16
	.byte	N44, En3
	.byte	W48
	.byte	N12, Bn2
	.byte	W16
	.byte	N12
	.byte	W16
	.byte	N12
	.byte	W16
	.byte	N96, Bn2, v060
	.byte	W96
	.byte	VOICE, 6
	.byte	PAN, 64
	.byte	N08, An2, v056
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	Gn2
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Gn2
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Fn2
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Fn2
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	Gs2
	.byte	W08
	.byte	VOICE, 80
	.byte	PAN, 16
	.byte	N16, Gs2, v064
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	Dn3
	.byte	W16
	.byte	N32, En3, v052
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, An3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N32, En3
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W04
	.byte	VOL, 74
	.byte	W04
	.byte	66
	.byte	W04
	.byte	45
	.byte	W04
	.byte	PAN, 64
	.byte	W08
	.byte	VOICE, 4
	.byte	VOL, 80
	.byte	N08, Gs4, v056
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	VOICE, 80
	.byte	PAN, 16
	.byte	N32, En3, v052
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, Gn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	N12, Dn3, v060
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	N08, Fs3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	N24, Dn3, v056
	.byte	W04
	.byte	VOL, 74
	.byte	W04
	.byte	66
	.byte	W04
	.byte	45
	.byte	W04
	.byte	VOICE, 4
	.byte	PAN, 65
	.byte	W08
	.byte	VOL, 80
	.byte	N08, Fs4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	Dn5
	.byte	W08
	.byte	VOICE, 80
	.byte	PAN, 16
	.byte	N32, Dn3, v052
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, Fn3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	N32, Cs3
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24, Cs3, v056
	.byte	W04
	.byte	VOL, 74
	.byte	W04
	.byte	66
	.byte	W04
	.byte	45
	.byte	W04
	.byte	VOICE, 4
	.byte	PAN, 64
	.byte	W08
	.byte	VOL, 80
	.byte	N08, En4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	VOICE, 80
	.byte	PAN, 16
	.byte	N28, An3, v064
	.byte	W20
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N04, Gs3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N16, An3
	.byte	W16
	.byte	N28, Bn3
	.byte	W20
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	Cs4
	.byte	W16
	.byte	N16, Dn4
	.byte	W16
	.byte	N32, Cs4, v052
	.byte	W40
	.byte	N04, En3
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, An3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N32, En3
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N12, En3, v064
	.byte	W16
	.byte	Gs3
	.byte	W16
	.byte	N16, Cs4
	.byte	W16
	.byte	N32, En3, v052
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, Gn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	N12, Dn3
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	N08, Fs3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N12, Dn4, v064
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	N16, Fs3
	.byte	W16
	.byte	N32, Dn3, v052
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	VOL, 66
	.byte	W04
	.byte	51
	.byte	W04
	.byte	36
	.byte	W04
	.byte	80
	.byte	N08, An3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N24, Cs3
	.byte	W24
	.byte	N08, Cs3, v024
	.byte	W08
	.byte	N04, Cs3, v052
	.byte	W08
	.byte	N08, Dn3
	.byte	W08
	.byte	N12, En3, v056
	.byte	W16
	.byte	Cs3
	.byte	W16
	.byte	N16, An2
	.byte	W16
	.byte	N24, Bn2, v052
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N40
	.byte	W48
	.byte	N40
	.byte	W48
	.byte	N12, Fs3, v068
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	N16, Dn3
	.byte	W16
	.byte	GOTO
	.4byte	mus_route120_4_B1
	.byte	FINE

mus_route120_5: @ 0x08876027
	.byte	KEYSH, 0
mus_route120_5_B1:
	.byte	VOICE, 0
	.byte	VOL, 80
	.byte	N96, An2, v092
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N48
	.byte	W96
	.byte	N48
	.byte	W96
	.byte	GOTO
	.4byte	mus_route120_5_B1
	.byte	FINE

mus_route120_6: @ 0x0887605B
	.byte	KEYSH, 0
mus_route120_6_B1:
	.byte	VOICE, 46
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	N04, An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
mus_route120_6_000:
	.byte	N04, An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_6_000
	.byte	PATT
	.4byte	mus_route120_6_000
mus_route120_6_001:
	.byte	N04, An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_6_001
	.byte	N04, An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cn5, v064
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Gs4, v064
	.byte	W04
	.byte	Gs4, v052
	.byte	W04
	.byte	An4, v064
	.byte	W04
	.byte	An4, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	En5, v064
	.byte	W04
	.byte	En5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Dn5, v064
	.byte	W04
	.byte	Dn5, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Cs5, v064
	.byte	W04
	.byte	Cs5, v052
	.byte	W04
	.byte	Bn4, v064
	.byte	W04
	.byte	Bn4, v052
	.byte	W04
	.byte	Gs4, v064
	.byte	W04
	.byte	Gs4, v052
	.byte	W04
	.byte	W96
	.byte	W96
	.byte	VOICE, 56
	.byte	W24
	.byte	PAN, 74
	.byte	N04, Gn4, v088
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Dn5
	.byte	W16
	.byte	Cs5
	.byte	W16
	.byte	An4
	.byte	W16
	.byte	N68, Bn4
	.byte	W28
	.byte	MOD, 6
	.byte	W05
	.byte	VOL, 80
	.byte	W05
	.byte	68
	.byte	W05
	.byte	56
	.byte	W05
	.byte	44
	.byte	W05
	.byte	32
	.byte	W05
	.byte	19
	.byte	W05
	.byte	6
	.byte	W03
	.byte	0
	.byte	W02
	.byte	MOD, 0
	.byte	W04
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	N08, Dn2, v124
	.byte	W08
	.byte	Bn1
	.byte	W08
	.byte	N04, Dn2
	.byte	W04
	.byte	Bn1
	.byte	W04
	.byte	N12, Fn2
	.byte	W96
	.byte	W96
	.byte	W24
	.byte	VOICE, 56
	.byte	PAN, 74
	.byte	N04, An4, v088
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Bn4
	.byte	W16
	.byte	An4
	.byte	W16
	.byte	Fs4
	.byte	W16
	.byte	N48, Gs4
	.byte	W18
	.byte	MOD, 6
	.byte	W06
	.byte	VOL, 73
	.byte	W05
	.byte	68
	.byte	W05
	.byte	56
	.byte	W05
	.byte	44
	.byte	W05
	.byte	32
	.byte	W04
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	MOD, 0
	.byte	N08, Bn1, v092
	.byte	W16
	.byte	Bn1, v100
	.byte	W08
	.byte	PAN, 64
	.byte	W08
	.byte	N08, Bn1, v112
	.byte	W16
	.byte	N12, En2, v124
	.byte	W96
	.byte	W48
	.byte	VOICE, 24
	.byte	N04, Gs3, v032
	.byte	W08
	.byte	Cs4, v048
	.byte	W08
	.byte	En4, v060
	.byte	W16
	.byte	VOICE, 47
	.byte	N08, Cs2, v116
	.byte	W08
	.byte	Cs2, v092
	.byte	W08
	.byte	N12, En2, v124
	.byte	W96
	.byte	W48
	.byte	VOICE, 24
	.byte	N04, Fs3, v036
	.byte	W08
	.byte	An3, v048
	.byte	W08
	.byte	Dn4, v060
	.byte	W16
	.byte	VOICE, 47
	.byte	N08, Dn2, v124
	.byte	W08
	.byte	Dn2, v112
	.byte	W08
	.byte	N12, Fn2, v124
	.byte	W96
	.byte	W48
	.byte	VOICE, 24
	.byte	N04, En3, v032
	.byte	W08
	.byte	An3, v048
	.byte	W08
	.byte	Cs4, v060
	.byte	W16
	.byte	VOICE, 47
	.byte	N08, Cs2, v116
	.byte	W08
	.byte	Cs2, v108
	.byte	W08
	.byte	N12, Fs2, v124
	.byte	W80
	.byte	N08, Cs2, v116
	.byte	W08
	.byte	Cs2, v108
	.byte	W08
	.byte	N12, En2, v124
	.byte	W48
	.byte	N16, Dn2
	.byte	W16
	.byte	N08
	.byte	W08
	.byte	Bn1
	.byte	W08
	.byte	Dn2
	.byte	W08
	.byte	Bn1
	.byte	W08
	.byte	N12, En2
	.byte	W48
	.byte	VOICE, 60
	.byte	N12, Cs4, v068
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N16, Cs4
	.byte	W16
	.byte	N12, Gs3
	.byte	W16
	.byte	N16, An3
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N24, Gs3
	.byte	W32
	.byte	VOICE, 47
	.byte	N08, Cs2, v124
	.byte	W16
	.byte	N12, En2
	.byte	W48
	.byte	VOICE, 60
	.byte	N12, Bn3, v068
	.byte	W16
	.byte	Cs4
	.byte	W16
	.byte	N16, Bn3
	.byte	W16
	.byte	N12, Dn4
	.byte	W16
	.byte	Cs4
	.byte	W16
	.byte	N16, An3
	.byte	W16
	.byte	N24, Dn3
	.byte	W24
	.byte	VOICE, 47
	.byte	W08
	.byte	N08, Dn2, v124
	.byte	W08
	.byte	N08
	.byte	W08
	.byte	N12, Fn2
	.byte	W48
	.byte	VOICE, 60
	.byte	N12, Fn3, v068
	.byte	W16
	.byte	Gn3
	.byte	W16
	.byte	N16, Fn3
	.byte	W16
	.byte	N28, An3
	.byte	W32
	.byte	N08
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	N32, En3
	.byte	W32
	.byte	VOICE, 47
	.byte	N08, Fs2, v124
	.byte	W08
	.byte	Dn2
	.byte	W08
	.byte	N12, En2
	.byte	W48
	.byte	N12
	.byte	W16
	.byte	N12
	.byte	W16
	.byte	N08, Bn1
	.byte	W08
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N12, En2
	.byte	W56
	.byte	N08, Bn1
	.byte	W08
	.byte	En2, v108
	.byte	W08
	.byte	Bn1, v096
	.byte	W08
	.byte	En2, v108
	.byte	W08
	.byte	Bn1, v124
	.byte	W08
	.byte	GOTO
	.4byte	mus_route120_6_B1
	.byte	FINE

mus_route120_7: @ 0x0887634D
	.byte	KEYSH, 0
mus_route120_7_B1:
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	N12, En2, v124
	.byte	W96
	.byte	W96
	.byte	VOICE, 56
	.byte	PAN, 74
	.byte	N12, Gn3, v084
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N84, Dn4
	.byte	W24
	.byte	VOL, 80
	.byte	MOD, 6
	.byte	W05
	.byte	VOL, 76
	.byte	W05
	.byte	71
	.byte	W06
	.byte	61
	.byte	W05
	.byte	56
	.byte	W03
	.byte	W02
	.byte	51
	.byte	W05
	.byte	44
	.byte	W05
	.byte	35
	.byte	W05
	.byte	22
	.byte	W07
	.byte	15
	.byte	W04
	.byte	6
	.byte	W08
	.byte	0
	.byte	W12
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	PAN, 65
	.byte	MOD, 0
	.byte	N12, Bn1, v120
	.byte	W24
	.byte	N08, Bn1, v112
	.byte	W08
	.byte	Dn2, v096
	.byte	W08
	.byte	N04, Bn1, v092
	.byte	W04
	.byte	Dn2, v096
	.byte	W04
	.byte	N12, Fn2, v124
	.byte	W48
	.byte	VOICE, 56
	.byte	PAN, 74
	.byte	N12, An3, v084
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	N72, Cn4
	.byte	W32
	.byte	MOD, 6
	.byte	W08
	.byte	VOL, 74
	.byte	W05
	.byte	61
	.byte	W05
	.byte	47
	.byte	W05
	.byte	34
	.byte	W05
	.byte	21
	.byte	W05
	.byte	8
	.byte	W19
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	MOD, 0
	.byte	W04
	.byte	PAN, 64
	.byte	N04, Cn2, v096
	.byte	W04
	.byte	Cn2, v092
	.byte	W04
	.byte	N08, En2, v124
	.byte	W48
	.byte	VOICE, 56
	.byte	PAN, 74
	.byte	N12, Gs4, v084
	.byte	W16
	.byte	An4
	.byte	W16
	.byte	Fs4
	.byte	W16
	.byte	N72, Gs4
	.byte	W36
	.byte	VOL, 77
	.byte	MOD, 6
	.byte	W05
	.byte	VOL, 66
	.byte	W05
	.byte	54
	.byte	W05
	.byte	42
	.byte	W05
	.byte	30
	.byte	W05
	.byte	18
	.byte	W05
	.byte	6
	.byte	W06
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N08, Bn1, v124
	.byte	W08
	.byte	N08
	.byte	W08
	.byte	N08
	.byte	W08
	.byte	N16, En2
	.byte	W64
	.byte	VOICE, 48
	.byte	PAN, 54
	.byte	N08, An2, v068
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	VOL, 80
	.byte	N96
	.byte	W05
	.byte	VOL, 71
	.byte	W05
	.byte	61
	.byte	W05
	.byte	52
	.byte	W01
	.byte	51
	.byte	W05
	.byte	52
	.byte	W05
	.byte	54
	.byte	W05
	.byte	56
	.byte	W05
	.byte	58
	.byte	W05
	.byte	60
	.byte	W05
	.byte	61
	.byte	W05
	.byte	63
	.byte	W05
	.byte	65
	.byte	W05
	.byte	67
	.byte	W05
	.byte	69
	.byte	W05
	.byte	70
	.byte	W05
	.byte	72
	.byte	W05
	.byte	74
	.byte	W05
	.byte	76
	.byte	W05
	.byte	78
	.byte	W05
	.byte	80
	.byte	N24, Gn2
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	Cs3
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	Gn2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	N96, Cn3
	.byte	W42
	.byte	VOL, 78
	.byte	W05
	.byte	75
	.byte	W05
	.byte	71
	.byte	W05
	.byte	68
	.byte	W05
	.byte	64
	.byte	W05
	.byte	61
	.byte	W05
	.byte	57
	.byte	W05
	.byte	54
	.byte	W05
	.byte	50
	.byte	W05
	.byte	47
	.byte	W09
	.byte	N96, An2
	.byte	W15
	.byte	VOL, 52
	.byte	W01
	.byte	51
	.byte	W05
	.byte	52
	.byte	W05
	.byte	54
	.byte	W05
	.byte	56
	.byte	W05
	.byte	58
	.byte	W05
	.byte	60
	.byte	W05
	.byte	61
	.byte	W05
	.byte	63
	.byte	W05
	.byte	65
	.byte	W05
	.byte	67
	.byte	W05
	.byte	69
	.byte	W05
	.byte	70
	.byte	W05
	.byte	72
	.byte	W05
	.byte	74
	.byte	W05
	.byte	76
	.byte	W05
	.byte	78
	.byte	W05
	.byte	80
	.byte	N24, En2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N12, Gs2, v088
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	Fs3
	.byte	W16
	.byte	N48, Gs3
	.byte	W48
	.byte	W72
	.byte	VOL, 80
	.byte	N24, An3, v068
	.byte	W24
	.byte	VOL, 50
	.byte	N44, Gs3
	.byte	W03
	.byte	VOL, 52
	.byte	W04
	.byte	54
	.byte	W04
	.byte	55
	.byte	W04
	.byte	58
	.byte	W04
	.byte	60
	.byte	W04
	.byte	63
	.byte	W04
	.byte	66
	.byte	W04
	.byte	69
	.byte	W04
	.byte	77
	.byte	W04
	.byte	80
	.byte	W09
	.byte	N12, An3
	.byte	W16
	.byte	Gs3
	.byte	W16
	.byte	N16, An3
	.byte	W16
	.byte	VOL, 42
	.byte	N68, Gn3
	.byte	W05
	.byte	VOL, 47
	.byte	W05
	.byte	53
	.byte	W05
	.byte	59
	.byte	W05
	.byte	65
	.byte	W05
	.byte	71
	.byte	W05
	.byte	77
	.byte	W06
	.byte	80
	.byte	W08
	.byte	75
	.byte	W04
	.byte	71
	.byte	W05
	.byte	64
	.byte	W05
	.byte	52
	.byte	W05
	.byte	37
	.byte	W09
	.byte	56
	.byte	N24, En3
	.byte	W04
	.byte	VOL, 66
	.byte	W04
	.byte	73
	.byte	W04
	.byte	80
	.byte	W12
	.byte	N12, An3
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N16, Cs4
	.byte	W16
	.byte	N44, An3
	.byte	W24
	.byte	VOL, 68
	.byte	W04
	.byte	60
	.byte	W04
	.byte	55
	.byte	W04
	.byte	44
	.byte	W04
	.byte	31
	.byte	W04
	.byte	19
	.byte	W04
	.byte	VOICE, 60
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	N28
	.byte	W32
	.byte	N08, Fn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	N12, An3
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N16, An3
	.byte	W16
	.byte	N28, Cs4
	.byte	W32
	.byte	N08, Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N44, An3
	.byte	W18
	.byte	VOL, 74
	.byte	W06
	.byte	68
	.byte	W06
	.byte	58
	.byte	W03
	.byte	43
	.byte	W03
	.byte	34
	.byte	W03
	.byte	13
	.byte	W09
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	PAN, 54
	.byte	N28, Dn3, v076
	.byte	W32
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	N16, Dn3
	.byte	W16
	.byte	N28, En3
	.byte	W32
	.byte	N04, Dn3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	N08, Bn2, v064
	.byte	W08
	.byte	Cs3, v068
	.byte	W08
	.byte	Dn3, v072
	.byte	W08
	.byte	En3, v080
	.byte	W08
	.byte	Fs3, v084
	.byte	W08
	.byte	Gs3, v092
	.byte	W08
	.byte	W96
	.byte	W24
	.byte	VOICE, 46
	.byte	PAN, 32
	.byte	N04, Gs5, v060
	.byte	W04
	.byte	Gs5, v044
	.byte	W04
	.byte	An5, v060
	.byte	W04
	.byte	An5, v044
	.byte	W04
	.byte	Gs5, v060
	.byte	W04
	.byte	Gs5, v044
	.byte	W04
	.byte	Fs5, v068
	.byte	W04
	.byte	Fs5, v044
	.byte	W04
	.byte	Cs5, v056
	.byte	W04
	.byte	Cs5, v044
	.byte	W04
	.byte	En5, v068
	.byte	W04
	.byte	En5, v044
	.byte	W04
	.byte	Gs4, v056
	.byte	W04
	.byte	Gs4, v044
	.byte	W04
	.byte	Cs5, v068
	.byte	W04
	.byte	Cs5, v044
	.byte	W04
	.byte	En4, v056
	.byte	W04
	.byte	En4, v044
	.byte	W04
	.byte	N08, En5, v068
	.byte	W08
	.byte	En5, v044
	.byte	W24
	.byte	N04, En5, v056
	.byte	W04
	.byte	En5, v044
	.byte	W04
	.byte	Fs5, v056
	.byte	W04
	.byte	Fs5, v044
	.byte	W04
	.byte	N08, Gn5, v056
	.byte	W08
	.byte	Gn5, v044
	.byte	W08
	.byte	An5, v056
	.byte	W08
	.byte	An5, v044
	.byte	W08
	.byte	Gn5, v056
	.byte	W08
	.byte	Gn5, v044
	.byte	W08
	.byte	Fs5, v056
	.byte	W08
	.byte	Fs5, v044
	.byte	W16
	.byte	N04, Fs5, v060
	.byte	W04
	.byte	Fs5, v044
	.byte	W04
	.byte	Gs5, v060
	.byte	W04
	.byte	Gs5, v044
	.byte	W04
	.byte	Fs5, v060
	.byte	W04
	.byte	Fs5, v044
	.byte	W04
	.byte	An5, v068
	.byte	W04
	.byte	An5, v044
	.byte	W04
	.byte	Fs5, v056
	.byte	W04
	.byte	Fs5, v044
	.byte	W04
	.byte	Gs5, v068
	.byte	W04
	.byte	Gs5, v044
	.byte	W04
	.byte	Fs5, v056
	.byte	W04
	.byte	Fs5, v044
	.byte	W04
	.byte	Dn5, v068
	.byte	W04
	.byte	Dn5, v044
	.byte	W04
	.byte	An4, v056
	.byte	W04
	.byte	An4, v044
	.byte	W04
	.byte	N08, Fn5, v068
	.byte	W08
	.byte	Fn5, v044
	.byte	W16
	.byte	VOICE, 48
	.byte	PAN, 96
	.byte	N04, An5, v036
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	An5
	.byte	W16
	.byte	Fn5
	.byte	W08
	.byte	Gn5
	.byte	W08
	.byte	An5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	An5
	.byte	W08
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	An5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	N08, An3, v052
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	An5
	.byte	W08
	.byte	Cs6
	.byte	W08
	.byte	VOICE, 48
	.byte	PAN, 73
	.byte	N32, En3, v072
	.byte	W32
	.byte	N08, Dn3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	N12, Fs3
	.byte	W16
	.byte	Gs3
	.byte	W16
	.byte	Fs3
	.byte	W16
	.byte	N28, Gs3
	.byte	W32
	.byte	N08
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N44, Bn3
	.byte	W48
	.byte	GOTO
	.4byte	mus_route120_7_B1
	.byte	FINE

mus_route120_8: @ 0x08876669
	.byte	KEYSH, 0
mus_route120_8_B1:
	.byte	VOICE, 0
	.byte	VOL, 80
	.byte	N04, En1, v096
	.byte	W24
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
mus_route120_8_000:
	.byte	N04, En1, v096
	.byte	W24
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v080
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
mus_route120_8_001:
	.byte	N04, En1, v096
	.byte	W24
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_8_000
	.byte	PATT
	.4byte	mus_route120_8_001
	.byte	PATT
	.4byte	mus_route120_8_000
	.byte	PATT
	.4byte	mus_route120_8_001
	.byte	PATT
	.4byte	mus_route120_8_000
	.byte	PATT
	.4byte	mus_route120_8_001
	.byte	PATT
	.4byte	mus_route120_8_000
	.byte	PATT
	.4byte	mus_route120_8_001
	.byte	PATT
	.4byte	mus_route120_8_000
	.byte	PATT
	.4byte	mus_route120_8_001
	.byte	PATT
	.4byte	mus_route120_8_000
	.byte	N04, En1, v096
	.byte	W08
	.byte	En1, v068
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W04
	.byte	En1, v048
	.byte	W04
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v096
	.byte	W08
	.byte	En1, v068
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W04
	.byte	En1, v048
	.byte	W04
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v076
	.byte	W08
	.byte	En1, v112
	.byte	W08
mus_route120_8_002:
	.byte	N04, En1, v068
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v096
	.byte	W08
	.byte	En1, v072
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v072
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_8_002
	.byte	PATT
	.4byte	mus_route120_8_002
	.byte	PATT
	.4byte	mus_route120_8_002
	.byte	PATT
	.4byte	mus_route120_8_002
	.byte	PATT
	.4byte	mus_route120_8_002
	.byte	PATT
	.4byte	mus_route120_8_002
	.byte	N04, En1, v112
	.byte	W48
	.byte	En1, v100
	.byte	W04
	.byte	En1, v064
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v072
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v076
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v080
	.byte	W04
	.byte	En1, v084
	.byte	W04
	.byte	En1, v088
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
mus_route120_8_003:
	.byte	N04, En1, v068
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v096
	.byte	W08
	.byte	En1, v072
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v072
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
mus_route120_8_004:
	.byte	N04, En1, v068
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v096
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v116
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_8_003
	.byte	PATT
	.4byte	mus_route120_8_004
	.byte	PATT
	.4byte	mus_route120_8_003
	.byte	N04, En1, v068
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v096
	.byte	W08
	.byte	En1, v072
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v072
	.byte	W08
	.byte	N04
	.byte	W08
mus_route120_8_005:
	.byte	W48
	.byte	N04, En1, v072
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v072
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_route120_8_005
	.byte	GOTO
	.4byte	mus_route120_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_route120
mus_route120: @ 0x08876834
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_route120  @ tone
	.4byte 0x088755C4, 0x088756EE, 0x08875A2C, 0x08875DA4, 0x08876027, 0x0887605B, 0x0887634D, 0x08876669  @ parts
