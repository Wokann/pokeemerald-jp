.include "sound/MPlayDef.s"

	.section .rodata

mus_verdanturf_1: @ 0x08884CDC
	.byte	KEYSH, 0
	.byte	TEMPO, 42
	.byte	VOICE, 0
	.byte	VOL, 88
	.byte	PAN, 80
	.byte	N06, An3, v080
	.byte	W06
	.byte	Dn4, v092
	.byte	W06
	.byte	En4, v104
	.byte	W06
mus_verdanturf_1_B1:
	.byte	N36, Fs4, v116
	.byte	W36
	.byte	N12, Gn4, v088
	.byte	W12
	.byte	N36, En4, v104
	.byte	W36
	.byte	N12, Fs4, v092
	.byte	W12
	.byte	N36, Cs4, v096
	.byte	W36
	.byte	N12, Dn4, v088
	.byte	W12
	.byte	Bn3, v092
	.byte	W12
	.byte	N09, Cs4, v096
	.byte	W09
	.byte	N03, Ds4, v080
	.byte	W03
	.byte	N06, Dn4, v108
	.byte	W06
	.byte	Cs4, v096
	.byte	W06
	.byte	Dn4, v100
	.byte	W06
	.byte	En4, v108
	.byte	W06
	.byte	N18, Bn4, v076
	.byte	W18
	.byte	N42, Dn4, v092
	.byte	W66
	.byte	N12, Fs4, v108
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N02, Dn4, v088
	.byte	W02
	.byte	En4
	.byte	W02
	.byte	N08, Dn4, v104
	.byte	W08
	.byte	N12, Cs4, v092
	.byte	W12
	.byte	Bn3, v088
	.byte	W12
	.byte	N06, Cs4, v092
	.byte	W12
	.byte	Dn4, v104
	.byte	W12
	.byte	En4, v108
	.byte	W12
	.byte	Gn4, v112
	.byte	W06
	.byte	Cs4, v088
	.byte	W06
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
	.byte	W68
	.byte	W01
	.byte	N03, Ds4, v092
	.byte	W03
	.byte	N06, Dn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	GOTO
	.4byte	mus_verdanturf_1_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_2: @ 0x08884D70
	.byte	KEYSH, 0
	.byte	VOICE, 48
	.byte	VOL, 90
	.byte	PAN, 96
	.byte	W18
mus_verdanturf_2_B1:
	.byte	PAN, 96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W48
	.byte	VOL, 27
	.byte	N36, En3, v060
	.byte	W02
	.byte	VOL, 36
	.byte	W04
	.byte	41
	.byte	W02
	.byte	52
	.byte	W03
	.byte	58
	.byte	W03
	.byte	64
	.byte	W04
	.byte	68
	.byte	W02
	.byte	74
	.byte	W03
	.byte	79
	.byte	W03
	.byte	89
	.byte	W01
	.byte	90
	.byte	W03
	.byte	59
	.byte	W06
	.byte	N06, An2
	.byte	W03
	.byte	VOL, 68
	.byte	W03
	.byte	N06, Cs3
	.byte	W06
	.byte	VOL, 45
	.byte	N36, Dn3, v064
	.byte	W02
	.byte	VOL, 48
	.byte	W04
	.byte	51
	.byte	W02
	.byte	52
	.byte	W03
	.byte	56
	.byte	W03
	.byte	62
	.byte	W04
	.byte	64
	.byte	W02
	.byte	67
	.byte	W04
	.byte	68
	.byte	W12
	.byte	N12, An2
	.byte	W12
	.byte	VOL, 45
	.byte	N36, En3
	.byte	W02
	.byte	VOL, 48
	.byte	W04
	.byte	51
	.byte	W02
	.byte	52
	.byte	W03
	.byte	56
	.byte	W03
	.byte	62
	.byte	W04
	.byte	64
	.byte	W02
	.byte	67
	.byte	W04
	.byte	68
	.byte	W12
	.byte	N12, Gn3
	.byte	W12
	.byte	VOL, 52
	.byte	N24, Fs3
	.byte	W02
	.byte	VOL, 55
	.byte	W04
	.byte	60
	.byte	W02
	.byte	66
	.byte	W03
	.byte	68
	.byte	W13
	.byte	N06, An3
	.byte	W06
	.byte	N03, Gn3
	.byte	W03
	.byte	En3
	.byte	W03
	.byte	N36, Dn3
	.byte	W12
	.byte	VOL, 65
	.byte	W02
	.byte	59
	.byte	W04
	.byte	56
	.byte	W02
	.byte	53
	.byte	W03
	.byte	50
	.byte	W03
	.byte	48
	.byte	W04
	.byte	44
	.byte	W02
	.byte	39
	.byte	W04
	.byte	68
	.byte	N06, Bn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	VOL, 45
	.byte	N36, Gn3
	.byte	W02
	.byte	VOL, 48
	.byte	W04
	.byte	51
	.byte	W02
	.byte	52
	.byte	W03
	.byte	56
	.byte	W03
	.byte	62
	.byte	W04
	.byte	64
	.byte	W02
	.byte	67
	.byte	W04
	.byte	68
	.byte	W12
	.byte	N12, Dn3
	.byte	W12
	.byte	VOL, 52
	.byte	N24, Cs3
	.byte	W02
	.byte	VOL, 55
	.byte	W04
	.byte	60
	.byte	W02
	.byte	66
	.byte	W03
	.byte	68
	.byte	W13
	.byte	52
	.byte	N24, Bn3
	.byte	W02
	.byte	VOL, 55
	.byte	W04
	.byte	60
	.byte	W02
	.byte	66
	.byte	W03
	.byte	68
	.byte	W13
	.byte	N12, Cs4
	.byte	W12
	.byte	N02, Bn3
	.byte	W02
	.byte	Cs4
	.byte	W02
	.byte	N08, Bn3
	.byte	W08
	.byte	N12, An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	PAN, 80
	.byte	N06, Gn4, v084
	.byte	W06
	.byte	Fs4, v092
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	VOL, 56
	.byte	N36, Bn4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W12
	.byte	85
	.byte	W03
	.byte	82
	.byte	W03
	.byte	79
	.byte	W03
	.byte	73
	.byte	W03
	.byte	90
	.byte	N12, Fs4
	.byte	W12
	.byte	N24, En4
	.byte	W12
	.byte	VOL, 87
	.byte	W03
	.byte	85
	.byte	W03
	.byte	83
	.byte	W03
	.byte	80
	.byte	W03
	.byte	90
	.byte	N12, Fs4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	VOL, 56
	.byte	N36, An4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W12
	.byte	87
	.byte	W03
	.byte	86
	.byte	W03
	.byte	83
	.byte	W03
	.byte	82
	.byte	W03
	.byte	90
	.byte	N12, Fs4
	.byte	W12
	.byte	N24, Dn4
	.byte	W12
	.byte	VOL, 87
	.byte	W03
	.byte	85
	.byte	W03
	.byte	83
	.byte	W03
	.byte	80
	.byte	W03
	.byte	90
	.byte	N12, En4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	VOL, 56
	.byte	N48, Gn4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W15
	.byte	87
	.byte	W03
	.byte	85
	.byte	W03
	.byte	82
	.byte	W03
	.byte	79
	.byte	W03
	.byte	76
	.byte	W03
	.byte	75
	.byte	W03
	.byte	74
	.byte	W03
	.byte	90
	.byte	N12, An4
	.byte	W12
	.byte	N02, Gn4
	.byte	W02
	.byte	An4
	.byte	W02
	.byte	N08, Gn4
	.byte	W08
	.byte	N12, Fs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	VOL, 56
	.byte	N36, Gn4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W12
	.byte	87
	.byte	W03
	.byte	85
	.byte	W03
	.byte	83
	.byte	W03
	.byte	81
	.byte	W03
	.byte	90
	.byte	N12, An4
	.byte	W12
	.byte	VOL, 56
	.byte	N24, Fs4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	VOL, 56
	.byte	N36, Bn4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W12
	.byte	87
	.byte	W03
	.byte	85
	.byte	W03
	.byte	82
	.byte	W03
	.byte	80
	.byte	W03
	.byte	90
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12, Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	N06, Cs5
	.byte	W06
	.byte	VOL, 56
	.byte	N42, An4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W21
	.byte	87
	.byte	W03
	.byte	84
	.byte	W03
	.byte	82
	.byte	W03
	.byte	79
	.byte	N12, Fs4
	.byte	W12
	.byte	VOL, 90
	.byte	N12, Bn4
	.byte	W12
	.byte	N02, An4
	.byte	W02
	.byte	Bn4
	.byte	W02
	.byte	N08, An4
	.byte	W08
	.byte	N12, Gn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	N18
	.byte	W18
	.byte	N06, Gn4
	.byte	W18
	.byte	VOL, 56
	.byte	N36, Dn4
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W12
	.byte	86
	.byte	W03
	.byte	83
	.byte	W03
	.byte	82
	.byte	W03
	.byte	80
	.byte	W03
	.byte	90
	.byte	N12, Bn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N18, Fs4
	.byte	W18
	.byte	N06, Gn4
	.byte	W18
	.byte	VOL, 56
	.byte	N36
	.byte	W03
	.byte	VOL, 67
	.byte	W03
	.byte	73
	.byte	W03
	.byte	79
	.byte	W03
	.byte	90
	.byte	W09
	.byte	90
	.byte	W02
	.byte	86
	.byte	W03
	.byte	84
	.byte	W04
	.byte	78
	.byte	W02
	.byte	75
	.byte	W04
	.byte	68
	.byte	W09
	.byte	90
	.byte	W15
	.byte	GOTO
	.4byte	mus_verdanturf_2_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_3: @ 0x08884FAB
	.byte	KEYSH, 0
	.byte	VOICE, 73
	.byte	VOL, 90
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	W18
mus_verdanturf_3_B1:
	.byte	VOL, 90
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W68
	.byte	W01
	.byte	N03, Ds5, v076
	.byte	W03
	.byte	VOL, 79
	.byte	N06, Dn5, v096
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5, v092
	.byte	W06
	.byte	VOL, 44
	.byte	N03, Fn5, v060
	.byte	W02
	.byte	VOL, 48
	.byte	W01
	.byte	N32, Fs5, v096
	.byte	W03
	.byte	VOL, 49
	.byte	W02
	.byte	53
	.byte	W03
	.byte	58
	.byte	W01
	.byte	MOD, 6
	.byte	W02
	.byte	VOL, 65
	.byte	W04
	.byte	73
	.byte	W02
	.byte	84
	.byte	W03
	.byte	90
	.byte	W01
	.byte	79
	.byte	W12
	.byte	MOD, 0
	.byte	N09, Gn5
	.byte	W09
	.byte	N03, Fs5, v100
	.byte	W03
	.byte	VOL, 44
	.byte	N36, En5, v108
	.byte	W02
	.byte	VOL, 48
	.byte	W04
	.byte	49
	.byte	W02
	.byte	53
	.byte	W03
	.byte	58
	.byte	W01
	.byte	MOD, 6
	.byte	W02
	.byte	VOL, 65
	.byte	W04
	.byte	73
	.byte	W02
	.byte	84
	.byte	W03
	.byte	90
	.byte	W01
	.byte	79
	.byte	W12
	.byte	MOD, 0
	.byte	N09, Fs5, v096
	.byte	W09
	.byte	N03, Ds5, v076
	.byte	W03
	.byte	N06, Dn5, v104
	.byte	W06
	.byte	Cs5, v108
	.byte	W06
	.byte	Bn4, v100
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	N03, Cs5, v088
	.byte	W03
	.byte	Cn5, v084
	.byte	W03
	.byte	N18, Bn4, v108
	.byte	W03
	.byte	MOD, 6
	.byte	W15
	.byte	0
	.byte	N06, As4, v076
	.byte	W06
	.byte	Bn4, v068
	.byte	W06
	.byte	Cs5, v072
	.byte	W06
	.byte	Dn5, v080
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Fs5, v084
	.byte	W06
	.byte	Dn5, v092
	.byte	W06
	.byte	VOL, 77
	.byte	N15, Bn5, v064
	.byte	W02
	.byte	VOL, 82
	.byte	W04
	.byte	MOD, 7
	.byte	VOL, 85
	.byte	W02
	.byte	90
	.byte	W07
	.byte	N03, Ds5, v092
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N54, Dn5, v096
	.byte	W03
	.byte	VOL, 80
	.byte	W02
	.byte	43
	.byte	W01
	.byte	72
	.byte	W02
	.byte	44
	.byte	W01
	.byte	MOD, 7
	.byte	VOL, 60
	.byte	W03
	.byte	58
	.byte	W02
	.byte	56
	.byte	W03
	.byte	55
	.byte	W09
	.byte	53
	.byte	W03
	.byte	55
	.byte	W07
	.byte	56
	.byte	W02
	.byte	58
	.byte	W03
	.byte	60
	.byte	W03
	.byte	72
	.byte	W04
	.byte	75
	.byte	W02
	.byte	76
	.byte	W01
	.byte	80
	.byte	W03
	.byte	MOD, 0
	.byte	W12
	.byte	N12, Fs5, v100
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	N02, Dn5, v096
	.byte	W02
	.byte	En5
	.byte	W02
	.byte	N08, Dn5, v084
	.byte	W08
	.byte	N12, Cs5, v092
	.byte	W12
	.byte	Bn4, v096
	.byte	W12
	.byte	Cs5, v092
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	VOL, 45
	.byte	N24, En5, v104
	.byte	W02
	.byte	VOL, 55
	.byte	W04
	.byte	58
	.byte	W02
	.byte	65
	.byte	W03
	.byte	71
	.byte	W01
	.byte	MOD, 6
	.byte	W02
	.byte	VOL, 79
	.byte	W04
	.byte	90
	.byte	W06
	.byte	MOD, 0
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_verdanturf_3_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_4: @ 0x088850DB
	.byte	KEYSH, 0
	.byte	VOICE, 35
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	W18
mus_verdanturf_4_B1:
	.byte	VOL, 90
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W84
	.byte	N06, En1, v127
	.byte	W06
	.byte	Fs1
	.byte	W06
mus_verdanturf_4_000:
	.byte	N12, Gn1, v127
	.byte	W36
	.byte	N06, Dn1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	N12
	.byte	W18
	.byte	N06, En1
	.byte	W06
	.byte	N12, Gn1
	.byte	W12
	.byte	PEND
	.byte	Fs1
	.byte	W36
	.byte	N06, Cs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	N12, An1
	.byte	W18
	.byte	N06, Dn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	N12, Gn1
	.byte	W36
	.byte	N06, Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N18
	.byte	W18
	.byte	N06, En1
	.byte	W06
	.byte	N12, As1
	.byte	W12
	.byte	Bn1
	.byte	W36
	.byte	N06, Fs1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	N12, Cs2
	.byte	W12
	.byte	N06, Dn1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N12, Fs1
	.byte	W12
	.byte	PATT
	.4byte	mus_verdanturf_4_000
	.byte	N12, Fs1, v127
	.byte	W36
	.byte	N06, Cs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	N12, An1
	.byte	W18
	.byte	N06, Fs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Cs1, v112
	.byte	W06
	.byte	N18, En1, v127
	.byte	W18
	.byte	N06, Bn1
	.byte	W18
	.byte	N12, Dn2, v096
	.byte	W18
	.byte	N06, Gn2, v127
	.byte	W06
	.byte	N12, Dn2
	.byte	W12
	.byte	N06, Gn1
	.byte	W12
	.byte	N12, Bn1
	.byte	W12
	.byte	N18, An1
	.byte	W18
	.byte	N06, Dn2
	.byte	W18
	.byte	N36, En2, v104
	.byte	W12
	.byte	VOL, 86
	.byte	W02
	.byte	79
	.byte	W04
	.byte	74
	.byte	W02
	.byte	67
	.byte	W03
	.byte	62
	.byte	W03
	.byte	55
	.byte	W04
	.byte	51
	.byte	W02
	.byte	44
	.byte	W04
	.byte	32
	.byte	W24
	.byte	GOTO
	.4byte	mus_verdanturf_4_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_5: @ 0x0888518E
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 96
	.byte	VOL, 52
	.byte	W18
mus_verdanturf_5_B1:
	.byte	VOICE, 0
	.byte	PAN, 96
	.byte	VOL, 52
	.byte	W12
	.byte	N12, Dn2, v016
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	En2
	.byte	W60
	.byte	VOL, 70
	.byte	PAN, 42
	.byte	N12, An1
	.byte	W12
	.byte	VOICE, 45
	.byte	N12, Fs4, v088
	.byte	W12
	.byte	N06, An4
	.byte	W06
	.byte	An4, v028
	.byte	W30
	.byte	N12, En4, v088
	.byte	W12
	.byte	N06, An4
	.byte	W06
	.byte	An4, v028
	.byte	W18
	.byte	W12
	.byte	N12, Dn4, v088
	.byte	W12
	.byte	N06, An4
	.byte	W06
	.byte	An4, v028
	.byte	W06
	.byte	Dn4, v088
	.byte	W06
	.byte	Dn4, v028
	.byte	W06
	.byte	N12, Cs4, v088
	.byte	W12
	.byte	N06, Dn4
	.byte	W06
	.byte	Dn4, v028
	.byte	W06
	.byte	An4, v088
	.byte	W06
	.byte	An4, v028
	.byte	W06
	.byte	Dn4, v088
	.byte	W06
	.byte	Dn4, v028
	.byte	W06
	.byte	W12
	.byte	N12, Fs4, v088
	.byte	W12
	.byte	N06, Bn4
	.byte	W06
	.byte	Bn4, v028
	.byte	W06
	.byte	Fs4, v088
	.byte	W06
	.byte	Fs4, v028
	.byte	W18
	.byte	N12, En4, v088
	.byte	W12
	.byte	N06, Bn4
	.byte	W06
	.byte	Bn4, v028
	.byte	W06
	.byte	En4, v088
	.byte	W06
	.byte	En4, v028
	.byte	W06
	.byte	W12
	.byte	Cs5, v088
	.byte	W06
	.byte	Cs5, v028
	.byte	W18
	.byte	An4, v088
	.byte	W06
	.byte	An4, v028
	.byte	W18
	.byte	Gn4, v088
	.byte	W06
	.byte	Gn4, v028
	.byte	W30
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_verdanturf_5_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_6: @ 0x0888525D
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 47
	.byte	VOL, 82
	.byte	W18
mus_verdanturf_6_B1:
	.byte	N12, Dn2, v076
	.byte	W12
	.byte	An2, v052
	.byte	W12
	.byte	Fs3, v056
	.byte	W12
	.byte	An2, v052
	.byte	W12
	.byte	Fs2, v060
	.byte	W12
	.byte	Cs3, v052
	.byte	W12
	.byte	An3, v056
	.byte	W12
	.byte	Cs3, v052
	.byte	W12
	.byte	Bn2, v056
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	An2, v064
	.byte	W12
	.byte	Fs3, v060
	.byte	W12
	.byte	Gs2, v072
	.byte	W12
	.byte	Fs3, v060
	.byte	W12
	.byte	Gn2, v064
	.byte	W12
	.byte	Dn3, v056
	.byte	W12
	.byte	Bn3, v060
	.byte	W12
	.byte	Dn3, v056
	.byte	W12
	.byte	En2, v064
	.byte	W12
	.byte	Bn2, v056
	.byte	W12
	.byte	Gs3, v060
	.byte	W12
	.byte	Bn2, v056
	.byte	W12
	.byte	An2, v080
	.byte	W12
	.byte	Gn3, v076
	.byte	W12
	.byte	En2, v072
	.byte	W12
	.byte	Dn3, v080
	.byte	W12
	.byte	N06, An2, v092
	.byte	W12
	.byte	Gn2, v084
	.byte	W12
	.byte	En2, v104
	.byte	W12
	.byte	N12, An1
	.byte	W12
	.byte	Dn1, v096
	.byte	W12
	.byte	An1, v080
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Fs1, v096
	.byte	W12
	.byte	Cs2, v080
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Bn1, v096
	.byte	W12
	.byte	Fs2, v080
	.byte	W12
	.byte	As1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	An1, v100
	.byte	W12
	.byte	Fs2, v080
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Gn1, v096
	.byte	W12
	.byte	Dn2, v080
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	En1, v096
	.byte	W12
	.byte	Bn1, v080
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An1, v096
	.byte	W12
	.byte	Gn2, v080
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	An2, v096
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	En2, v088
	.byte	W12
	.byte	Cs2, v076
	.byte	W12
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_verdanturf_6_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_7: @ 0x08885325
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 68
	.byte	PAN, 58
	.byte	XCMD, xIECV, 12
	.byte	xIECL, 10
	.byte	W18
mus_verdanturf_7_B1:
	.byte	VOL, 0
	.byte	PAN, 48
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 0
	.byte	VOL, 68
	.byte	W36
	.byte	N12, Gn3, v088
	.byte	W12
	.byte	N06, An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cs4, v084
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 5
	.byte	PAN, 0
	.byte	VOL, 45
	.byte	W96
mus_verdanturf_7_000:
	.byte	N12, Bn4, v112
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Bn4
	.byte	W24
	.byte	Gn3
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	PEND
mus_verdanturf_7_001:
	.byte	W12
	.byte	N12, Fs3, v112
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N02, An4
	.byte	W02
	.byte	Bn4
	.byte	W02
	.byte	N08, An4
	.byte	W08
	.byte	N12, Gn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PEND
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Gn4
	.byte	W06
	.byte	PAN, 3
	.byte	W06
	.byte	N12, An4
	.byte	W12
	.byte	N02, Gn4
	.byte	W02
	.byte	An4
	.byte	W02
	.byte	N08, Gn4
	.byte	W08
	.byte	N12, Fs4
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PATT
	.4byte	mus_verdanturf_7_000
	.byte	PATT
	.4byte	mus_verdanturf_7_001
	.byte	N06, En4, v112
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	VOL, 42
	.byte	N06
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 38
	.byte	N06
	.byte	W06
	.byte	VOL, 34
	.byte	N06
	.byte	W06
	.byte	PAN, 3
	.byte	VOL, 28
	.byte	N06
	.byte	W06
	.byte	VOL, 22
	.byte	N06
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 17
	.byte	N06
	.byte	W06
	.byte	VOL, 11
	.byte	N06
	.byte	W06
	.byte	PAN, 3
	.byte	VOL, 6
	.byte	N06
	.byte	W06
	.byte	VOL, 10
	.byte	N06
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 17
	.byte	N06
	.byte	W06
	.byte	VOL, 22
	.byte	N06
	.byte	W06
	.byte	PAN, 3
	.byte	VOL, 28
	.byte	N06
	.byte	W06
	.byte	VOL, 48
	.byte	N06, An4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	VOL, 43
	.byte	N06
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 36
	.byte	N06
	.byte	W06
	.byte	VOL, 34
	.byte	N06
	.byte	W06
	.byte	PAN, 3
	.byte	VOL, 28
	.byte	N06
	.byte	W06
	.byte	VOL, 22
	.byte	N06
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 17
	.byte	N06
	.byte	W06
	.byte	VOL, 11
	.byte	N06
	.byte	W06
	.byte	PAN, 3
	.byte	VOL, 8
	.byte	N06
	.byte	W06
	.byte	VOL, 6
	.byte	N06
	.byte	W06
	.byte	PAN, 127
	.byte	VOL, 5
	.byte	N06
	.byte	W06
	.byte	VOL, 4
	.byte	W06
	.byte	PAN, 3
	.byte	VOL, 3
	.byte	W06
	.byte	GOTO
	.4byte	mus_verdanturf_7_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_8: @ 0x08885447
	.byte	KEYSH, 0
	.byte	VOICE, 4
	.byte	PAN, 64
	.byte	LFOS, 80
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 6
	.byte	VOL, 45
	.byte	W18
mus_verdanturf_8_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	BEND, 64
	.byte	W96
	.byte	VOL, 30
	.byte	BEND, 64
	.byte	N12, Dn1, v096
	.byte	W12
	.byte	An1, v080
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Fs1, v096
	.byte	W12
	.byte	Cs2, v080
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Bn1, v096
	.byte	W12
	.byte	Fs2, v080
	.byte	W12
	.byte	As1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	An1, v100
	.byte	W12
	.byte	Fs2, v080
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Gn1, v096
	.byte	W12
	.byte	Dn2, v080
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	En1, v096
	.byte	W12
	.byte	Bn1, v080
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An1, v096
	.byte	W12
	.byte	Gn2, v080
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	An2, v096
	.byte	W12
	.byte	Gn2
	.byte	W09
	.byte	N03, Gs5, v080
	.byte	W03
	.byte	VOL, 45
	.byte	BEND, 64
	.byte	N06, Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	N36, Bn5
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N12, Fs5
	.byte	W12
	.byte	N24, En5
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12, Fs5
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	N36, An5
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N12, Fs5
	.byte	W12
	.byte	N24, Dn5
	.byte	W12
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N12, En5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	N48, Gn5
	.byte	W36
	.byte	MOD, 4
	.byte	W12
	.byte	0
	.byte	N12, An5
	.byte	W12
	.byte	N02, Gn5
	.byte	W02
	.byte	An5
	.byte	W02
	.byte	N08, Gn5
	.byte	W08
	.byte	N12, Fs5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	N36, Gn5
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N12, An5
	.byte	W12
	.byte	N24, Fs5
	.byte	W12
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	N36, Bn5
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12, Cs6
	.byte	W12
	.byte	Dn6
	.byte	W12
	.byte	En6
	.byte	W12
	.byte	N06, Cs6
	.byte	W06
	.byte	N42, An5
	.byte	W06
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12, Fs5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	N02, An5
	.byte	W02
	.byte	Bn5
	.byte	W02
	.byte	N08, An5
	.byte	W08
	.byte	N12, Gn5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	N18
	.byte	W18
	.byte	N06, Gn5
	.byte	W18
	.byte	N36, Dn5
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12, Bn4
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	N18, Fs5
	.byte	W18
	.byte	N06, Gn5
	.byte	W18
	.byte	N30
	.byte	W24
	.byte	MOD, 4
	.byte	W12
	.byte	0
	.byte	W24
	.byte	GOTO
	.4byte	mus_verdanturf_8_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_9: @ 0x0888556C
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 68
	.byte	PAN, 16
	.byte	XCMD, xIECV, 12
	.byte	xIECL, 8
	.byte	W12
	.byte	N06, An3, v004
	.byte	W06
mus_verdanturf_9_B1:
	.byte	VOICE, 0
	.byte	PAN, 16
	.byte	N06, Dn4, v012
	.byte	W06
	.byte	En4, v024
	.byte	W06
	.byte	N36, Fs4, v032
	.byte	W36
	.byte	N12, Gn4, v016
	.byte	W12
	.byte	N36, En4, v028
	.byte	W36
	.byte	N12, Fs4, v016
	.byte	W12
	.byte	N36, Cs4
	.byte	W36
	.byte	N12, Dn4, v008
	.byte	W12
	.byte	Bn3, v012
	.byte	W12
	.byte	N09, Cs4, v016
	.byte	W12
	.byte	N06, Dn4, v032
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Dn4, v024
	.byte	W06
	.byte	En4, v032
	.byte	W06
	.byte	N18, Bn4, v020
	.byte	W18
	.byte	N42, Dn4, v016
	.byte	W66
	.byte	N12, Fs4, v032
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N02, Dn4, v016
	.byte	W02
	.byte	En4
	.byte	W02
	.byte	N08, Dn4, v032
	.byte	W08
	.byte	N12, Cs4
	.byte	W60
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 48
	.byte	PAN, 96
	.byte	W72
	.byte	N12, Dn3, v044
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	VOL, 45
	.byte	N36, Dn4, v032
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W24
	.byte	W03
	.byte	N12, Bn3, v028
	.byte	W12
	.byte	VOL, 45
	.byte	N24, Gn3
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W15
	.byte	N12, An3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	VOL, 45
	.byte	N36, En4
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W24
	.byte	W03
	.byte	N12, Cs4
	.byte	W12
	.byte	VOL, 45
	.byte	N24, Fs3
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W15
	.byte	N12, Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	VOL, 45
	.byte	N48, Bn3
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W36
	.byte	W03
	.byte	N12, Cs4
	.byte	W12
	.byte	N02, Bn3
	.byte	W02
	.byte	Cs4
	.byte	W02
	.byte	N08, Bn3
	.byte	W08
	.byte	N12, An3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	VOL, 45
	.byte	N36, Bn3
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W24
	.byte	W03
	.byte	N12, Fs3
	.byte	W12
	.byte	N24, Dn4
	.byte	W30
	.byte	N06, Cn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	VOL, 45
	.byte	N36, Dn4
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W32
	.byte	W01
	.byte	N06
	.byte	W06
	.byte	N12, En4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	N06, En4
	.byte	W06
	.byte	N42, Cs4
	.byte	W06
	.byte	VOL, 45
	.byte	W03
	.byte	56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W24
	.byte	W03
	.byte	N12, An3
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	N02, En4
	.byte	W02
	.byte	Fs4
	.byte	W02
	.byte	N08, En4
	.byte	W08
	.byte	N12, Bn3
	.byte	W12
	.byte	VOL, 45
	.byte	N30, An3
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W03
	.byte	W18
	.byte	N06, Bn3
	.byte	W18
	.byte	VOL, 45
	.byte	N36, Gn3
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W24
	.byte	W03
	.byte	N12, Dn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	N18, An3
	.byte	W18
	.byte	N06, En4
	.byte	W18
	.byte	VOL, 45
	.byte	N36
	.byte	W03
	.byte	VOL, 56
	.byte	W03
	.byte	60
	.byte	W03
	.byte	67
	.byte	W48
	.byte	W03
	.byte	GOTO
	.4byte	mus_verdanturf_9_B1
	.byte	W96
	.byte	FINE

mus_verdanturf_10: @ 0x088856C8
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	PAN, 64
	.byte	XCMD, xIECV, 12
	.byte	xIECL, 8
	.byte	VOL, 45
	.byte	W18
mus_verdanturf_10_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	BEND, 64
	.byte	N12, Gn1, v127
	.byte	W36
	.byte	N06, Dn1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	N12
	.byte	W18
	.byte	N06, En1
	.byte	W06
	.byte	N12, Gn1
	.byte	W12
	.byte	Fs1
	.byte	W36
	.byte	N06, Cs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	N12, An1
	.byte	W18
	.byte	N06, Dn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	N12, Gn1
	.byte	W36
	.byte	N06, Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N18
	.byte	W18
	.byte	N06, En1
	.byte	W06
	.byte	N12, As1
	.byte	W12
	.byte	Bn1
	.byte	W36
	.byte	N06, Fs1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	N12, Cs2
	.byte	W12
	.byte	N06, Dn1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	N12, Fs1
	.byte	W12
	.byte	Gn1
	.byte	W36
	.byte	N06, Dn1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	N12
	.byte	W18
	.byte	N06, En1
	.byte	W06
	.byte	N12, Gn1
	.byte	W12
	.byte	Fs1
	.byte	W36
	.byte	N06, Cs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	N12, An1
	.byte	W18
	.byte	N06, Fs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Cs1, v112
	.byte	W06
	.byte	N18, En1, v127
	.byte	W18
	.byte	N06, Bn1
	.byte	W18
	.byte	N12, Dn2, v096
	.byte	W18
	.byte	N06, Gn2, v127
	.byte	W06
	.byte	N12, Dn2
	.byte	W12
	.byte	N06, Gn1
	.byte	W12
	.byte	N12, Bn1
	.byte	W12
	.byte	N18, An1
	.byte	W18
	.byte	N06, Dn2
	.byte	W18
	.byte	N36, En2, v104
	.byte	W60
	.byte	GOTO
	.4byte	mus_verdanturf_10_B1
	.byte	W96
	.byte	FINE

	.align 2, 0
	.globl mus_verdanturf
mus_verdanturf: @ 0x08885770
	.byte 0x0A, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_verdanturf  @ tone
	.4byte 0x08884CDC, 0x08884D70, 0x08884FAB, 0x088850DB, 0x0888518E, 0x0888525D, 0x08885325, 0x08885447, 0x0888556C, 0x088856C8  @ parts
