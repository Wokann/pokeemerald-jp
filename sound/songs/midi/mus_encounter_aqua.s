.include "sound/MPlayDef.s"

	.section .rodata

mus_encounter_aqua_1: @ 0x0889D690
	.byte	KEYSH, 0
	.byte	TEMPO, 70
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	PAN, 127
	.byte	VOL, 46
	.byte	W12
mus_encounter_aqua_1_000:
	.byte	N03, En4, v112
	.byte	W06
	.byte	En4, v064
	.byte	W18
	.byte	En4, v112
	.byte	W06
	.byte	En4, v064
	.byte	W18
	.byte	En4, v112
	.byte	W06
	.byte	En4, v064
	.byte	W18
	.byte	En4, v112
	.byte	W06
	.byte	En4, v064
	.byte	W18
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
mus_encounter_aqua_1_B1:
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	PATT
	.4byte	mus_encounter_aqua_1_000
	.byte	GOTO
	.4byte	mus_encounter_aqua_1_B1
	.byte	FINE

mus_encounter_aqua_2: @ 0x0889D712
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	PAN, 127
	.byte	VOL, 43
	.byte	W12
mus_encounter_aqua_2_000:
	.byte	W12
	.byte	N12, Gn4, v100
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	PEND
	.byte	VOL, 10
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	VOL, 21
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	VOL, 32
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	VOL, 43
	.byte	W12
	.byte	N12
	.byte	W12
mus_encounter_aqua_2_B1:
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	PATT
	.4byte	mus_encounter_aqua_2_000
	.byte	GOTO
	.4byte	mus_encounter_aqua_2_B1
	.byte	FINE

mus_encounter_aqua_3: @ 0x0889D793
	.byte	KEYSH, 0
	.byte	VOICE, 36
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 86
	.byte	PAN, 64
	.byte	BEND, 65
	.byte	W03
	.byte	64
	.byte	W09
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N06
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N06
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, An1, v124
	.byte	W06
	.byte	BEND, 67
	.byte	W06
	.byte	64
	.byte	N06, Fn0, v112
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Bn0
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Gs0
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	En0
	.byte	W06
	.byte	Fn0
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Cn2
	.byte	W06
mus_encounter_aqua_3_B1:
	.byte	PAN, 68
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
mus_encounter_aqua_3_000:
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	PEND
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Cs1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Cs1
	.byte	W06
	.byte	Fs0
	.byte	W06
	.byte	Gn0, v096
	.byte	W06
	.byte	As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Ds1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	As0
	.byte	W06
	.byte	N12, Cn1
	.byte	W12
	.byte	N06, An1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	Fn0
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	PAN, 64
	.byte	N06, As0
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, Gs1, v112
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Cs1
	.byte	W06
	.byte	Ds0
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Ds1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Ds1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Cs1, v112
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	Fs0
	.byte	W06
	.byte	Gn0
	.byte	W06
	.byte	Ds0
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Cs1, v112
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	Gs0
	.byte	W06
	.byte	As0
	.byte	W06
	.byte	Cs0
	.byte	W06
	.byte	Dn0
	.byte	W06
	.byte	Gn0
	.byte	W06
	.byte	Gs0
	.byte	W06
	.byte	PATT
	.4byte	mus_encounter_aqua_3_000
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W18
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, As0, v112
	.byte	W06
	.byte	As1
	.byte	W12
	.byte	N03, As0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W18
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Ds1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	Ds1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Cs1, v112
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	Gn0
	.byte	W06
	.byte	As0
	.byte	W06
	.byte	Ds0
	.byte	W06
	.byte	Ds1
	.byte	W12
	.byte	N03, Ds0, v096
	.byte	W06
	.byte	N06, Ds0, v112
	.byte	W06
	.byte	An0
	.byte	W06
	.byte	As0
	.byte	W06
	.byte	Ds1
	.byte	W06
	.byte	GOTO
	.4byte	mus_encounter_aqua_3_B1
	.byte	FINE

mus_encounter_aqua_4: @ 0x0889D9F1
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	VOL, 65
	.byte	PAN, 64
	.byte	W12
	.byte	W96
	.byte	W96
mus_encounter_aqua_4_B1:
	.byte	VOICE, 1
	.byte	PAN, 31
	.byte	VOL, 35
	.byte	N03, As4, v112
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Cn4
	.byte	W03
	.byte	Cs4
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	N12, Gs4
	.byte	W12
mus_encounter_aqua_4_000:
	.byte	N03, As4, v112
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Cn4
	.byte	W03
	.byte	Cs4
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	N12, Gs4
	.byte	W12
	.byte	PEND
mus_encounter_aqua_4_001:
	.byte	N03, As4, v112
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Ds3
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	An3
	.byte	W03
	.byte	As3
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	N12, Gs4
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_aqua_4_001
	.byte	PATT
	.4byte	mus_encounter_aqua_4_000
	.byte	PATT
	.4byte	mus_encounter_aqua_4_000
	.byte	VOICE, 56
	.byte	VOL, 57
	.byte	N03, Fn4, v112
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cs4
	.byte	W06
	.byte	N03, Fn4
	.byte	W06
	.byte	VOL, 62
	.byte	N03, Gn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Ds4
	.byte	W06
	.byte	N03, Gn4
	.byte	W06
	.byte	VOL, 63
	.byte	N03, Gs4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Fn4
	.byte	W06
	.byte	N03, Gs4
	.byte	W06
	.byte	VOL, 75
	.byte	N03, An4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, An4
	.byte	W06
	.byte	VOICE, 56
	.byte	VOL, 58
	.byte	PAN, 64
	.byte	N06, Fn5
	.byte	W06
	.byte	N03, En5, v068
	.byte	W03
	.byte	Ds5
	.byte	W03
	.byte	Fn4, v112
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	VOICE, 1
	.byte	PAN, 76
	.byte	VOL, 54
	.byte	N06
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	N12, Cs4
	.byte	W06
	.byte	W06
	.byte	N06, Fn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Ds4
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	VOICE, 1
	.byte	N30, Gn4
	.byte	W66
	.byte	N06, Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	W03
	.byte	N03, As4
	.byte	W09
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, As4
	.byte	W09
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, As4
	.byte	W09
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, As4
	.byte	W09
	.byte	N06, Cs5
	.byte	W09
	.byte	N03, As4
	.byte	W09
	.byte	N06, Cs5
	.byte	W12
	.byte	Ds5
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	As4
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	Fn4
	.byte	W30
	.byte	N03
	.byte	W03
	.byte	As4, v080
	.byte	W03
	.byte	Cs5, v088
	.byte	W03
	.byte	Ds5, v100
	.byte	W03
	.byte	As4, v112
	.byte	W03
	.byte	Cs5, v076
	.byte	W03
	.byte	Ds5, v088
	.byte	W03
	.byte	Fn5, v096
	.byte	W03
	.byte	N06, Ds5, v112
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	W03
	.byte	N03, Gn4
	.byte	W09
	.byte	N06, Gs4
	.byte	W09
	.byte	N03, Gn4
	.byte	W09
	.byte	N06, Gs4
	.byte	W09
	.byte	N03, Gn4
	.byte	W09
	.byte	N06, Gs4
	.byte	W09
	.byte	N03, Gn4
	.byte	W09
	.byte	N06, Gs4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	N48, Gn4
	.byte	W96
	.byte	GOTO
	.4byte	mus_encounter_aqua_4_B1
	.byte	FINE

mus_encounter_aqua_5: @ 0x0889DBBA
	.byte	KEYSH, 0
	.byte	VOICE, 56
	.byte	LFOS, 44
	.byte	PAN, 44
	.byte	VOL, 60
	.byte	N03, Cn3, v112
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Fn3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	VOICE, 56
	.byte	N03, Cn4
	.byte	W03
	.byte	Ds4
	.byte	W03
	.byte	N06, As3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N06, Gs3
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N12, Gn3
	.byte	W06
	.byte	N03, As3
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N06, En3
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N06, Ds3
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	N06, Ds3
	.byte	W06
	.byte	N48, Fn3
	.byte	W48
	.byte	N03, Cn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Bn3
	.byte	W06
	.byte	N03, Cn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cn4
	.byte	W06
	.byte	N03, Ds4
	.byte	W06
mus_encounter_aqua_5_B1:
	.byte	VOICE, 1
	.byte	PAN, 26
	.byte	VOL, 27
	.byte	N03, As3, v112
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	En2
	.byte	W03
	.byte	Fn2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, Fn2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
mus_encounter_aqua_5_000:
	.byte	N03, As3, v112
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An2
	.byte	W03
	.byte	As2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, As2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
	.byte	PEND
	.byte	N03, As3
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Ds2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Dn2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, Ds2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
	.byte	PATT
	.4byte	mus_encounter_aqua_5_000
	.byte	N03, As3, v112
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	En2
	.byte	W03
	.byte	Fn2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, Fn2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
	.byte	PATT
	.4byte	mus_encounter_aqua_5_000
	.byte	VOICE, 56
	.byte	VOL, 46
	.byte	N03, Cs3, v112
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, As2
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	VOL, 54
	.byte	N03, Ds3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cn3
	.byte	W06
	.byte	N03, Ds3
	.byte	W06
	.byte	VOL, 60
	.byte	N03, Fn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cs3
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	VOL, 67
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Ds3
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	VOL, 43
	.byte	PAN, 45
	.byte	N06
	.byte	W06
	.byte	N03, En3, v064
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	An2, v112
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 1
	.byte	VOL, 39
	.byte	N06, Fn3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	N30, As3
	.byte	W66
	.byte	N06, Cs4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	An4
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W24
	.byte	Fn4
	.byte	W12
	.byte	As4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	As3
	.byte	W30
	.byte	W48
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fs4
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N48, Ds4
	.byte	W96
	.byte	GOTO
	.4byte	mus_encounter_aqua_5_B1
	.byte	FINE

mus_encounter_aqua_6: @ 0x0889DDA4
	.byte	KEYSH, 0
	.byte	VOICE, 56
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 71
	.byte	N06, Fn3, v112
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	An4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	N12, Gn4
	.byte	W24
	.byte	N06, Fs4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	N03, Cs4
	.byte	W06
	.byte	N06, Ds4
	.byte	W06
	.byte	N48, Fn4
	.byte	W48
	.byte	N03, Gn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Fn4
	.byte	W06
	.byte	N03, Gn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, An4
	.byte	W06
mus_encounter_aqua_6_B1:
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
	.byte	GOTO
	.4byte	mus_encounter_aqua_6_B1
	.byte	FINE

mus_encounter_aqua_7: @ 0x0889DDF8
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	PAN, 64
	.byte	VOL, 33
	.byte	BENDR, 12
	.byte	W12
	.byte	W06
	.byte	N06, Fn5, v112
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	N03, Fn5
	.byte	W06
	.byte	N06, Ds5
	.byte	W06
	.byte	N03, Fn5
	.byte	W06
	.byte	N06, Dn5
	.byte	W06
	.byte	N03, Fn5
	.byte	W06
	.byte	N06, Cs5
	.byte	W06
	.byte	N03, Fn5
	.byte	W06
	.byte	N06, Cn5
	.byte	W06
	.byte	N03, Fn5
	.byte	W06
	.byte	N06, Bn4
	.byte	W06
	.byte	N03, Fn5
	.byte	W06
	.byte	N06, As3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	N03, Ds4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cn4
	.byte	W06
	.byte	N03, Ds4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, En4
	.byte	W06
	.byte	N03, Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Fn4
	.byte	W06
	.byte	N03, Gn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, An4
	.byte	W06
mus_encounter_aqua_7_B1:
	.byte	VOICE, 85
	.byte	PAN, 127
	.byte	VOL, 39
	.byte	N06, Fn4, v112
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, En4
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N03, Cs4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	W06
	.byte	N03, As2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Cs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Cn4
	.byte	W06
mus_encounter_aqua_7_000:
	.byte	N78, As3, v112
	.byte	W24
	.byte	MOD, 2
	.byte	W48
	.byte	0
	.byte	W18
	.byte	N06, Gn3
	.byte	W06
	.byte	PEND
	.byte	VOICE, 80
	.byte	PAN, 64
	.byte	VOL, 44
	.byte	N06, Ds4
	.byte	W06
	.byte	N03, Ds3
	.byte	W06
	.byte	N06, Dn4
	.byte	W06
	.byte	N03, Ds3
	.byte	W06
	.byte	N06, Cs4
	.byte	W06
	.byte	N03, Ds3
	.byte	N06, Cn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cn4
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	Cn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	VOICE, 85
	.byte	VOL, 39
	.byte	N06, Fn4
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, En4
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Cn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N03, Cs4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Cs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Cn4
	.byte	W06
	.byte	PATT
	.4byte	mus_encounter_aqua_7_000
	.byte	PAN, 2
	.byte	N06, Ds4, v112
	.byte	W06
	.byte	N03, Dn4, v072
	.byte	W03
	.byte	Cs4
	.byte	W03
	.byte	Cn4, v064
	.byte	W03
	.byte	Bn3
	.byte	W03
	.byte	Cn3, v112
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 80
	.byte	PAN, 2
	.byte	VOL, 39
	.byte	N03, As3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	En2
	.byte	W03
	.byte	Fn2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, Fn2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
mus_encounter_aqua_7_001:
	.byte	N03, As3, v112
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An2
	.byte	W03
	.byte	As2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, As2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
	.byte	PEND
mus_encounter_aqua_7_002:
	.byte	N03, As3, v112
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Ds2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Dn2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, Ds2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_aqua_7_001
	.byte	N03, As3, v112
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn2
	.byte	W12
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	En2
	.byte	W03
	.byte	Fn2
	.byte	W03
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, Fn2
	.byte	W06
	.byte	N12, Gs3
	.byte	W12
	.byte	PATT
	.4byte	mus_encounter_aqua_7_001
	.byte	PATT
	.4byte	mus_encounter_aqua_7_002
	.byte	PATT
	.4byte	mus_encounter_aqua_7_001
	.byte	GOTO
	.4byte	mus_encounter_aqua_7_B1
	.byte	FINE

mus_encounter_aqua_8: @ 0x0889DFE7
	.byte	KEYSH, 0
	.byte	VOICE, 86
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	PAN, 64
	.byte	VOL, 41
	.byte	BENDR, 12
	.byte	W12
	.byte	W06
	.byte	N06, Fn3, v112
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Cs3
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Cn3
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, As2
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Gs2
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Gn2
	.byte	W06
	.byte	N03, Fn3
	.byte	W06
	.byte	N06, Fn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	N03, Cn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, As2
	.byte	W06
	.byte	N03, Cn3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cn3
	.byte	W06
	.byte	N03, Ds3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Fn3
	.byte	W06
	.byte	N03, Gn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Gn3
	.byte	W06
	.byte	N03, An3
	.byte	W06
mus_encounter_aqua_8_B1:
	.byte	VOICE, 86
	.byte	PAN, 64
	.byte	VOL, 49
	.byte	N03, As4, v112
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Fn4
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	Ds4
	.byte	W06
	.byte	Fn4
	.byte	W12
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	N72, Gn4
	.byte	W06
	.byte	VOL, 43
	.byte	W02
	.byte	34
	.byte	W04
	.byte	29
	.byte	W02
	.byte	27
	.byte	W03
	.byte	23
	.byte	W03
	.byte	18
	.byte	W04
	.byte	MOD, 2
	.byte	W15
	.byte	VOL, 29
	.byte	W03
	.byte	29
	.byte	W03
	.byte	32
	.byte	W03
	.byte	35
	.byte	W03
	.byte	38
	.byte	W03
	.byte	43
	.byte	W03
	.byte	50
	.byte	W03
	.byte	56
	.byte	W03
	.byte	59
	.byte	W03
	.byte	63
	.byte	W03
	.byte	71
	.byte	W03
	.byte	50
	.byte	MOD, 0
	.byte	N06, Gs4
	.byte	W12
	.byte	Dn4
	.byte	W06
	.byte	N03, Ds4
	.byte	W06
	.byte	N06, Gn4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	PAN, 2
	.byte	N06, Gn4, v080
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	PAN, 127
	.byte	N06, Gn4, v064
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	PAN, 2
	.byte	N06, Gn4, v048
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	VOICE, 82
	.byte	PAN, 64
	.byte	VOL, 49
	.byte	N06, As4, v112
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N06, Gs4
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N06, Fn4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	N03, Gs4
	.byte	W12
	.byte	N06, As4
	.byte	W12
	.byte	Gs4
	.byte	W06
	.byte	As4
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	As4
	.byte	W12
	.byte	Ds5
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	N78, Ds5
	.byte	W06
	.byte	VOL, 43
	.byte	W02
	.byte	34
	.byte	W04
	.byte	29
	.byte	W02
	.byte	27
	.byte	W03
	.byte	23
	.byte	W03
	.byte	18
	.byte	W04
	.byte	MOD, 2
	.byte	W15
	.byte	VOL, 29
	.byte	W03
	.byte	29
	.byte	W03
	.byte	32
	.byte	W03
	.byte	35
	.byte	W03
	.byte	38
	.byte	W03
	.byte	43
	.byte	W03
	.byte	50
	.byte	W03
	.byte	56
	.byte	W03
	.byte	59
	.byte	W03
	.byte	63
	.byte	W03
	.byte	71
	.byte	W03
	.byte	48
	.byte	MOD, 0
	.byte	W18
	.byte	N06, Cs5
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Cn5
	.byte	W06
	.byte	N03, Bn4, v072
	.byte	W03
	.byte	As4
	.byte	W03
	.byte	An4, v064
	.byte	W03
	.byte	Gs4
	.byte	W03
	.byte	An4, v112
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	VOICE, 81
	.byte	PAN, 127
	.byte	VOL, 40
	.byte	N03, As4
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Cn4
	.byte	W03
	.byte	Cs4
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	N12, Gs4
	.byte	W12
mus_encounter_aqua_8_000:
	.byte	N03, As4, v112
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Cn4
	.byte	W03
	.byte	Cs4
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	N12, Gs4
	.byte	W12
	.byte	PEND
mus_encounter_aqua_8_001:
	.byte	N03, As4, v112
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Ds3
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	An3
	.byte	W03
	.byte	As3
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	N03, Cs3
	.byte	W06
	.byte	N12, Gs4
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_aqua_8_001
	.byte	PATT
	.4byte	mus_encounter_aqua_8_000
	.byte	PATT
	.4byte	mus_encounter_aqua_8_000
	.byte	PATT
	.4byte	mus_encounter_aqua_8_001
	.byte	PATT
	.4byte	mus_encounter_aqua_8_001
	.byte	GOTO
	.4byte	mus_encounter_aqua_8_B1
	.byte	FINE

mus_encounter_aqua_9: @ 0x0889E206
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 67
	.byte	W12
	.byte	N06, Cn1, v112
	.byte	W18
	.byte	Cn1, v088
	.byte	W06
	.byte	Cn1, v112
	.byte	W24
	.byte	N06
	.byte	W18
	.byte	Cn1, v088
	.byte	W06
	.byte	Cn1, v112
	.byte	W12
	.byte	Dn1
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Dn1, v048
	.byte	W12
	.byte	Dn1, v064
	.byte	W06
	.byte	Cn1, v112
	.byte	W06
	.byte	Dn1, v076
	.byte	W12
	.byte	Dn1, v112
	.byte	W06
	.byte	Cn1, v108
	.byte	W06
	.byte	Dn1
	.byte	W12
	.byte	Dn1, v096
	.byte	W06
	.byte	N03, Dn1, v100
	.byte	W03
	.byte	Dn1, v080
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, Dn1, v120
	.byte	W06
	.byte	Dn1, v112
	.byte	W06
mus_encounter_aqua_9_B1:
	.byte	N06, Cn1, v112
	.byte	W18
	.byte	Cn1, v088
	.byte	W06
	.byte	Cn1, v112
	.byte	W24
	.byte	N06
	.byte	W18
	.byte	Cn1, v088
	.byte	W06
	.byte	Cn1, v112
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	N06, Cn1, v112
	.byte	W18
	.byte	Cn1, v088
	.byte	W12
	.byte	Cn1, v112
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W18
	.byte	Cn1, v088
	.byte	W06
	.byte	Cn1, v112
	.byte	W24
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	N06, Cn1, v112
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn1, v088
	.byte	N06, Dn1, v112
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn1
	.byte	N06, En1
	.byte	W12
	.byte	Dn1
	.byte	W06
	.byte	Cn1, v088
	.byte	N06, Dn1, v112
	.byte	W06
	.byte	Cn1
	.byte	N06, En1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	PATT
	.4byte	mus_encounter_aqua_9_B1
	.byte	GOTO
	.4byte	mus_encounter_aqua_9_B1
	.byte	FINE

mus_encounter_aqua_10: @ 0x0889E2EA
	.byte	KEYSH, 0
	.byte	VOICE, 83
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	PAN, 64
	.byte	VOL, 31
	.byte	BENDR, 12
	.byte	BEND, 65
	.byte	W12
	.byte	W96
	.byte	W96
mus_encounter_aqua_10_B1:
	.byte	W96
	.byte	VOICE, 83
	.byte	W06
	.byte	N03, An3, v112
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	N72, Gn4
	.byte	W24
	.byte	MOD, 2
	.byte	W48
	.byte	0
	.byte	N06, Gs4
	.byte	W12
	.byte	Dn4
	.byte	W06
	.byte	N03, Ds4
	.byte	W06
	.byte	N06, Gn4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Gn4, v088
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Gn4, v080
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Gn4, v056
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	VOICE, 84
	.byte	N06, As4, v112
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N06, Gs4
	.byte	W06
	.byte	N03, As3
	.byte	W06
	.byte	N06, Fn4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	N03, Gs4
	.byte	W12
	.byte	N06, As4
	.byte	W12
	.byte	Gs4
	.byte	W06
	.byte	As4
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W12
	.byte	Fn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	As4
	.byte	W12
	.byte	Ds5
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	N78, Ds5
	.byte	W24
	.byte	MOD, 2
	.byte	W48
	.byte	0
	.byte	W18
	.byte	N06, Cs5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	N03, Bn4, v072
	.byte	W03
	.byte	As4
	.byte	W03
	.byte	An4, v064
	.byte	W03
	.byte	Gs4
	.byte	W03
	.byte	An4, v112
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	VOICE, 87
	.byte	VOL, 27
	.byte	N06, Fn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	N12, Cs3
	.byte	W06
	.byte	W06
	.byte	N06, Fn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	As2
	.byte	W12
	.byte	An2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs3
	.byte	W12
	.byte	As2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Ds3
	.byte	W12
	.byte	Cs3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N30, Gn3
	.byte	W66
	.byte	N06, Fn3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	W03
	.byte	N03, As3
	.byte	W09
	.byte	N06, Cs4
	.byte	W09
	.byte	N03, As3
	.byte	W09
	.byte	N06, Cs4
	.byte	W09
	.byte	N03, As3
	.byte	W09
	.byte	N06, Cs4
	.byte	W09
	.byte	N03, As3
	.byte	W09
	.byte	N06, Cs4
	.byte	W09
	.byte	N03, As3
	.byte	W09
	.byte	N06, Cs4
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	Cs4
	.byte	W06
	.byte	Fn3
	.byte	W30
	.byte	N03
	.byte	W03
	.byte	As3, v080
	.byte	W03
	.byte	Cs4, v088
	.byte	W03
	.byte	Ds4, v100
	.byte	W03
	.byte	As3, v112
	.byte	W03
	.byte	Cs4, v076
	.byte	W03
	.byte	Ds4, v088
	.byte	W03
	.byte	Fn4, v096
	.byte	W03
	.byte	N06, Ds4, v112
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	W03
	.byte	N03, Gn3
	.byte	W09
	.byte	N06, Gs3
	.byte	W09
	.byte	N03, Gn3
	.byte	W09
	.byte	N06, Gs3
	.byte	W09
	.byte	N03, Gn3
	.byte	W09
	.byte	N06, Gs3
	.byte	W09
	.byte	N03, Gn3
	.byte	W09
	.byte	N06, Gs3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	N24, Gn3
	.byte	W24
	.byte	N03, Fs3, v064
	.byte	W03
	.byte	Fn3
	.byte	W03
	.byte	En3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Dn3
	.byte	W03
	.byte	Cs3
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	Bn2
	.byte	W48
	.byte	W03
	.byte	GOTO
	.4byte	mus_encounter_aqua_10_B1
	.byte	FINE

	.align 2, 0
	.globl mus_encounter_aqua
mus_encounter_aqua: @ 0x0889E4A0
	.byte 0x0A, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_encounter_aqua  @ tone
	.4byte 0x0889D690, 0x0889D712, 0x0889D793, 0x0889D9F1, 0x0889DBBA, 0x0889DDA4, 0x0889DDF8, 0x0889DFE7, 0x0889E206, 0x0889E2EA  @ parts
