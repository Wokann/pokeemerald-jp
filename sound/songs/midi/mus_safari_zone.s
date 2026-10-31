.include "sound/MPlayDef.s"

	.section .rodata

mus_safari_zone_1: @ 0x088A3F88
	.byte	KEYSH, 0
	.byte	TEMPO, 71
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 30
	.byte	W12
mus_safari_zone_1_B1:
	.byte	W12
	.byte	N03, En5, v104
	.byte	W06
	.byte	En5, v080
	.byte	W18
	.byte	En5, v104
	.byte	W06
	.byte	En5, v080
	.byte	W18
	.byte	En5, v104
	.byte	W06
	.byte	En5, v080
	.byte	W18
	.byte	En5, v104
	.byte	W06
	.byte	En5, v080
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	PATT
	.4byte	mus_safari_zone_1_B1
	.byte	GOTO
	.4byte	mus_safari_zone_1_B1
	.byte	FINE

mus_safari_zone_2: @ 0x088A3FEF
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 32
	.byte	W12
mus_safari_zone_2_B1:
	.byte	N12, Gn5, v112
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	PATT
	.4byte	mus_safari_zone_2_B1
	.byte	GOTO
	.4byte	mus_safari_zone_2_B1
	.byte	FINE

mus_safari_zone_3: @ 0x088A4044
	.byte	KEYSH, 0
	.byte	VOICE, 35
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 82
	.byte	W12
mus_safari_zone_3_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	PAN, 40
	.byte	W12
	.byte	N06, Fn0, v127
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N12, As0
	.byte	W24
	.byte	N12
	.byte	W24
mus_safari_zone_3_000:
	.byte	BEND, 64
	.byte	W36
	.byte	N06, Fn0, v127
	.byte	W12
	.byte	En0
	.byte	W12
	.byte	Fn0
	.byte	W12
	.byte	N24
	.byte	W06
	.byte	BEND, 76
	.byte	W06
	.byte	64
	.byte	W12
	.byte	PEND
mus_safari_zone_3_001:
	.byte	W12
	.byte	N06, Fn0, v127
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N12, As0
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	W36
	.byte	N06, Fn0
	.byte	W12
	.byte	En0
	.byte	W12
	.byte	Fn0
	.byte	W12
	.byte	N24, As0
	.byte	W06
	.byte	BEND, 74
	.byte	W06
	.byte	64
	.byte	W12
	.byte	PATT
	.4byte	mus_safari_zone_3_001
	.byte	PATT
	.4byte	mus_safari_zone_3_000
	.byte	PATT
	.4byte	mus_safari_zone_3_001
	.byte	W36
	.byte	N06, Fn0, v127
	.byte	W12
	.byte	En0
	.byte	W12
	.byte	Fn0
	.byte	W12
	.byte	N24
	.byte	W06
	.byte	BEND, 74
	.byte	W06
	.byte	64
	.byte	W12
	.byte	GOTO
	.4byte	mus_safari_zone_3_B1
	.byte	FINE

mus_safari_zone_4: @ 0x088A40C0
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 69
	.byte	BEND, 64
	.byte	N06, Fn1, v112
	.byte	W06
	.byte	N03, Ds1
	.byte	W03
	.byte	En1
	.byte	W03
mus_safari_zone_4_B1:
	.byte	PAN, 43
	.byte	BEND, 64
	.byte	N06, Fn1, v112
	.byte	W12
	.byte	N12
	.byte	W18
	.byte	Fn1, v076
	.byte	W18
	.byte	PAN, 71
	.byte	N06, As2
	.byte	W12
	.byte	BEND, 64
	.byte	W06
	.byte	N06, As2, v072
	.byte	W06
	.byte	PAN, 43
	.byte	W12
	.byte	N06, As2, v112
	.byte	W12
	.byte	PAN, 70
	.byte	N06
	.byte	W12
	.byte	PAN, 42
	.byte	BEND, 2
	.byte	N36, Cn2
	.byte	W12
	.byte	BEND, 9
	.byte	W02
	.byte	21
	.byte	W03
	.byte	32
	.byte	W03
	.byte	45
	.byte	W04
	.byte	82
	.byte	W02
	.byte	96
	.byte	W03
	.byte	105
	.byte	W03
	.byte	112
	.byte	W04
	.byte	PAN, 69
	.byte	BEND, 64
	.byte	N06, Fn2
	.byte	W30
	.byte	N03, As2, v092
	.byte	W06
	.byte	As2, v088
	.byte	W03
	.byte	PAN, 43
	.byte	W03
	.byte	N03, Fn1, v112
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	PAN, 69
	.byte	N12, Fn2, v076
	.byte	W12
	.byte	PAN, 42
	.byte	W06
	.byte	N12, Fn1, v112
	.byte	W18
	.byte	PAN, 70
	.byte	N06, As2, v076
	.byte	W15
	.byte	PAN, 41
	.byte	W03
	.byte	N06, Fn2, v108
	.byte	W12
	.byte	Fn2, v112
	.byte	W06
	.byte	PAN, 69
	.byte	N06, As2
	.byte	W12
	.byte	PAN, 41
	.byte	N06, As1
	.byte	W12
	.byte	N24, Fn1
	.byte	W36
	.byte	PAN, 69
	.byte	BEND, 2
	.byte	N48, Fn2
	.byte	W12
	.byte	BEND, 9
	.byte	W02
	.byte	21
	.byte	W03
	.byte	32
	.byte	W03
	.byte	45
	.byte	W04
	.byte	82
	.byte	W02
	.byte	96
	.byte	W03
	.byte	105
	.byte	W03
	.byte	112
	.byte	W04
	.byte	122
	.byte	W02
	.byte	127
	.byte	W03
	.byte	88
	.byte	W03
	.byte	126
	.byte	W04
	.byte	PAN, 43
	.byte	BEND, 64
	.byte	N06, Fn1
	.byte	W12
	.byte	N12, Cn1
	.byte	W18
	.byte	N06, Fn1, v104
	.byte	W12
	.byte	Fn2, v080
	.byte	W06
	.byte	PAN, 70
	.byte	N06, As2, v076
	.byte	W18
	.byte	As2, v072
	.byte	W06
	.byte	PAN, 43
	.byte	W12
	.byte	N06, As2, v112
	.byte	W12
	.byte	PAN, 70
	.byte	N06, Cn3
	.byte	W12
	.byte	PAN, 42
	.byte	N06, As2
	.byte	W24
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	PAN, 71
	.byte	N06, As1, v092
	.byte	W06
	.byte	As1, v100
	.byte	W06
	.byte	N18, Fn1, v072
	.byte	W18
	.byte	N03, As2, v092
	.byte	W06
	.byte	As2, v088
	.byte	W03
	.byte	PAN, 43
	.byte	W03
	.byte	N06, Fn1, v112
	.byte	W06
	.byte	An1
	.byte	W12
	.byte	PAN, 71
	.byte	N12
	.byte	W12
	.byte	PAN, 42
	.byte	W06
	.byte	N12
	.byte	W18
	.byte	PAN, 70
	.byte	N06, An2, v076
	.byte	W15
	.byte	PAN, 41
	.byte	W03
	.byte	N06, Fn2, v108
	.byte	W12
	.byte	Fn2, v112
	.byte	W06
	.byte	PAN, 70
	.byte	N06, As2
	.byte	W12
	.byte	PAN, 41
	.byte	N06, An1
	.byte	W12
	.byte	N24, Fn1
	.byte	W36
	.byte	PAN, 70
	.byte	BEND, 2
	.byte	N36, Fn2
	.byte	W12
	.byte	BEND, 9
	.byte	W02
	.byte	21
	.byte	W03
	.byte	32
	.byte	W03
	.byte	45
	.byte	W04
	.byte	82
	.byte	W02
	.byte	96
	.byte	W03
	.byte	105
	.byte	W03
	.byte	112
	.byte	W01
	.byte	127
	.byte	W03
	.byte	64
	.byte	N06
	.byte	W12
	.byte	PAN, 43
	.byte	N06, As1
	.byte	W12
	.byte	N12, Fn1
	.byte	W18
	.byte	N06, As1, v104
	.byte	W12
	.byte	Fn2, v080
	.byte	W06
	.byte	PAN, 70
	.byte	N06, As2, v076
	.byte	W18
	.byte	As2, v072
	.byte	W06
	.byte	PAN, 43
	.byte	W12
	.byte	N06, As2, v112
	.byte	W12
	.byte	PAN, 70
	.byte	N06, Cn3
	.byte	W12
	.byte	PAN, 42
	.byte	N06, As2
	.byte	W24
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	PAN, 69
	.byte	N06, As1, v092
	.byte	W06
	.byte	As1, v100
	.byte	W06
	.byte	N18, Fn1, v072
	.byte	W18
	.byte	N03, As2, v092
	.byte	W06
	.byte	As2, v088
	.byte	W03
	.byte	PAN, 43
	.byte	W03
	.byte	N06, Fn1, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	PAN, 69
	.byte	N12
	.byte	W12
	.byte	PAN, 42
	.byte	W06
	.byte	N12
	.byte	W18
	.byte	PAN, 69
	.byte	N06, As2, v076
	.byte	W15
	.byte	PAN, 41
	.byte	W03
	.byte	N06, Fn2, v108
	.byte	W12
	.byte	Fn2, v112
	.byte	W06
	.byte	PAN, 69
	.byte	N06, As2
	.byte	W12
	.byte	PAN, 41
	.byte	N06, As1
	.byte	W12
	.byte	N24, Fn1
	.byte	W36
	.byte	PAN, 70
	.byte	BEND, 2
	.byte	N48, En2
	.byte	W12
	.byte	BEND, 9
	.byte	W02
	.byte	21
	.byte	W03
	.byte	32
	.byte	W03
	.byte	45
	.byte	W04
	.byte	82
	.byte	W02
	.byte	96
	.byte	W03
	.byte	105
	.byte	W03
	.byte	112
	.byte	W04
	.byte	122
	.byte	W02
	.byte	127
	.byte	W03
	.byte	88
	.byte	W03
	.byte	126
	.byte	W04
	.byte	GOTO
	.4byte	mus_safari_zone_4_B1
	.byte	BEND, 64
	.byte	FINE

mus_safari_zone_5: @ 0x088A429B
	.byte	KEYSH, 0
	.byte	VOICE, 13
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 36
	.byte	VOL, 24
	.byte	W12
mus_safari_zone_5_B1:
	.byte	W12
	.byte	N03, Fn5, v112
	.byte	W12
	.byte	Fn5, v080
	.byte	W24
	.byte	Fn5, v104
	.byte	W18
	.byte	Fn5, v080
	.byte	W18
	.byte	Fn5, v120
	.byte	W12
	.byte	W12
	.byte	Fn5, v112
	.byte	W12
	.byte	Fn5, v080
	.byte	W18
	.byte	Fn5, v052
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	Fn5, v112
	.byte	W18
	.byte	Fn5, v084
	.byte	W18
	.byte	Fn5, v112
	.byte	W12
	.byte	W06
	.byte	Fn5, v060
	.byte	W03
	.byte	Fn5, v048
	.byte	W03
	.byte	Fn5, v112
	.byte	W12
	.byte	Fn5, v080
	.byte	W24
	.byte	Fn5, v104
	.byte	W18
	.byte	Fn5, v080
	.byte	W12
	.byte	Fn5, v064
	.byte	W03
	.byte	En5, v048
	.byte	W03
	.byte	Fn5, v120
	.byte	W12
	.byte	Fn5, v064
	.byte	W03
	.byte	Fn5, v048
	.byte	W03
	.byte	Fn5, v088
	.byte	W06
	.byte	Fn5, v120
	.byte	W12
	.byte	Fn5, v080
	.byte	W18
	.byte	Fn5, v052
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	Fn5, v112
	.byte	W18
	.byte	Fn5, v084
	.byte	W18
	.byte	Fn5, v112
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
	.4byte	mus_safari_zone_5_B1
	.byte	FINE

mus_safari_zone_6: @ 0x088A4315
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 3
	.byte	VOL, 44
	.byte	W12
mus_safari_zone_6_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W84
	.byte	N03, Gn2, v112
	.byte	W03
	.byte	As2
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Gn3
	.byte	W03
mus_safari_zone_6_000:
	.byte	N60, As3, v112
	.byte	W24
	.byte	MOD, 5
	.byte	W36
	.byte	0
	.byte	N03, An3
	.byte	W24
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	N03
	.byte	W12
	.byte	N06, An3
	.byte	W12
	.byte	VOICE, 84
	.byte	W12
	.byte	N03, As2
	.byte	W03
	.byte	An2
	.byte	W03
	.byte	Gn2
	.byte	W03
	.byte	Fs2
	.byte	W03
	.byte	PAN, 63
	.byte	N48, Fn2
	.byte	W24
	.byte	MOD, 6
	.byte	W24
mus_safari_zone_6_001:
	.byte	VOICE, 80
	.byte	MOD, 0
	.byte	PAN, 0
	.byte	N03, Cn4, v112
	.byte	W12
	.byte	N03
	.byte	W18
	.byte	N03
	.byte	W03
	.byte	Bn3, v072
	.byte	W03
	.byte	Cn4, v092
	.byte	W06
	.byte	Bn3, v080
	.byte	W06
	.byte	N06, Cn4, v112
	.byte	W18
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	Bn3, v064
	.byte	W03
	.byte	Cn4, v092
	.byte	W06
	.byte	Cn4, v072
	.byte	W06
	.byte	PEND
mus_safari_zone_6_002:
	.byte	N03, As3, v112
	.byte	W12
	.byte	N03
	.byte	W18
	.byte	N03
	.byte	W03
	.byte	An3, v072
	.byte	W03
	.byte	As3, v092
	.byte	W06
	.byte	An3, v080
	.byte	W06
	.byte	N06, As3, v112
	.byte	W18
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	An3, v064
	.byte	W03
	.byte	As3, v092
	.byte	W06
	.byte	As3, v072
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_safari_zone_6_000
	.byte	N03, Gn3, v112
	.byte	W12
	.byte	N06, Fn3
	.byte	W12
	.byte	VOICE, 84
	.byte	W12
	.byte	N03, As2
	.byte	W03
	.byte	An2
	.byte	W03
	.byte	Gn2
	.byte	W03
	.byte	Fs2
	.byte	W03
	.byte	PAN, 64
	.byte	N48, Fn2
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	PATT
	.4byte	mus_safari_zone_6_001
	.byte	PATT
	.4byte	mus_safari_zone_6_002
	.byte	GOTO
	.4byte	mus_safari_zone_6_B1
	.byte	FINE

mus_safari_zone_7: @ 0x088A43D8
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 44
	.byte	W12
mus_safari_zone_7_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W84
	.byte	N03, Ds3, v112
	.byte	W03
	.byte	Gn3
	.byte	W03
	.byte	As3
	.byte	W03
	.byte	Dn4
	.byte	W03
mus_safari_zone_7_000:
	.byte	N60, Ds4, v112
	.byte	W24
	.byte	MOD, 5
	.byte	W36
	.byte	0
	.byte	N03, Dn4
	.byte	W24
	.byte	Cn4
	.byte	W12
	.byte	PEND
	.byte	N03
	.byte	W12
	.byte	N06, Dn4
	.byte	W12
	.byte	VOICE, 83
	.byte	W12
	.byte	N03, Fn3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Dn3
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	PAN, 64
	.byte	N48, As2
	.byte	W24
	.byte	MOD, 6
	.byte	W24
mus_safari_zone_7_001:
	.byte	VOICE, 81
	.byte	MOD, 0
	.byte	PAN, 127
	.byte	N03, Ds4, v112
	.byte	W12
	.byte	N03
	.byte	W18
	.byte	N03
	.byte	W03
	.byte	Dn4, v072
	.byte	W03
	.byte	Ds4, v092
	.byte	W06
	.byte	Dn4, v080
	.byte	W06
	.byte	N06, Ds4, v112
	.byte	W18
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	Dn4, v064
	.byte	W03
	.byte	Ds4, v092
	.byte	W06
	.byte	Ds4, v072
	.byte	W06
	.byte	PEND
mus_safari_zone_7_002:
	.byte	N03, Dn4, v112
	.byte	W12
	.byte	N03
	.byte	W18
	.byte	N03
	.byte	W03
	.byte	Cs4, v072
	.byte	W03
	.byte	Dn4, v092
	.byte	W06
	.byte	Cs4, v080
	.byte	W06
	.byte	N06, Dn4, v112
	.byte	W18
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	Cs4, v064
	.byte	W03
	.byte	Dn4, v092
	.byte	W06
	.byte	Dn4, v072
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_safari_zone_7_000
	.byte	N03, Cn4, v112
	.byte	W12
	.byte	N06, As3
	.byte	W12
	.byte	VOICE, 83
	.byte	W12
	.byte	N03, Fn3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Dn3
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	PAN, 64
	.byte	N48, As2
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	PATT
	.4byte	mus_safari_zone_7_001
	.byte	PATT
	.4byte	mus_safari_zone_7_002
	.byte	GOTO
	.4byte	mus_safari_zone_7_B1
	.byte	FINE

mus_safari_zone_8: @ 0x088A449B
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 66
	.byte	W12
mus_safari_zone_8_B1:
	.byte	N06, Cn1, v127
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v076
	.byte	W06
	.byte	Cn1, v088
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v060
	.byte	W06
	.byte	Cn1, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, En3, v080
	.byte	W06
	.byte	Cn1, v064
	.byte	W06
	.byte	Cn1, v127
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	W06
	.byte	Cn1, v080
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v120
	.byte	N06, En3, v068
	.byte	W06
	.byte	Cn1, v072
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v124
	.byte	W06
	.byte	Cn1, v060
	.byte	N06, En3, v076
	.byte	W06
	.byte	PEND
mus_safari_zone_8_000:
	.byte	N06, Cn1, v127
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v080
	.byte	W06
	.byte	Cn1, v088
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v060
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Dn3
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, Dn3, v088
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v080
	.byte	W06
	.byte	Cn1, v127
	.byte	N03, En3, v112
	.byte	W03
	.byte	En3, v080
	.byte	W03
	.byte	N06, Cn1, v064
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v080
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v120
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v072
	.byte	N03, En3, v112
	.byte	W03
	.byte	En3, v080
	.byte	W03
	.byte	N06, Cn1, v064
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v124
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v060
	.byte	N06, Dn3, v088
	.byte	W06
	.byte	PEND
mus_safari_zone_8_001:
	.byte	N06, Cn1, v127
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v080
	.byte	W06
	.byte	Cn1, v088
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v060
	.byte	W06
	.byte	Cn1, v112
	.byte	N03, Dn3, v064
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, Cn1
	.byte	N06, Dn3, v108
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v064
	.byte	W06
	.byte	Cn1, v127
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	W06
	.byte	Cn1, v080
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v120
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v072
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v124
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v060
	.byte	N06, En3, v076
	.byte	W06
	.byte	PEND
mus_safari_zone_8_002:
	.byte	N06, Cn1, v127
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v080
	.byte	W06
	.byte	Cn1, v088
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v060
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Dn3
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, Dn3, v088
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v064
	.byte	N06, En3, v080
	.byte	W06
	.byte	Cn1, v127
	.byte	N03, En3, v112
	.byte	W03
	.byte	En3, v080
	.byte	W03
	.byte	N06, Cn1, v064
	.byte	N06, En3, v112
	.byte	W06
	.byte	Cn1, v080
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v120
	.byte	N06, En3, v088
	.byte	W06
	.byte	Cn1, v072
	.byte	N03, En3, v112
	.byte	W06
	.byte	N06, Cn1, v064
	.byte	N03, En3, v080
	.byte	W06
	.byte	N06, Cn1, v124
	.byte	N06, Dn3, v112
	.byte	W06
	.byte	Cn1, v060
	.byte	N06, En3, v080
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_safari_zone_8_B1
	.byte	PATT
	.4byte	mus_safari_zone_8_000
	.byte	PATT
	.4byte	mus_safari_zone_8_001
	.byte	PATT
	.4byte	mus_safari_zone_8_002
	.byte	PATT
	.4byte	mus_safari_zone_8_B1
	.byte	PATT
	.4byte	mus_safari_zone_8_000
	.byte	PATT
	.4byte	mus_safari_zone_8_001
	.byte	PATT
	.4byte	mus_safari_zone_8_002
	.byte	GOTO
	.4byte	mus_safari_zone_8_B1
	.byte	FINE

mus_safari_zone_9: @ 0x088A464A
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 19
	.byte	W12
mus_safari_zone_9_B1:
	.byte	N03, Cn5, v112
	.byte	W06
	.byte	Ds5, v076
	.byte	W06
	.byte	As4, v112
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	Cn5, v080
	.byte	W12
	.byte	As4, v112
	.byte	W12
	.byte	Cn5, v088
	.byte	W06
	.byte	Cn5, v068
	.byte	W06
	.byte	As4, v112
	.byte	W06
	.byte	Ds5
	.byte	W12
	.byte	Cn5, v076
	.byte	W06
	.byte	PEND
mus_safari_zone_9_000:
	.byte	N03, Cn5, v112
	.byte	W06
	.byte	Bn4, v080
	.byte	W06
	.byte	Dn5, v112
	.byte	W12
	.byte	An4
	.byte	W06
	.byte	An4, v088
	.byte	W06
	.byte	Bn4, v112
	.byte	W06
	.byte	Bn4, v080
	.byte	W06
	.byte	Gn5, v112
	.byte	W03
	.byte	Bn4, v080
	.byte	W03
	.byte	Bn4, v112
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Bn4, v088
	.byte	W06
	.byte	Bn4, v112
	.byte	W03
	.byte	Bn4, v080
	.byte	W03
	.byte	An4, v112
	.byte	W06
	.byte	Bn4, v088
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_safari_zone_9_B1
	.byte	PATT
	.4byte	mus_safari_zone_9_000
	.byte	PATT
	.4byte	mus_safari_zone_9_B1
	.byte	PATT
	.4byte	mus_safari_zone_9_000
	.byte	PATT
	.4byte	mus_safari_zone_9_B1
	.byte	PATT
	.4byte	mus_safari_zone_9_000
	.byte	PATT
	.4byte	mus_safari_zone_9_B1
	.byte	PATT
	.4byte	mus_safari_zone_9_000
	.byte	PATT
	.4byte	mus_safari_zone_9_B1
	.byte	PATT
	.4byte	mus_safari_zone_9_000
	.byte	GOTO
	.4byte	mus_safari_zone_9_B1
	.byte	FINE

	.align 2, 0
	.globl mus_safari_zone
mus_safari_zone: @ 0x088A46E8
	.byte 0x09, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_safari_zone  @ tone
	.4byte 0x088A3F88, 0x088A3FEF, 0x088A4044, 0x088A40C0, 0x088A429B, 0x088A4315, 0x088A43D8, 0x088A449B, 0x088A464A  @ parts
