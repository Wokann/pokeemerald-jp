.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_sevii_45_1: @ 0x0890656C
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 84
	.byte	N06, En1, v080
	.byte	W06
	.byte	Gs1
	.byte	W06
mus_rg_sevii_45_1_000:
	.byte	N06, An1, v080
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N24, En1
	.byte	W24
	.byte	PEND
	.byte	N06, An1
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N24, En2
	.byte	W24
mus_rg_sevii_45_1_B1:
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_000
mus_rg_sevii_45_1_001:
	.byte	N06, Cs2, v080
	.byte	W36
	.byte	N06
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	N24, Cs2
	.byte	W24
	.byte	N12, Fn2
	.byte	W12
	.byte	PEND
mus_rg_sevii_45_1_002:
	.byte	N06, Fs2, v076
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	N24, Fn2
	.byte	W24
	.byte	N06, An2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	N24, En2
	.byte	W12
	.byte	PEND
	.byte	W12
	.byte	N06, Fs2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	N24, Ds2
	.byte	W24
	.byte	N11, Dn2, v072
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	N05, Fs2
	.byte	W12
mus_rg_sevii_45_1_003:
	.byte	N06, Dn2, v080
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N24, An1
	.byte	W24
	.byte	PEND
mus_rg_sevii_45_1_004:
	.byte	N06, Ds2, v080
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N24, An1
	.byte	W24
	.byte	N06, Ds2
	.byte	W12
	.byte	PEND
mus_rg_sevii_45_1_005:
	.byte	N06, En2, v080
	.byte	W36
	.byte	N06
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	N24, An1
	.byte	W24
	.byte	N06, En2
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W36
	.byte	N06
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	N24, En2
	.byte	W24
	.byte	N12, Bn1
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_002
	.byte	W12
	.byte	N06, Fs2, v076
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	N36, Ds2
	.byte	W60
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_003
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_004
	.byte	PATT
	.4byte	mus_rg_sevii_45_1_005
	.byte	N06, En2, v080
	.byte	W36
	.byte	N06
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	N12, En2
	.byte	W24
	.byte	Dn2
	.byte	W12
	.byte	N06, Cs2, v076
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs2, v080
	.byte	W12
	.byte	Cs2, v088
	.byte	W12
	.byte	Cs2, v092
	.byte	W12
	.byte	Cs2, v096
	.byte	W12
	.byte	Cs2, v104
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fs1, v080
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N12, Cs2
	.byte	W12
	.byte	N24, Fn1
	.byte	W24
	.byte	N06, An1
	.byte	W24
	.byte	Cs2
	.byte	W12
	.byte	Cs2, v076
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs2, v084
	.byte	W12
	.byte	Cs2, v092
	.byte	W12
	.byte	Cs2, v096
	.byte	W12
	.byte	Cs2, v100
	.byte	W12
	.byte	Cs2, v104
	.byte	W12
	.byte	N12, Fs1, v080
	.byte	W12
	.byte	N06, Cs2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	N12, Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	N06, Bn1
	.byte	W24
	.byte	N12, Ds2
	.byte	W12
	.byte	N06, Dn1
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N12, An1
	.byte	W24
	.byte	N06, Cs1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	Ds1
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N12, An1
	.byte	W24
	.byte	N06, Dn1
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	En1
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N12, Bn1
	.byte	W24
	.byte	N06, Dn1
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	En1
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N12, Bn1
	.byte	W24
	.byte	N06, Gn1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_sevii_45_1_B1
	.byte	FINE

mus_rg_sevii_45_2: @ 0x089066D1
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 101
	.byte	VOL, 64
	.byte	W12
	.byte	N06, Cs3, v080
	.byte	W12
	.byte	Cs3, v048
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v044
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v048
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v048
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	N23, An3, v072
	.byte	W24
mus_rg_sevii_45_2_B1:
	.byte	VOICE, 24
	.byte	PAN, 101
	.byte	VOL, 64
	.byte	N06, Bn3, v080
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	An3, v032
	.byte	W12
	.byte	Cs4, v076
	.byte	W12
	.byte	Cs4, v052
	.byte	W12
	.byte	Fs4, v080
	.byte	W12
	.byte	Fs4, v048
	.byte	W12
	.byte	Fs4, v032
	.byte	W12
	.byte	En4, v080
	.byte	W12
	.byte	En4, v044
	.byte	W12
	.byte	En4, v032
	.byte	W12
	.byte	Fn4, v080
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	Gs3, v044
	.byte	W12
	.byte	Gs3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v044
	.byte	W12
	.byte	An3, v032
	.byte	W12
	.byte	An3, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	An3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	Cs4, v084
	.byte	W12
	.byte	Cs4, v048
	.byte	W12
	.byte	Cs4, v032
	.byte	W12
	.byte	Dn4, v080
	.byte	W12
	.byte	Dn4, v048
	.byte	W12
	.byte	Dn4, v032
	.byte	W12
	.byte	Dn4, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs4, v080
	.byte	W12
	.byte	Cs4, v048
	.byte	W12
	.byte	Cs4, v032
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v048
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	Gs3, v048
	.byte	W12
	.byte	Gs3, v032
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v048
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v044
	.byte	W12
	.byte	N12, En3, v080
	.byte	W12
	.byte	N06, Fs3
	.byte	W24
	.byte	N24, Gs3
	.byte	W24
	.byte	N03, Ds4
	.byte	W03
	.byte	N09, En4
	.byte	W09
	.byte	N12, Dn4
	.byte	W12
	.byte	N06, Bn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Cs4, v052
	.byte	W12
	.byte	Cs4, v032
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v052
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Cs4, v080
	.byte	W12
	.byte	Cs4, v052
	.byte	W12
	.byte	Fs4, v080
	.byte	W12
	.byte	Fs4, v032
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fn4, v080
	.byte	W12
	.byte	Fn4, v044
	.byte	W12
	.byte	Fn4, v032
	.byte	W12
	.byte	Gs4, v080
	.byte	W12
	.byte	Gs4, v020
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	Gs3, v048
	.byte	W12
	.byte	Gs3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v044
	.byte	W12
	.byte	An3, v032
	.byte	W12
	.byte	An3, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v048
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v044
	.byte	W12
	.byte	An3, v032
	.byte	W12
	.byte	An3, v020
	.byte	W24
	.byte	Cs4, v080
	.byte	W12
	.byte	Cs4, v044
	.byte	W12
	.byte	Cs4, v032
	.byte	W12
	.byte	Dn4, v080
	.byte	W12
	.byte	Dn4, v048
	.byte	W12
	.byte	Dn4, v032
	.byte	W12
	.byte	Dn4, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs4, v080
	.byte	W12
	.byte	Cs4, v044
	.byte	W12
	.byte	Cs4, v032
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	An3, v028
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	Gs3, v044
	.byte	W12
	.byte	Gs3, v032
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v044
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	An3, v080
	.byte	W12
	.byte	An3, v040
	.byte	W12
	.byte	VOICE, 17
	.byte	PAN, 80
	.byte	VOL, 58
	.byte	N12, Bn3, v080
	.byte	W12
	.byte	Gs3
	.byte	W21
	.byte	N03, Gn4
	.byte	W03
	.byte	N36, Gs4
	.byte	W36
	.byte	N12, Fs4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	VOICE, 24
	.byte	PAN, 106
	.byte	VOL, 64
	.byte	N06, En4, v084
	.byte	W12
	.byte	En4, v044
	.byte	W12
	.byte	En4, v080
	.byte	W12
	.byte	En4, v060
	.byte	W12
	.byte	Fn4, v092
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	Fn4, v100
	.byte	W12
	.byte	Fn4, v076
	.byte	W12
	.byte	VOICE, 17
	.byte	PAN, 80
	.byte	VOL, 56
	.byte	N12, Fs4, v064
	.byte	W12
	.byte	N06, An4, v080
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	N24, Fn4
	.byte	W60
	.byte	VOICE, 24
	.byte	PAN, 108
	.byte	VOL, 64
	.byte	N06, En4
	.byte	W12
	.byte	En4, v044
	.byte	W12
	.byte	En4, v088
	.byte	W12
	.byte	En4, v052
	.byte	W12
	.byte	Fn4, v096
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	Fn4, v108
	.byte	W12
	.byte	Fn4, v080
	.byte	W12
	.byte	VOICE, 17
	.byte	PAN, 80
	.byte	VOL, 60
	.byte	N03, Gs4
	.byte	W03
	.byte	N09, An4
	.byte	W09
	.byte	N06, Cs5
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N12, Ds4
	.byte	W12
	.byte	N06, Fs4
	.byte	W12
	.byte	N24, Ds4
	.byte	W24
	.byte	N06, Fs4
	.byte	W12
	.byte	VOICE, 24
	.byte	PAN, 107
	.byte	VOL, 64
	.byte	N12, An4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PAN, 41
	.byte	N12, Dn4
	.byte	W12
	.byte	PAN, 26
	.byte	N24, An3
	.byte	W24
	.byte	N12, Dn4
	.byte	W24
	.byte	Fs4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PAN, 90
	.byte	N12, Ds4
	.byte	W12
	.byte	PAN, 110
	.byte	N24, An3
	.byte	W24
	.byte	N12, Ds4
	.byte	W24
	.byte	An4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	PAN, 101
	.byte	N12, An4
	.byte	W12
	.byte	PAN, 86
	.byte	N12, En4
	.byte	W12
	.byte	Bn3
	.byte	W03
	.byte	PAN, 46
	.byte	W09
	.byte	31
	.byte	N12, An3
	.byte	W09
	.byte	PAN, 18
	.byte	W03
	.byte	N12, En3
	.byte	W12
	.byte	N11, En4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	VOICE, 48
	.byte	VOL, 23
	.byte	PAN, 109
	.byte	N84, En4, v056
	.byte	W05
	.byte	VOL, 26
	.byte	W03
	.byte	27
	.byte	W04
	.byte	29
	.byte	W02
	.byte	31
	.byte	W03
	.byte	31
	.byte	W03
	.byte	35
	.byte	W04
	.byte	37
	.byte	W02
	.byte	39
	.byte	W03
	.byte	41
	.byte	W03
	.byte	42
	.byte	W01
	.byte	PAN, 100
	.byte	W03
	.byte	VOL, 46
	.byte	W02
	.byte	47
	.byte	W01
	.byte	PAN, 96
	.byte	W02
	.byte	VOL, 48
	.byte	W03
	.byte	52
	.byte	W01
	.byte	PAN, 82
	.byte	W03
	.byte	VOL, 54
	.byte	W02
	.byte	58
	.byte	W01
	.byte	PAN, 71
	.byte	W02
	.byte	VOL, 60
	.byte	W03
	.byte	61
	.byte	W01
	.byte	PAN, 54
	.byte	W03
	.byte	VOL, 64
	.byte	W02
	.byte	69
	.byte	W01
	.byte	PAN, 40
	.byte	W02
	.byte	VOL, 72
	.byte	W03
	.byte	74
	.byte	W01
	.byte	PAN, 27
	.byte	W06
	.byte	16
	.byte	W21
	.byte	GOTO
	.4byte	mus_rg_sevii_45_2_B1
	.byte	FINE

mus_rg_sevii_45_3: @ 0x0890699B
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 80
	.byte	VOL, 84
	.byte	W06
	.byte	N06, As3, v036
	.byte	W06
	.byte	Bn3, v104
	.byte	W12
	.byte	Bn3, v076
	.byte	W12
	.byte	Bn3, v056
	.byte	W12
	.byte	An3, v104
	.byte	W12
	.byte	An3, v076
	.byte	W12
	.byte	An3, v052
	.byte	W12
	.byte	An3, v040
	.byte	W12
	.byte	An3, v024
	.byte	W12
	.byte	Gs3, v104
	.byte	W12
	.byte	Gs3, v072
	.byte	W12
	.byte	Gs3, v056
	.byte	W12
	.byte	An3, v108
	.byte	W12
	.byte	An3, v072
	.byte	W12
	.byte	An3, v052
	.byte	W12
	.byte	N21, Cs4, v104
	.byte	W21
	.byte	VOICE, 17
	.byte	N03, Gs4, v116
	.byte	W03
mus_rg_sevii_45_3_B1:
	.byte	VOL, 84
	.byte	MOD, 0
	.byte	PAN, 54
	.byte	N12, An4, v116
	.byte	W12
	.byte	N06, En4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	N24, An4
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, Ds5
	.byte	W03
	.byte	N36, En5
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	N06, Cs5
	.byte	W24
	.byte	N24, Bn4
	.byte	W24
	.byte	N12, Cs5
	.byte	W12
	.byte	TIE, An4
	.byte	W56
	.byte	W01
	.byte	MOD, 5
	.byte	W36
	.byte	W03
mus_rg_sevii_45_3_000:
	.byte	W12
	.byte	VOL, 78
	.byte	W02
	.byte	72
	.byte	W03
	.byte	66
	.byte	W03
	.byte	61
	.byte	W04
	.byte	58
	.byte	W02
	.byte	52
	.byte	W03
	.byte	49
	.byte	W03
	.byte	43
	.byte	W04
	.byte	42
	.byte	W02
	.byte	38
	.byte	W03
	.byte	36
	.byte	W03
	.byte	33
	.byte	W01
	.byte	31
	.byte	W03
	.byte	PEND
	.byte	EOT, An4
	.byte	MOD, 0
	.byte	W24
	.byte	VOICE, 24
	.byte	VOL, 74
	.byte	N12, Fs4, v108
	.byte	W12
	.byte	N06, An4
	.byte	W09
	.byte	N03, Cs5
	.byte	W03
	.byte	N48, Dn5
	.byte	W12
	.byte	MOD, 5
	.byte	W36
	.byte	0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N06, Bn4
	.byte	W09
	.byte	N03, Gs4
	.byte	W03
	.byte	N36, An4
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	N06, Gs4
	.byte	W12
	.byte	MOD, 0
	.byte	W12
	.byte	N24
	.byte	W24
	.byte	N06, An4
	.byte	W09
	.byte	N03, As4
	.byte	W03
	.byte	N72, Bn4
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	W03
	.byte	VOL, 70
	.byte	W02
	.byte	68
	.byte	W03
	.byte	61
	.byte	W04
	.byte	56
	.byte	W02
	.byte	50
	.byte	W03
	.byte	46
	.byte	W03
	.byte	41
	.byte	W04
	.byte	37
	.byte	W02
	.byte	31
	.byte	W03
	.byte	25
	.byte	W03
	.byte	17
	.byte	W04
	.byte	MOD, 0
	.byte	VOL, 74
	.byte	N24, An4
	.byte	W24
	.byte	N12, Gs4
	.byte	W12
	.byte	N06, An4
	.byte	W24
	.byte	N32, Bn4
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	W20
	.byte	VOICE, 17
	.byte	W01
	.byte	VOL, 84
	.byte	N03, Gs4, v116
	.byte	W03
	.byte	N12, An4
	.byte	W12
	.byte	N06, En4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	N24, An4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N24, Bn4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, Ds5
	.byte	W03
	.byte	N24, En5
	.byte	W24
	.byte	N06, Cs5
	.byte	W12
	.byte	N23, Fn5, v104
	.byte	W24
	.byte	N05, Cs5, v112
	.byte	W12
	.byte	N12, Bn4, v116
	.byte	W12
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, Gs4
	.byte	W03
	.byte	TIE, An4
	.byte	W72
	.byte	MOD, 5
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_sevii_45_3_000
	.byte	EOT, An4
	.byte	MOD, 0
	.byte	W24
	.byte	VOICE, 24
	.byte	VOL, 84
	.byte	N12, Fs4, v108
	.byte	W12
	.byte	N06, An4
	.byte	W12
	.byte	N48, Dn5
	.byte	W12
	.byte	MOD, 5
	.byte	W36
	.byte	0
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N06, Bn4
	.byte	W12
	.byte	N36, An4
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	N12, Gs4
	.byte	W24
	.byte	N24
	.byte	W24
	.byte	N06, An4
	.byte	W09
	.byte	N03, As4
	.byte	W03
	.byte	N84, Bn4
	.byte	W12
	.byte	MOD, 5
	.byte	W36
	.byte	VOL, 83
	.byte	W02
	.byte	73
	.byte	W03
	.byte	66
	.byte	W03
	.byte	62
	.byte	W04
	.byte	59
	.byte	W02
	.byte	56
	.byte	W03
	.byte	52
	.byte	W03
	.byte	48
	.byte	W04
	.byte	40
	.byte	W03
	.byte	33
	.byte	W03
	.byte	21
	.byte	W03
	.byte	11
	.byte	W03
	.byte	84
	.byte	MOD, 0
	.byte	N12, An4
	.byte	W12
	.byte	VOICE, 17
	.byte	N12, Gs4
	.byte	W12
	.byte	En4
	.byte	W21
	.byte	N03, Ds5
	.byte	W03
	.byte	N36, En5
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	N12, Dn5
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N03, As4
	.byte	W03
	.byte	N09, Bn4
	.byte	W09
	.byte	N12, An4
	.byte	W12
	.byte	N06, Gs4
	.byte	W12
	.byte	N12, En5
	.byte	W24
	.byte	N24, Dn5
	.byte	W24
	.byte	N12, Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N24, An4
	.byte	W60
	.byte	N03, As4
	.byte	W03
	.byte	N09, Bn4
	.byte	W09
	.byte	N12, An4
	.byte	W12
	.byte	N06, Gs4
	.byte	W12
	.byte	N12, En5
	.byte	W24
	.byte	N24, Fn5
	.byte	W24
	.byte	N12, Gs5
	.byte	W12
	.byte	N03, Gn5
	.byte	W03
	.byte	N09, Gs5
	.byte	W09
	.byte	N06, An5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	N24, Cs5
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	N06, An4
	.byte	W12
	.byte	N12, Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N24, Cs5
	.byte	W24
	.byte	N12, Bn4
	.byte	W24
	.byte	An4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N24, Cs5
	.byte	W24
	.byte	N12, Fs5
	.byte	W24
	.byte	Gs5
	.byte	W12
	.byte	N72, En5
	.byte	W12
	.byte	MOD, 5
	.byte	W36
	.byte	VOL, 73
	.byte	W02
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	59
	.byte	W04
	.byte	56
	.byte	W02
	.byte	48
	.byte	W03
	.byte	39
	.byte	W03
	.byte	29
	.byte	W04
	.byte	83
	.byte	MOD, 0
	.byte	N24, Bn4
	.byte	W24
	.byte	VOL, 33
	.byte	N84, Gs4, v124
	.byte	W02
	.byte	VOL, 35
	.byte	W03
	.byte	36
	.byte	W03
	.byte	40
	.byte	W04
	.byte	41
	.byte	MOD, 5
	.byte	W02
	.byte	VOL, 44
	.byte	W03
	.byte	48
	.byte	W03
	.byte	52
	.byte	W04
	.byte	55
	.byte	W02
	.byte	58
	.byte	W03
	.byte	61
	.byte	W03
	.byte	63
	.byte	W04
	.byte	68
	.byte	W02
	.byte	71
	.byte	W03
	.byte	74
	.byte	W03
	.byte	78
	.byte	W04
	.byte	82
	.byte	W02
	.byte	84
	.byte	W30
	.byte	W01
	.byte	VOICE, 17
	.byte	W03
	.byte	N06, En4, v108
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_sevii_45_3_B1
	.byte	MOD, 0
	.byte	FINE

mus_rg_sevii_45_4: @ 0x08906C0E
	.byte	KEYSH, 0
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 28
	.byte	VOL, 46
	.byte	W12
	.byte	N56, Bn2, v072
	.byte	W60
	.byte	N23, Cs3
	.byte	W24
	.byte	N11, En2
	.byte	W12
	.byte	N32, Bn2
	.byte	W36
	.byte	An2
	.byte	W36
	.byte	N23, Cs3
	.byte	W24
mus_rg_sevii_45_4_B1:
	.byte	VOL, 46
	.byte	N32, An2, v072
	.byte	W36
	.byte	N23, Gs2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N11, Bn2
	.byte	W12
	.byte	N32, Cs3
	.byte	W36
	.byte	N11, En2
	.byte	W12
	.byte	N32, Bn2
	.byte	W36
	.byte	N11, Cs3
	.byte	W12
	.byte	N05, Fs3, v064
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	N23, Fn3
	.byte	W24
	.byte	N05, An3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	N23, En3
	.byte	W12
	.byte	W12
	.byte	N05, Fs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	N23, Ds3
	.byte	W24
	.byte	N11, Dn3
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	N05, Dn3
	.byte	W12
	.byte	N32, An3, v056
	.byte	W36
	.byte	N23, Fs3
	.byte	W24
	.byte	N11, An3
	.byte	W12
	.byte	N23, Dn3
	.byte	W24
	.byte	N32, Bn3
	.byte	W36
	.byte	N23, Gs3
	.byte	W24
	.byte	N11, Fs3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2, v072
	.byte	W12
	.byte	N32, Gs2
	.byte	W36
	.byte	N23, An2
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	N11, Gs3, v056
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	N05, Cs4
	.byte	W24
	.byte	N32, Dn4
	.byte	W36
	.byte	W03
	.byte	N08, En3
	.byte	W09
	.byte	N11, Gs3
	.byte	W12
	.byte	N32, An2, v072
	.byte	W36
	.byte	N23, Gs2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N11, Bn2
	.byte	W12
	.byte	N32, Cs3
	.byte	W36
	.byte	N11, Fn2
	.byte	W12
	.byte	N32, Bn2
	.byte	W36
	.byte	N11, Cs3
	.byte	W12
	.byte	N05, Fs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	N23, Fn3
	.byte	W24
	.byte	N05, An3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	N23, En3
	.byte	W12
	.byte	W12
	.byte	N05, Fs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	N23, Ds3
	.byte	W24
	.byte	N11, Dn3
	.byte	W36
	.byte	N32, An2
	.byte	W36
	.byte	N23, Gs2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N11, Dn3
	.byte	W12
	.byte	N32, Bn2
	.byte	W36
	.byte	N23, Gs2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N11, As2
	.byte	W12
	.byte	N68, Bn2
	.byte	W96
	.byte	VOL, 66
	.byte	N44, Gs2
	.byte	W06
	.byte	PAN, 31
	.byte	W02
	.byte	38
	.byte	W04
	.byte	45
	.byte	W02
	.byte	56
	.byte	W03
	.byte	68
	.byte	W03
	.byte	80
	.byte	W04
	.byte	88
	.byte	W02
	.byte	96
	.byte	W03
	.byte	100
	.byte	W01
	.byte	103
	.byte	W18
	.byte	29
	.byte	N44, Bn2
	.byte	W02
	.byte	PAN, 32
	.byte	W03
	.byte	38
	.byte	W03
	.byte	45
	.byte	W04
	.byte	50
	.byte	W02
	.byte	61
	.byte	W03
	.byte	68
	.byte	W03
	.byte	80
	.byte	W04
	.byte	VOL, 73
	.byte	PAN, 101
	.byte	W24
	.byte	VOL, 18
	.byte	PAN, 28
	.byte	N44, En3
	.byte	W02
	.byte	VOL, 21
	.byte	W03
	.byte	23
	.byte	W03
	.byte	27
	.byte	W04
	.byte	33
	.byte	W02
	.byte	37
	.byte	W03
	.byte	44
	.byte	W03
	.byte	48
	.byte	W04
	.byte	52
	.byte	W02
	.byte	54
	.byte	W01
	.byte	59
	.byte	W21
	.byte	17
	.byte	N44, Fn3
	.byte	W02
	.byte	VOL, 21
	.byte	W03
	.byte	23
	.byte	W03
	.byte	27
	.byte	W04
	.byte	30
	.byte	W02
	.byte	34
	.byte	W03
	.byte	41
	.byte	W03
	.byte	48
	.byte	W04
	.byte	51
	.byte	W02
	.byte	59
	.byte	W22
	.byte	43
	.byte	N32, Fs3, v084
	.byte	W36
	.byte	PAN, 48
	.byte	N23, Cs3, v072
	.byte	W24
	.byte	PAN, 96
	.byte	N23, Bn2
	.byte	W24
	.byte	PAN, 111
	.byte	N11, An2
	.byte	W12
	.byte	VOL, 18
	.byte	PAN, 27
	.byte	N44, En3
	.byte	W02
	.byte	VOL, 21
	.byte	W03
	.byte	23
	.byte	W03
	.byte	27
	.byte	W04
	.byte	33
	.byte	W02
	.byte	37
	.byte	W03
	.byte	44
	.byte	W03
	.byte	48
	.byte	W04
	.byte	52
	.byte	W02
	.byte	54
	.byte	W22
	.byte	17
	.byte	N32, Fn3
	.byte	W02
	.byte	VOL, 21
	.byte	W03
	.byte	23
	.byte	W03
	.byte	27
	.byte	W04
	.byte	30
	.byte	W02
	.byte	34
	.byte	W03
	.byte	41
	.byte	W03
	.byte	48
	.byte	W04
	.byte	51
	.byte	W02
	.byte	59
	.byte	W10
	.byte	N11, Gs3
	.byte	W12
	.byte	VOL, 47
	.byte	N11, An2
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	N23, An2
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	N11, Cs3
	.byte	W12
	.byte	N32, An2
	.byte	W36
	.byte	N23, Gs2
	.byte	W24
	.byte	N11, An2
	.byte	W24
	.byte	Cs3
	.byte	W12
	.byte	N32, An2
	.byte	W36
	.byte	N23, Bn2
	.byte	W24
	.byte	N11, Cs3
	.byte	W24
	.byte	En3
	.byte	W12
	.byte	VOL, 50
	.byte	N68, Gs2
	.byte	W48
	.byte	VOL, 44
	.byte	W02
	.byte	42
	.byte	W03
	.byte	38
	.byte	W01
	.byte	39
	.byte	W02
	.byte	37
	.byte	W04
	.byte	34
	.byte	W02
	.byte	31
	.byte	W03
	.byte	29
	.byte	W07
	.byte	50
	.byte	N11, Fs2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	VOL, 27
	.byte	N80, En2
	.byte	W02
	.byte	VOL, 31
	.byte	W03
	.byte	33
	.byte	W03
	.byte	36
	.byte	W04
	.byte	38
	.byte	W02
	.byte	40
	.byte	W03
	.byte	44
	.byte	W03
	.byte	50
	.byte	W06
	.byte	52
	.byte	W03
	.byte	56
	.byte	W03
	.byte	59
	.byte	W04
	.byte	60
	.byte	W02
	.byte	62
	.byte	W03
	.byte	66
	.byte	W03
	.byte	68
	.byte	W04
	.byte	72
	.byte	W02
	.byte	73
	.byte	W03
	.byte	78
	.byte	W03
	.byte	81
	.byte	W40
	.byte	GOTO
	.4byte	mus_rg_sevii_45_4_B1
	.byte	FINE

mus_rg_sevii_45_5: @ 0x08906E11
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 39
	.byte	W12
	.byte	W96
	.byte	W96
mus_rg_sevii_45_5_B1:
	.byte	VOL, 39
	.byte	N06, En3, v080
	.byte	W12
	.byte	En3, v044
	.byte	W12
	.byte	En3, v032
	.byte	W12
	.byte	En3, v080
	.byte	W12
	.byte	En3, v044
	.byte	W12
	.byte	En3, v032
	.byte	W12
	.byte	An3, v076
	.byte	W12
	.byte	An3, v052
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Cs4, v076
	.byte	W12
	.byte	Cs4, v044
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v040
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v044
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v040
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v040
	.byte	W12
	.byte	Cs3, v032
	.byte	W12
	.byte	Cs3, v080
	.byte	W12
	.byte	Cs3, v048
	.byte	W12
	.byte	Fs3, v084
	.byte	W12
	.byte	Fs3, v044
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v040
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Fs3, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v044
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v044
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Dn3, v080
	.byte	W12
	.byte	Dn3, v028
	.byte	W12
	.byte	Bn2, v080
	.byte	W12
	.byte	Bn2, v044
	.byte	W12
	.byte	Bn2, v032
	.byte	W12
	.byte	An2, v080
	.byte	W12
	.byte	An2, v044
	.byte	W12
	.byte	An2, v032
	.byte	W12
	.byte	En3, v080
	.byte	W12
	.byte	En3, v040
	.byte	W12
	.byte	N11, Bn2, v072
	.byte	W12
	.byte	N05, Cs3
	.byte	W24
	.byte	N23, En3
	.byte	W24
	.byte	N02, As3
	.byte	W03
	.byte	N08, Bn3
	.byte	W09
	.byte	N11, Gs3
	.byte	W12
	.byte	N05, En3
	.byte	W12
	.byte	N06, En3, v080
	.byte	W12
	.byte	En3, v052
	.byte	W12
	.byte	En3, v032
	.byte	W12
	.byte	Dn3, v080
	.byte	W12
	.byte	Dn3, v052
	.byte	W12
	.byte	Dn3, v032
	.byte	W12
	.byte	En3, v080
	.byte	W12
	.byte	En3, v048
	.byte	W12
	.byte	Cs4, v080
	.byte	W12
	.byte	Cs4, v032
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	Gs3, v048
	.byte	W12
	.byte	Gs3, v032
	.byte	W12
	.byte	Cs4, v080
	.byte	W12
	.byte	Cs4, v040
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fn3, v080
	.byte	W12
	.byte	Fn3, v032
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fn3, v028
	.byte	W12
	.byte	Fn3, v020
	.byte	W12
	.byte	En3, v080
	.byte	W12
	.byte	En3, v048
	.byte	W12
	.byte	En3, v032
	.byte	W12
	.byte	Ds3, v080
	.byte	W12
	.byte	Ds3, v044
	.byte	W12
	.byte	Ds3, v032
	.byte	W12
	.byte	Ds3, v020
	.byte	W24
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v048
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v048
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Fs3, v020
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fs3, v080
	.byte	W12
	.byte	Fs3, v048
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Fs3, v072
	.byte	W12
	.byte	Fs3, v028
	.byte	W12
	.byte	En3, v080
	.byte	W12
	.byte	En3, v044
	.byte	W12
	.byte	En3, v032
	.byte	W12
	.byte	Bn2, v080
	.byte	W12
	.byte	Bn2, v048
	.byte	W12
	.byte	Bn2, v032
	.byte	W12
	.byte	Dn3, v080
	.byte	W12
	.byte	Dn3, v044
	.byte	W12
	.byte	N12, En3, v080
	.byte	W12
	.byte	Bn2
	.byte	W21
	.byte	N03, As3
	.byte	W03
	.byte	N36, Bn3
	.byte	W36
	.byte	N12, An3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	N06, Bn3, v084
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v080
	.byte	W12
	.byte	Bn3, v060
	.byte	W12
	.byte	Bn3, v092
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Bn3, v100
	.byte	W12
	.byte	Bn3, v076
	.byte	W12
	.byte	N12, Fs3, v064
	.byte	W12
	.byte	N06, An3, v080
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	N24, An3
	.byte	W60
	.byte	N06, Bn3
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	Bn3, v088
	.byte	W12
	.byte	Bn3, v052
	.byte	W12
	.byte	Gs3, v096
	.byte	W12
	.byte	Gs3, v064
	.byte	W12
	.byte	Gs3, v108
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	N03, Gn3, v108
	.byte	W03
	.byte	N09, Gs3
	.byte	W09
	.byte	N06, An3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	N24, Cs3
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	N06, An2
	.byte	W12
	.byte	N12, Dn4, v080
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N24, Dn3
	.byte	W24
	.byte	N12, Fs3
	.byte	W24
	.byte	An3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N24, Ds3
	.byte	W24
	.byte	N12, Fs3
	.byte	W24
	.byte	Ds4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	N11, An3, v072
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	VOL, 10
	.byte	N84, Gs3, v080
	.byte	W05
	.byte	VOL, 14
	.byte	W03
	.byte	15
	.byte	W06
	.byte	16
	.byte	W03
	.byte	19
	.byte	W03
	.byte	21
	.byte	W06
	.byte	25
	.byte	W03
	.byte	27
	.byte	W03
	.byte	29
	.byte	W04
	.byte	31
	.byte	W02
	.byte	33
	.byte	W03
	.byte	35
	.byte	W03
	.byte	37
	.byte	W06
	.byte	39
	.byte	W03
	.byte	42
	.byte	W03
	.byte	43
	.byte	W04
	.byte	46
	.byte	W02
	.byte	48
	.byte	W03
	.byte	52
	.byte	W03
	.byte	54
	.byte	W28
	.byte	GOTO
	.4byte	mus_rg_sevii_45_5_B1
	.byte	FINE

mus_rg_sevii_45_6: @ 0x0890704B
	.byte	KEYSH, 0
	.byte	VOICE, 92
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 31
	.byte	BEND, 65
	.byte	W06
	.byte	N06, As3, v036
	.byte	W06
	.byte	Bn3, v096
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Bn3, v044
	.byte	W12
	.byte	An3, v096
	.byte	W12
	.byte	An3, v056
	.byte	W12
	.byte	An3, v044
	.byte	W12
	.byte	An3, v028
	.byte	W12
	.byte	An3, v016
	.byte	W12
	.byte	Gs3, v096
	.byte	W12
	.byte	Gs3, v056
	.byte	W12
	.byte	Gs3, v040
	.byte	W12
	.byte	An3, v096
	.byte	W12
	.byte	An3, v056
	.byte	W12
	.byte	An3, v040
	.byte	W12
	.byte	N21, Cs4, v096
	.byte	W21
	.byte	N02, Gs4, v072
	.byte	W03
mus_rg_sevii_45_6_B1:
	.byte	N12, An4, v116
	.byte	W12
	.byte	N06, En4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	N24, An4
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, Ds5
	.byte	W03
	.byte	PEND
	.byte	N36, En5
	.byte	W36
	.byte	N06, Cs5
	.byte	W24
	.byte	N24, Bn4
	.byte	W24
	.byte	N12, Cs5
	.byte	W12
	.byte	TIE, An4
	.byte	W48
	.byte	BEND, 64
	.byte	W12
	.byte	64
	.byte	W12
	.byte	64
	.byte	W12
	.byte	VOL, 21
	.byte	W12
	.byte	10
	.byte	W48
	.byte	EOT
	.byte	W24
	.byte	VOL, 31
	.byte	BEND, 64
	.byte	N12, Fs4, v108
	.byte	W12
	.byte	N06, An4
	.byte	W09
	.byte	N03, Cs5
	.byte	W03
	.byte	N48, Dn5
	.byte	W60
	.byte	N12
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N06, Bn4
	.byte	W09
	.byte	N03, Gs4
	.byte	W03
	.byte	N36, An4
	.byte	W36
	.byte	N06, Gs4
	.byte	W24
	.byte	N24
	.byte	W24
	.byte	N06, An4
	.byte	W09
	.byte	N03, As4
	.byte	W03
	.byte	N72, Bn4
	.byte	W36
	.byte	W03
	.byte	VOL, 21
	.byte	W09
	.byte	10
	.byte	W24
	.byte	31
	.byte	N24, An4
	.byte	W24
	.byte	N12, Gs4
	.byte	W12
	.byte	N06, An4
	.byte	W24
	.byte	N32, Bn4
	.byte	W56
	.byte	W01
	.byte	N03, Gs4, v116
	.byte	W03
	.byte	PATT
	.4byte	mus_rg_sevii_45_6_B1
	.byte	N24, En5, v116
	.byte	W24
	.byte	N05, Cs5, v112
	.byte	W12
	.byte	N24, Fn5, v116
	.byte	W24
	.byte	N06, Cs5
	.byte	W12
	.byte	N11, Bn4, v112
	.byte	W12
	.byte	N06, Cs5, v116
	.byte	W09
	.byte	N03, Gs4
	.byte	W03
	.byte	TIE, An4
	.byte	W48
	.byte	BEND, 64
	.byte	W12
	.byte	64
	.byte	W12
	.byte	64
	.byte	W12
	.byte	VOL, 21
	.byte	W06
	.byte	15
	.byte	W06
	.byte	10
	.byte	W48
	.byte	EOT
	.byte	W24
	.byte	VOL, 31
	.byte	N12, Fs4, v108
	.byte	W12
	.byte	N06, An4
	.byte	W12
	.byte	N48, Dn5
	.byte	W60
	.byte	N12
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N06, Bn4
	.byte	W12
	.byte	N36, An4
	.byte	W36
	.byte	N12, Gs4
	.byte	W24
	.byte	N24
	.byte	W24
	.byte	N06, An4
	.byte	W09
	.byte	N03, As4
	.byte	W03
	.byte	N72, Bn4
	.byte	W36
	.byte	VOL, 26
	.byte	W06
	.byte	15
	.byte	W06
	.byte	10
	.byte	W24
	.byte	31
	.byte	W12
	.byte	N12, An4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	En4
	.byte	W21
	.byte	N03, Ds5
	.byte	W03
	.byte	N36, En5
	.byte	W36
	.byte	N12, Dn5
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N03, As4
	.byte	W03
	.byte	N09, Bn4
	.byte	W09
	.byte	N12, An4
	.byte	W12
	.byte	N06, Gs4
	.byte	W12
	.byte	N12, En5
	.byte	W24
	.byte	N24, Dn5
	.byte	W24
	.byte	N12, Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N24, An4
	.byte	W60
	.byte	N03, As4
	.byte	W03
	.byte	N09, Bn4
	.byte	W09
	.byte	N12, An4
	.byte	W12
	.byte	N06, Gs4
	.byte	W12
	.byte	N12, En5
	.byte	W24
	.byte	N24, Fn5
	.byte	W24
	.byte	N12, Gs5
	.byte	W12
	.byte	N03, Gn5
	.byte	W03
	.byte	N09, Gs5
	.byte	W09
	.byte	N06, An5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	N24, Cs5
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	N06, An4
	.byte	W12
	.byte	N12, Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N24, Cs5
	.byte	W24
	.byte	N12, Bn4
	.byte	W24
	.byte	An4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N24, Cs5
	.byte	W24
	.byte	N12, Fs5
	.byte	W24
	.byte	Gs5
	.byte	W12
	.byte	N72, En5
	.byte	W42
	.byte	VOL, 21
	.byte	W03
	.byte	15
	.byte	W03
	.byte	10
	.byte	W24
	.byte	31
	.byte	N24, Bn4
	.byte	W24
	.byte	VOL, 10
	.byte	N84, Gs4
	.byte	W48
	.byte	VOL, 21
	.byte	W24
	.byte	31
	.byte	W12
	.byte	N06, En4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_sevii_45_6_B1
	.byte	FINE

mus_rg_sevii_45_7: @ 0x08907203
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 74
	.byte	N05, Cn1, v120
	.byte	W12
mus_rg_sevii_45_7_000:
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Cs1
	.byte	W24
	.byte	PEND
	.byte	Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cs1, v112
	.byte	W06
	.byte	Cs1, v088
	.byte	W06
	.byte	N12, Fn1, v108
	.byte	W12
	.byte	N06, Cs1
	.byte	W12
	.byte	N05, Dn1, v084
	.byte	W12
mus_rg_sevii_45_7_B1:
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
mus_rg_sevii_45_7_001:
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	Cs1
	.byte	W12
	.byte	N11, Fn1, v120
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	Cs1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	Cs1
	.byte	W06
	.byte	N05, Cs1, v096
	.byte	W06
	.byte	N11, Gn1, v120
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	N06, Cn1, v127
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cs1, v120
	.byte	W06
	.byte	Cs1, v084
	.byte	W06
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	N12, Dn2
	.byte	W12
	.byte	N11, Fn1, v104
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	Dn2
	.byte	W06
	.byte	N05, Dn2, v120
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W06
	.byte	N03, Cs1, v056
	.byte	W03
	.byte	Cs1, v052
	.byte	W03
	.byte	N06, Cs1, v108
	.byte	W12
	.byte	Cs1, v112
	.byte	W12
	.byte	Cn1, v127
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Cs1
	.byte	W06
	.byte	N05, Cs1, v120
	.byte	W06
	.byte	N11, Fn1
	.byte	W12
	.byte	N06, Cn1, v127
	.byte	W24
	.byte	Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Cs1
	.byte	W12
	.byte	N05, Dn1, v100
	.byte	W12
	.byte	N06, Cn1, v127
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	Cs1
	.byte	W12
	.byte	N11, Fn1, v120
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	N06, Cn1, v127
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cs1, v108
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W12
	.byte	N06, Cn1, v108
	.byte	W12
	.byte	Cs1
	.byte	W12
	.byte	N11, Gn1, v120
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_sevii_45_7_000
	.byte	N06, Cn1, v127
	.byte	W12
	.byte	N05, Cn1, v120
	.byte	W06
	.byte	N03, Cs1, v064
	.byte	W03
	.byte	Cs1, v056
	.byte	W03
	.byte	N06, Cs1, v108
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N06, Cn1, v112
	.byte	W18
	.byte	Cn1, v108
	.byte	W06
	.byte	Cs1
	.byte	W06
	.byte	N05, Cs1, v080
	.byte	W06
	.byte	Fn1, v120
	.byte	W06
	.byte	Dn1, v068
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_sevii_45_7_B1
	.byte	FINE

mus_rg_sevii_45_8: @ 0x089073AB
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 42
	.byte	W12
	.byte	N01, Cn5, v120
	.byte	W42
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W30
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N01, Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W18
	.byte	N01, Cn5, v120
	.byte	W24
mus_rg_sevii_45_8_B1:
	.byte	N01, Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W18
	.byte	N01, Cn5, v120
	.byte	W12
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
mus_rg_sevii_45_8_000:
	.byte	N01, Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W42
	.byte	PEND
mus_rg_sevii_45_8_001:
	.byte	N01, Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W30
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	N01, Cn5, v120
	.byte	W42
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W42
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	N01, Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W18
	.byte	N01, Cn5, v064
	.byte	W24
	.byte	Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W18
	.byte	N01, Cn5, v064
	.byte	W12
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	W42
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W18
	.byte	N01, Cn5, v064
	.byte	W06
	.byte	Cn5, v068
	.byte	W18
	.byte	PATT
	.4byte	mus_rg_sevii_45_8_001
	.byte	N01, Cn5, v120
	.byte	W24
	.byte	Cn5, v064
	.byte	W18
	.byte	N02, Cn5, v108
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N02
	.byte	W18
	.byte	N01, Cn5, v064
	.byte	W06
	.byte	N01
	.byte	W18
	.byte	GOTO
	.4byte	mus_rg_sevii_45_8_B1
	.byte	FINE

mus_rg_sevii_45_9: @ 0x089074CD
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 42
	.byte	W12
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
mus_rg_sevii_45_9_000:
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W72
	.byte	N12
	.byte	W12
	.byte	PEND
mus_rg_sevii_45_9_B1:
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
mus_rg_sevii_45_9_001:
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W48
	.byte	N12
	.byte	W36
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_001
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	W12
	.byte	N12, Gn5, v108
	.byte	W84
	.byte	PATT
	.4byte	mus_rg_sevii_45_9_000
	.byte	GOTO
	.4byte	mus_rg_sevii_45_9_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_sevii_45
mus_rg_sevii_45: @ 0x08907568
	.byte 0x09, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_sevii_45  @ tone
	.4byte mus_rg_sevii_45_1, mus_rg_sevii_45_2, mus_rg_sevii_45_3, mus_rg_sevii_45_4, mus_rg_sevii_45_5, mus_rg_sevii_45_6, mus_rg_sevii_45_7, mus_rg_sevii_45_8, mus_rg_sevii_45_9  @ parts
