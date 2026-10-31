.include "sound/MPlayDef.s"

	.section .rodata

mus_encounter_intense_1: @ 0x0889A94C
	.byte	KEYSH, 0
	.byte	TEMPO, 70
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	PAN, 127
	.byte	VOL, 50
	.byte	W24
mus_encounter_intense_1_B1:
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v060
	.byte	W12
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v060
	.byte	W12
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v060
	.byte	W12
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v064
	.byte	W12
	.byte	PEND
mus_encounter_intense_1_000:
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v060
	.byte	W12
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v060
	.byte	W12
	.byte	N12, En4, v112
	.byte	W12
	.byte	N06, En4, v060
	.byte	W12
	.byte	N12, En4, v112
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_intense_1_B1
mus_encounter_intense_1_001:
	.byte	W72
	.byte	N06, En4, v112
	.byte	W06
	.byte	N06
	.byte	W18
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_intense_1_B1
	.byte	PATT
	.4byte	mus_encounter_intense_1_000
	.byte	PATT
	.4byte	mus_encounter_intense_1_B1
	.byte	PATT
	.4byte	mus_encounter_intense_1_001
	.byte	GOTO
	.4byte	mus_encounter_intense_1_B1
	.byte	FINE

mus_encounter_intense_2: @ 0x0889A9BE
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	PAN, 127
	.byte	VOL, 67
	.byte	W24
mus_encounter_intense_2_B1:
	.byte	W96
	.byte	W84
	.byte	N12, Gn4, v108
	.byte	W12
	.byte	W96
	.byte	W84
	.byte	Gn4, v112
	.byte	W12
	.byte	W96
	.byte	W84
	.byte	Gn4, v108
	.byte	W12
	.byte	W96
	.byte	W84
	.byte	Gn4, v112
	.byte	W12
	.byte	GOTO
	.4byte	mus_encounter_intense_2_B1
	.byte	FINE

mus_encounter_intense_3: @ 0x0889A9E4
	.byte	KEYSH, 0
	.byte	VOICE, 38
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 78
	.byte	W24
mus_encounter_intense_3_B1:
	.byte	BEND, 62
	.byte	N08, Fn1, v112
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	N02, Ds1
	.byte	W06
	.byte	BEND, 50
	.byte	N08, Cn2
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 11
	.byte	W06
	.byte	N02, Ds1
	.byte	W06
	.byte	N08, Fn1
	.byte	W12
	.byte	MOD, 2
	.byte	N02, Ds1
	.byte	W06
	.byte	N08, Fn1
	.byte	W12
	.byte	N02, Ds1
	.byte	W06
	.byte	BEND, 43
	.byte	N08, Fn1
	.byte	W03
	.byte	BEND, 78
	.byte	W03
	.byte	64
	.byte	W06
	.byte	N03, Cn1
	.byte	W06
	.byte	N06, Fn0
	.byte	W06
	.byte	BEND, 62
	.byte	N08, Fn1
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	N02, Ds1
	.byte	W06
	.byte	BEND, 82
	.byte	N08, Cn2
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 11
	.byte	W06
	.byte	N02, Ds1
	.byte	W06
	.byte	N08, Fn1
	.byte	W12
	.byte	MOD, 2
	.byte	N02, Ds1
	.byte	W06
	.byte	N08, Fn1
	.byte	W12
	.byte	N02, Ds1
	.byte	W06
	.byte	BEND, 88
	.byte	N08, Fn1
	.byte	W06
	.byte	BEND, 64
	.byte	W06
	.byte	N03, Cn1
	.byte	W06
	.byte	N06, Fn0
	.byte	W06
	.byte	BEND, 62
	.byte	N08, Fn1
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	N02, Ds1
	.byte	W06
	.byte	BEND, 50
	.byte	N08, Cn1
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 11
	.byte	W06
	.byte	N02, Ds1
	.byte	W06
	.byte	N08, Fn1
	.byte	W12
	.byte	MOD, 2
	.byte	N02, Ds1
	.byte	W06
	.byte	N08, Fn1
	.byte	W12
	.byte	N02, Ds1
	.byte	W06
	.byte	BEND, 43
	.byte	N08, Fn1
	.byte	W03
	.byte	BEND, 78
	.byte	W03
	.byte	64
	.byte	W06
	.byte	N03, Cn1
	.byte	W06
	.byte	N06, Fn0
	.byte	W06
	.byte	BEND, 64
	.byte	N06, Ds1
	.byte	W06
	.byte	Fn1
	.byte	W12
	.byte	Ds1
	.byte	W06
	.byte	Fn1
	.byte	W12
	.byte	Ds1
	.byte	W06
	.byte	Fn1
	.byte	W12
	.byte	Ds1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	Fn1
	.byte	W12
	.byte	N12, Gs1
	.byte	W03
	.byte	BEND, 62
	.byte	W02
	.byte	42
	.byte	W03
	.byte	20
	.byte	W04
	.byte	62
	.byte	N08, Fs1
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	N02, En1
	.byte	W06
	.byte	BEND, 50
	.byte	N08, Cs2
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 11
	.byte	W06
	.byte	N02, En1
	.byte	W06
	.byte	N08, Fs1
	.byte	W12
	.byte	MOD, 2
	.byte	N02, En1
	.byte	W06
	.byte	N08, Fs1
	.byte	W12
	.byte	N02, En1
	.byte	W06
	.byte	BEND, 43
	.byte	N08, Fs1
	.byte	W03
	.byte	BEND, 78
	.byte	W03
	.byte	64
	.byte	W06
	.byte	N03, Cs1
	.byte	W06
	.byte	N06, Fs0
	.byte	W06
	.byte	BEND, 62
	.byte	N08, Fs1
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	N02, En1
	.byte	W06
	.byte	BEND, 82
	.byte	N08, Cs2
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 11
	.byte	W06
	.byte	N02, En1
	.byte	W06
	.byte	N08, Fs1
	.byte	W12
	.byte	MOD, 2
	.byte	N02, En1
	.byte	W06
	.byte	N08, Fs1
	.byte	W12
	.byte	N02, En1
	.byte	W06
	.byte	BEND, 88
	.byte	N08, Fs1
	.byte	W06
	.byte	BEND, 64
	.byte	W06
	.byte	N03, Cs1
	.byte	W06
	.byte	N06, Fs0
	.byte	W06
	.byte	BEND, 62
	.byte	N08, Fs1
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	N02, En1
	.byte	W06
	.byte	BEND, 50
	.byte	N08, Cs1
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 11
	.byte	W06
	.byte	N02, En1
	.byte	W06
	.byte	N08, Fs1
	.byte	W12
	.byte	MOD, 2
	.byte	N02, En1
	.byte	W06
	.byte	N08, Fs1
	.byte	W12
	.byte	N02, En1
	.byte	W06
	.byte	BEND, 43
	.byte	N08, Fs1
	.byte	W03
	.byte	BEND, 78
	.byte	W03
	.byte	64
	.byte	W06
	.byte	N03, Cs1
	.byte	W06
	.byte	N06, Fs0
	.byte	W06
	.byte	BEND, 64
	.byte	N06, En1
	.byte	W06
	.byte	Fs1
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	Fs1
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	Fs1
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	Fs1
	.byte	W12
	.byte	N12, An1
	.byte	W03
	.byte	BEND, 62
	.byte	W02
	.byte	42
	.byte	W03
	.byte	20
	.byte	W04
	.byte	GOTO
	.4byte	mus_encounter_intense_3_B1
	.byte	BEND, 64
	.byte	FINE

mus_encounter_intense_4: @ 0x0889AB81
	.byte	KEYSH, 0
	.byte	VOICE, 56
	.byte	LFOS, 70
	.byte	VOL, 68
	.byte	PAN, 34
	.byte	W18
	.byte	BENDR, 12
	.byte	W06
mus_encounter_intense_4_B1:
	.byte	VOL, 68
	.byte	BEND, 64
	.byte	N36, Gs2, v112
	.byte	W18
	.byte	BEND, 46
	.byte	W02
	.byte	24
	.byte	W04
	.byte	MOD, 16
	.byte	BEND, 0
	.byte	W12
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	W06
	.byte	N09, Cn2
	.byte	W06
	.byte	BEND, 64
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Ds2
	.byte	W12
	.byte	N03, En2
	.byte	W06
	.byte	En2, v072
	.byte	W06
	.byte	N06, Fn2, v112
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	BEND, 0
	.byte	N36, Gs2
	.byte	W24
	.byte	MOD, 16
	.byte	BEND, 64
	.byte	W12
	.byte	MOD, 0
	.byte	W06
	.byte	N09, Cn2
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N06, Ds2
	.byte	W12
	.byte	N03, Fn2
	.byte	W06
	.byte	En2, v092
	.byte	W06
	.byte	N06, Fn2, v112
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	BEND, 64
	.byte	N06, Cn2
	.byte	W06
	.byte	N03, Cn2, v064
	.byte	W06
	.byte	Cn2, v080
	.byte	W06
	.byte	Cn2, v064
	.byte	W06
	.byte	BEND, 48
	.byte	N18, Gs2, v112
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 16
	.byte	W06
	.byte	0
	.byte	W06
	.byte	N03, Fn2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N06, Ds2
	.byte	W12
	.byte	N03, En2
	.byte	W06
	.byte	En2, v072
	.byte	W06
	.byte	N06, Fn2, v112
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	BEND, 64
	.byte	N06
	.byte	W06
	.byte	Gs2
	.byte	W12
	.byte	Gn2
	.byte	W06
	.byte	Gs2
	.byte	W12
	.byte	Gn2
	.byte	W06
	.byte	Gs2
	.byte	W12
	.byte	Gn2
	.byte	W06
	.byte	Gs2
	.byte	W12
	.byte	VOL, 65
	.byte	N06, Gn2
	.byte	W02
	.byte	VOL, 58
	.byte	W03
	.byte	51
	.byte	W01
	.byte	N06, Gs2
	.byte	W02
	.byte	VOL, 47
	.byte	W04
	.byte	40
	.byte	N12, Fn2
	.byte	W02
	.byte	VOL, 25
	.byte	W03
	.byte	1
	.byte	W04
	.byte	BEND, 2
	.byte	W03
	.byte	VOL, 68
	.byte	BEND, 64
	.byte	N36, An2
	.byte	W18
	.byte	BEND, 46
	.byte	W02
	.byte	24
	.byte	W04
	.byte	MOD, 16
	.byte	BEND, 0
	.byte	W12
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	W06
	.byte	N09, Cs2
	.byte	W06
	.byte	BEND, 64
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, En2
	.byte	W12
	.byte	VOL, 68
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v072
	.byte	W06
	.byte	N06, Fs2, v112
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	BEND, 0
	.byte	N36, An2
	.byte	W24
	.byte	MOD, 16
	.byte	BEND, 64
	.byte	W12
	.byte	MOD, 0
	.byte	W06
	.byte	N09, Cs2
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N06, En2
	.byte	W12
	.byte	N03, Fs2
	.byte	W06
	.byte	Fn2, v092
	.byte	W06
	.byte	N06, Fs2, v112
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	BEND, 64
	.byte	N06, Cs2
	.byte	W06
	.byte	N03, Cs2, v064
	.byte	W06
	.byte	Cs2, v080
	.byte	W06
	.byte	Cs2, v064
	.byte	W06
	.byte	BEND, 48
	.byte	N18, An2, v112
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	MOD, 16
	.byte	W06
	.byte	0
	.byte	W06
	.byte	N03, Fs2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	N06, En2
	.byte	W12
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v072
	.byte	W06
	.byte	N06, Fs2, v112
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	BEND, 64
	.byte	N06
	.byte	W06
	.byte	An2
	.byte	W12
	.byte	Gs2
	.byte	W06
	.byte	An2
	.byte	W12
	.byte	Gs2
	.byte	W06
	.byte	An2
	.byte	W12
	.byte	Gs2
	.byte	W06
	.byte	An2
	.byte	W12
	.byte	VOL, 65
	.byte	N06, Gs2
	.byte	W02
	.byte	VOL, 58
	.byte	W03
	.byte	51
	.byte	W01
	.byte	N06, An2
	.byte	W02
	.byte	VOL, 47
	.byte	W04
	.byte	40
	.byte	N12, Fs2
	.byte	W02
	.byte	VOL, 25
	.byte	W03
	.byte	1
	.byte	W04
	.byte	BEND, 2
	.byte	W03
	.byte	GOTO
	.4byte	mus_encounter_intense_4_B1
	.byte	FINE

mus_encounter_intense_5: @ 0x0889ACF6
	.byte	KEYSH, 0
	.byte	VOICE, 83
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	PAN, 2
	.byte	VOL, 53
	.byte	BEND, 64
	.byte	W18
	.byte	BENDR, 12
	.byte	W06
mus_encounter_intense_5_B1:
	.byte	BEND, 64
	.byte	N03, Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Ds3, v096
	.byte	W06
	.byte	Fn3, v040
	.byte	W06
	.byte	Fn3, v112
	.byte	W12
	.byte	Fn3, v088
	.byte	W06
	.byte	Fn3, v040
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Ds3, v096
	.byte	W06
	.byte	Fn3, v044
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Fn3, v076
	.byte	W06
	.byte	Fn3, v044
	.byte	W06
	.byte	N04, Fn3, v112
	.byte	W04
	.byte	N01, Fn3, v084
	.byte	W04
	.byte	N01
	.byte	W04
	.byte	N03, Ds3, v112
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	Fn3, v088
	.byte	W06
	.byte	Fn3, v040
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Ds3, v096
	.byte	W06
	.byte	Fn3, v044
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v056
	.byte	W06
	.byte	Ds3, v100
	.byte	W06
	.byte	Fn3, v044
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Ds3, v096
	.byte	W06
	.byte	Fn3, v040
	.byte	W06
	.byte	Fn3, v112
	.byte	W12
	.byte	Fn3, v088
	.byte	W06
	.byte	Fn3, v040
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Ds3, v096
	.byte	W06
	.byte	Fn3, v044
	.byte	W06
	.byte	Fn3, v112
	.byte	W06
	.byte	Fn3, v052
	.byte	W06
	.byte	Fn3, v076
	.byte	W06
	.byte	Fn3, v044
	.byte	W06
	.byte	N96, Fn5, v092
	.byte	W03
	.byte	BEND, 62
	.byte	W03
	.byte	60
	.byte	W09
	.byte	59
	.byte	W06
	.byte	57
	.byte	W09
	.byte	56
	.byte	W15
	.byte	52
	.byte	W09
	.byte	51
	.byte	W09
	.byte	48
	.byte	W06
	.byte	48
	.byte	W03
	.byte	40
	.byte	W06
	.byte	38
	.byte	W06
	.byte	33
	.byte	W06
	.byte	25
	.byte	W03
	.byte	14
	.byte	W03
	.byte	64
	.byte	N03, Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	En3, v096
	.byte	W06
	.byte	Fs3, v040
	.byte	W06
	.byte	Fs3, v112
	.byte	W12
	.byte	Fs3, v088
	.byte	W06
	.byte	Fs3, v040
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	En3, v096
	.byte	W06
	.byte	Fs3, v044
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	Fs3, v076
	.byte	W06
	.byte	Fs3, v044
	.byte	W06
	.byte	N04, Fs3, v112
	.byte	W04
	.byte	N01, Fs3, v084
	.byte	W04
	.byte	N01
	.byte	W04
	.byte	N03, En3, v112
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	Fs3, v088
	.byte	W06
	.byte	Fs3, v040
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	En3, v096
	.byte	W06
	.byte	Fs3, v044
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v056
	.byte	W06
	.byte	En3, v100
	.byte	W06
	.byte	Fs3, v044
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	En3, v096
	.byte	W06
	.byte	Fs3, v040
	.byte	W06
	.byte	Fs3, v112
	.byte	W12
	.byte	Fs3, v088
	.byte	W06
	.byte	Fs3, v040
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	En3, v096
	.byte	W06
	.byte	Fs3, v044
	.byte	W06
	.byte	Fs3, v112
	.byte	W06
	.byte	Fs3, v052
	.byte	W06
	.byte	Fs3, v076
	.byte	W06
	.byte	Fs3, v044
	.byte	W06
	.byte	N96, Fs5, v092
	.byte	W03
	.byte	BEND, 62
	.byte	W03
	.byte	60
	.byte	W09
	.byte	59
	.byte	W06
	.byte	57
	.byte	W09
	.byte	56
	.byte	W15
	.byte	52
	.byte	W09
	.byte	51
	.byte	W09
	.byte	48
	.byte	W06
	.byte	48
	.byte	W03
	.byte	40
	.byte	W06
	.byte	38
	.byte	W06
	.byte	33
	.byte	W06
	.byte	25
	.byte	W03
	.byte	14
	.byte	W03
	.byte	GOTO
	.4byte	mus_encounter_intense_5_B1
	.byte	BEND, 64
	.byte	FINE

mus_encounter_intense_6: @ 0x0889AE6E
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	PAN, 127
	.byte	VOL, 37
	.byte	BENDR, 12
	.byte	BEND, 66
	.byte	W24
mus_encounter_intense_6_B1:
	.byte	BEND, 66
	.byte	N36, Fn3, v112
	.byte	W18
	.byte	BEND, 46
	.byte	W02
	.byte	24
	.byte	W04
	.byte	MOD, 11
	.byte	BEND, 1
	.byte	W12
	.byte	65
	.byte	W06
	.byte	N09, Gs2
	.byte	W06
	.byte	MOD, 2
	.byte	BEND, 66
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, As2
	.byte	W12
	.byte	N03, Bn2
	.byte	W06
	.byte	Bn2, v072
	.byte	W06
	.byte	N06, Cn3, v112
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	BEND, 0
	.byte	N36, Fn3
	.byte	W24
	.byte	BEND, 66
	.byte	W18
	.byte	N09, Gs2
	.byte	W06
	.byte	BEND, 65
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, As2
	.byte	W12
	.byte	N03, Cn3
	.byte	W06
	.byte	Bn2, v092
	.byte	W06
	.byte	N06, Cn3, v112
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	BEND, 66
	.byte	N06, Fn2
	.byte	W06
	.byte	N03, Fn2, v064
	.byte	W06
	.byte	Fn2, v092
	.byte	W06
	.byte	Fn2, v064
	.byte	W06
	.byte	MOD, 11
	.byte	BEND, 50
	.byte	N18, Fn3, v112
	.byte	W03
	.byte	BEND, 66
	.byte	W15
	.byte	N03, Cn3
	.byte	W06
	.byte	MOD, 2
	.byte	N03, Bn2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	N06, As2
	.byte	W12
	.byte	N03, Bn2
	.byte	W06
	.byte	Bn2, v072
	.byte	W06
	.byte	N06, Cn3, v112
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	BEND, 66
	.byte	N06
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Ds3
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Ds3
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Ds3
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Ds3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N12, Gs2
	.byte	W06
	.byte	BEND, 0
	.byte	W06
	.byte	66
	.byte	N36, Fs3
	.byte	W18
	.byte	BEND, 46
	.byte	W02
	.byte	24
	.byte	W04
	.byte	MOD, 11
	.byte	BEND, 1
	.byte	W12
	.byte	65
	.byte	W06
	.byte	N09, An2
	.byte	W06
	.byte	MOD, 2
	.byte	BEND, 66
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Bn2
	.byte	W12
	.byte	N03, Cn3
	.byte	W06
	.byte	Cn3, v072
	.byte	W06
	.byte	N06, Cs3, v112
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	BEND, 0
	.byte	N36, Fs3
	.byte	W24
	.byte	BEND, 66
	.byte	W18
	.byte	N09, An2
	.byte	W06
	.byte	BEND, 65
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Bn2
	.byte	W12
	.byte	N03, Cs3
	.byte	W06
	.byte	Cn3, v092
	.byte	W06
	.byte	N06, Cs3, v112
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	BEND, 66
	.byte	N06, Fs2
	.byte	W06
	.byte	N03, Fs2, v064
	.byte	W06
	.byte	Fs2, v092
	.byte	W06
	.byte	Fs2, v064
	.byte	W06
	.byte	MOD, 11
	.byte	BEND, 50
	.byte	N18, Fs3, v112
	.byte	W03
	.byte	BEND, 66
	.byte	W15
	.byte	N03, Cs3
	.byte	W06
	.byte	MOD, 2
	.byte	N03, Cn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	N06, Bn2
	.byte	W12
	.byte	N03, Cn3
	.byte	W06
	.byte	Cn3, v072
	.byte	W06
	.byte	N06, Cs3, v112
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	BEND, 66
	.byte	N06
	.byte	W06
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	N12, An2
	.byte	W06
	.byte	BEND, 0
	.byte	W06
	.byte	GOTO
	.4byte	mus_encounter_intense_6_B1
	.byte	FINE

mus_encounter_intense_7: @ 0x0889AFB8
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 76
	.byte	N04, En1, v112
	.byte	N04, Fs2
	.byte	W04
	.byte	En1, v084
	.byte	N04, Fs2, v052
	.byte	W04
	.byte	En1, v084
	.byte	N04, Fs2, v052
	.byte	W04
	.byte	N06, Dn1, v112
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v044
	.byte	W06
mus_encounter_intense_7_B1:
	.byte	N06, Cn1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v044
	.byte	W06
	.byte	Fs2, v112
	.byte	W06
	.byte	Cn1
	.byte	N06, Fs2, v048
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Cn1
	.byte	N06, Fs2, v048
	.byte	W06
	.byte	Cn1, v072
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	PEND
mus_encounter_intense_7_000:
	.byte	N06, Cn1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v044
	.byte	W06
	.byte	Fs2, v112
	.byte	W06
	.byte	Cn1
	.byte	N06, Fs2, v048
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	PEND
mus_encounter_intense_7_001:
	.byte	N06, Cn1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Fs2, v048
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2, v044
	.byte	W06
	.byte	Fs2, v112
	.byte	W06
	.byte	Cn1
	.byte	N06, Fs2, v048
	.byte	W06
	.byte	Cn1, v084
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	En1, v112
	.byte	N06, Fs2
	.byte	W06
	.byte	Cn1
	.byte	N06, Fs2, v048
	.byte	W06
	.byte	Dn1, v120
	.byte	N06, Fs2, v076
	.byte	W06
	.byte	Fs2, v044
	.byte	W06
	.byte	PEND
mus_encounter_intense_7_002:
	.byte	N06, Cn1, v112
	.byte	W06
	.byte	Dn1
	.byte	N18, An2
	.byte	W12
	.byte	N06, Cn1
	.byte	W06
	.byte	Dn1
	.byte	N18, An2, v080
	.byte	W12
	.byte	N06, Cn1, v112
	.byte	W06
	.byte	Dn1
	.byte	N18, An2
	.byte	W12
	.byte	N06, Cn1
	.byte	W06
	.byte	Dn1
	.byte	N12, An2, v080
	.byte	W06
	.byte	N06, Cn1
	.byte	W06
	.byte	Fs1, v112
	.byte	N24, An2
	.byte	W06
	.byte	N06, Fs1, v080
	.byte	W06
	.byte	N12, As1, v112
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_intense_7_B1
	.byte	PATT
	.4byte	mus_encounter_intense_7_000
	.byte	PATT
	.4byte	mus_encounter_intense_7_001
	.byte	PATT
	.4byte	mus_encounter_intense_7_002
	.byte	GOTO
	.4byte	mus_encounter_intense_7_B1
	.byte	FINE

mus_encounter_intense_8: @ 0x0889B0FE
	.byte	KEYSH, 0
	.byte	VOICE, 29
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	PAN, 64
	.byte	VOL, 70
	.byte	W24
mus_encounter_intense_8_B1:
	.byte	BEND, 64
	.byte	N36, Fn2, v112
	.byte	W18
	.byte	BEND, 46
	.byte	W02
	.byte	24
	.byte	W04
	.byte	MOD, 11
	.byte	BEND, 1
	.byte	W12
	.byte	64
	.byte	W06
	.byte	N09, Gs1
	.byte	W06
	.byte	MOD, 2
	.byte	BEND, 64
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, As1
	.byte	W12
	.byte	N03, Bn1
	.byte	W06
	.byte	Bn1, v072
	.byte	W06
	.byte	N06, Cn2, v112
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	BEND, 0
	.byte	N36, Fn2
	.byte	W24
	.byte	MOD, 11
	.byte	BEND, 64
	.byte	W18
	.byte	N09, Gs1
	.byte	W06
	.byte	MOD, 2
	.byte	BEND, 64
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, As1
	.byte	W12
	.byte	N03, Cn2
	.byte	W06
	.byte	Bn1, v092
	.byte	W06
	.byte	N06, Cn2, v112
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	BEND, 64
	.byte	N06, Fn1
	.byte	W06
	.byte	N03, Fn1, v064
	.byte	W06
	.byte	Fn1, v092
	.byte	W06
	.byte	Fn1, v064
	.byte	W06
	.byte	MOD, 11
	.byte	BEND, 50
	.byte	N18, Fn2, v112
	.byte	W03
	.byte	BEND, 64
	.byte	W15
	.byte	N03, Cn2
	.byte	W06
	.byte	MOD, 2
	.byte	N03, Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	N06, As1
	.byte	W12
	.byte	N03, Bn1
	.byte	W06
	.byte	Bn1, v072
	.byte	W06
	.byte	N06, Cn2, v112
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	BEND, 64
	.byte	N06
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Ds2
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Ds2
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Ds2
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Ds2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N12, Gs1
	.byte	W06
	.byte	BEND, 0
	.byte	W06
	.byte	64
	.byte	N36, Fs2
	.byte	W18
	.byte	BEND, 46
	.byte	W02
	.byte	24
	.byte	W04
	.byte	MOD, 11
	.byte	BEND, 1
	.byte	W12
	.byte	64
	.byte	W06
	.byte	N09, An1
	.byte	W06
	.byte	MOD, 2
	.byte	BEND, 64
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Bn1
	.byte	W12
	.byte	N03, Cn2
	.byte	W06
	.byte	Cn2, v072
	.byte	W06
	.byte	N06, Cs2, v112
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	BEND, 0
	.byte	N36, Fs2
	.byte	W24
	.byte	MOD, 11
	.byte	BEND, 64
	.byte	W18
	.byte	N09, An1
	.byte	W06
	.byte	MOD, 2
	.byte	BEND, 64
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Bn1
	.byte	W12
	.byte	N03, Cs2
	.byte	W06
	.byte	Cn2, v092
	.byte	W06
	.byte	N06, Cs2, v112
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	BEND, 64
	.byte	N06, Fs1
	.byte	W06
	.byte	N03, Fs1, v064
	.byte	W06
	.byte	Fs1, v092
	.byte	W06
	.byte	Fs1, v064
	.byte	W06
	.byte	MOD, 11
	.byte	BEND, 50
	.byte	N18, Fs2, v112
	.byte	W03
	.byte	BEND, 64
	.byte	W15
	.byte	N03, Cs2
	.byte	W06
	.byte	MOD, 2
	.byte	N03, Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	N06, Bn1
	.byte	W12
	.byte	N03, Cn2
	.byte	W06
	.byte	Cn2, v072
	.byte	W06
	.byte	N06, Cs2, v112
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	BEND, 64
	.byte	N06
	.byte	W06
	.byte	Fs2
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	Fs2
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	Fs2
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	Fs2
	.byte	W12
	.byte	En2
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	N12, An1
	.byte	W06
	.byte	BEND, 0
	.byte	W06
	.byte	GOTO
	.4byte	mus_encounter_intense_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_encounter_intense
mus_encounter_intense: @ 0x0889B250
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_encounter_intense  @ tone
	.4byte 0x0889A94C, 0x0889A9BE, 0x0889A9E4, 0x0889AB81, 0x0889ACF6, 0x0889AE6E, 0x0889AFB8, 0x0889B0FE  @ parts
