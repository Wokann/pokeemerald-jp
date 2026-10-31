.include "sound/MPlayDef.s"

	.section .rodata

mus_encounter_hiker_1: @ 0x088B57CC
	.byte	KEYSH, 0
	.byte	TEMPO, 64
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	PAN, 68
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 38
	.byte	N04, Fs5, v112
	.byte	W16
	.byte	Dn5
	.byte	W04
	.byte	Bn4
	.byte	W04
	.byte	N48, An4
	.byte	W48
	.byte	N16, Gn4
	.byte	W16
	.byte	N08, Fs4
	.byte	W08
mus_encounter_hiker_1_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_encounter_hiker_1_B1
	.byte	FINE

mus_encounter_hiker_2: @ 0x088B57FB
	.byte	KEYSH, 0
	.byte	VOICE, 60
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 62
	.byte	N04, Fs4, v112
	.byte	W16
	.byte	Dn4
	.byte	W04
	.byte	Bn3
	.byte	W04
	.byte	N48, An3
	.byte	W24
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N16, Gn3
	.byte	W16
	.byte	N08, Fs3
	.byte	W08
mus_encounter_hiker_2_B1:
	.byte	N08, Dn4, v096
	.byte	W08
	.byte	N04, Cs4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Fs4
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	N48, An3
	.byte	W24
	.byte	MOD, 7
	.byte	VOL, 58
	.byte	W04
	.byte	50
	.byte	W04
	.byte	43
	.byte	W04
	.byte	33
	.byte	W04
	.byte	31
	.byte	W04
	.byte	26
	.byte	W04
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N08, Fs3
	.byte	W08
	.byte	N04, Fn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	An3
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	N24, Dn3
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N04, Fs3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Fn3
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	N16, An3
	.byte	W16
	.byte	N04, Gs3
	.byte	W04
	.byte	Gn3
	.byte	W04
	.byte	N24, Fs3
	.byte	W24
	.byte	N72, Gn3
	.byte	W24
	.byte	VOL, 62
	.byte	MOD, 8
	.byte	W08
	.byte	VOL, 60
	.byte	W04
	.byte	58
	.byte	W04
	.byte	55
	.byte	W04
	.byte	53
	.byte	W04
	.byte	52
	.byte	W04
	.byte	50
	.byte	W04
	.byte	46
	.byte	W04
	.byte	41
	.byte	W04
	.byte	40
	.byte	W04
	.byte	36
	.byte	W04
	.byte	63
	.byte	MOD, 0
	.byte	W24
	.byte	N08, En4
	.byte	W08
	.byte	N04, Ds4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Gn4
	.byte	W16
	.byte	En4
	.byte	W08
	.byte	N48, Bn3
	.byte	W24
	.byte	VOL, 62
	.byte	W04
	.byte	60
	.byte	W04
	.byte	57
	.byte	W04
	.byte	47
	.byte	W04
	.byte	41
	.byte	W04
	.byte	38
	.byte	W04
	.byte	63
	.byte	N08, Cs4
	.byte	W08
	.byte	N04, Cn4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	En4
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N32, Bn4, v072
	.byte	W32
	.byte	N08, As4, v068
	.byte	W08
	.byte	N04, An4
	.byte	W08
	.byte	N08, An3, v096
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08, Gs3
	.byte	W16
	.byte	N04, An3
	.byte	W08
	.byte	N08, Bn3
	.byte	W16
	.byte	N04, Cs4
	.byte	W08
	.byte	N08, Dn4
	.byte	W16
	.byte	N04, En4
	.byte	W08
	.byte	N72, Fs4
	.byte	W24
	.byte	VOL, 62
	.byte	MOD, 5
	.byte	W04
	.byte	VOL, 60
	.byte	W04
	.byte	55
	.byte	W04
	.byte	52
	.byte	W04
	.byte	50
	.byte	W04
	.byte	46
	.byte	W04
	.byte	43
	.byte	W08
	.byte	40
	.byte	W04
	.byte	38
	.byte	W04
	.byte	36
	.byte	W04
	.byte	33
	.byte	W04
	.byte	63
	.byte	MOD, 0
	.byte	W24
	.byte	GOTO
	.4byte	mus_encounter_hiker_2_B1
	.byte	FINE

mus_encounter_hiker_3: @ 0x088B58F8
	.byte	KEYSH, 0
	.byte	VOICE, 58
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 76
	.byte	N04, An1, v112
	.byte	W16
	.byte	Fs1
	.byte	W04
	.byte	Dn1
	.byte	W04
	.byte	N48, An0
	.byte	W24
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N16, Cs1
	.byte	W24
mus_encounter_hiker_3_B1:
	.byte	N08, Dn1, v112
	.byte	W48
	.byte	An0
	.byte	W48
mus_encounter_hiker_3_000:
	.byte	N08, Dn1, v112
	.byte	W24
	.byte	An0
	.byte	W24
	.byte	Dn1
	.byte	W08
	.byte	N04, Cs1, v072
	.byte	W04
	.byte	Cn1
	.byte	W04
	.byte	Bn0
	.byte	W04
	.byte	As0
	.byte	W04
	.byte	N24, An0, v112
	.byte	W16
	.byte	BEND, 84
	.byte	W08
	.byte	PEND
	.byte	64
	.byte	N08, Dn1
	.byte	W48
	.byte	An0
	.byte	W48
mus_encounter_hiker_3_001:
	.byte	N08, En1, v112
	.byte	W24
	.byte	Bn0
	.byte	W24
	.byte	En1
	.byte	W08
	.byte	N04, Ds1, v072
	.byte	W04
	.byte	Dn1
	.byte	W04
	.byte	Cs1
	.byte	W04
	.byte	Cn1
	.byte	W04
	.byte	N24, Bn0, v112
	.byte	W16
	.byte	BEND, 84
	.byte	W08
	.byte	PEND
	.byte	64
	.byte	N08, En1
	.byte	W48
	.byte	Bn0
	.byte	W48
	.byte	PATT
	.4byte	mus_encounter_hiker_3_001
	.byte	BEND, 64
	.byte	N08, An0, v112
	.byte	W48
	.byte	En0
	.byte	W48
	.byte	PATT
	.4byte	mus_encounter_hiker_3_000
	.byte	GOTO
	.4byte	mus_encounter_hiker_3_B1
	.byte	FINE

mus_encounter_hiker_4: @ 0x088B5978
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 76
	.byte	PAN, 96
	.byte	N04, An2, v124
	.byte	W16
	.byte	Fs2
	.byte	W04
	.byte	PAN, 64
	.byte	N04, Dn2, v120
	.byte	W04
	.byte	PAN, 32
	.byte	N08, An1, v127
	.byte	W24
	.byte	PAN, 86
	.byte	N08, An2, v124
	.byte	W16
	.byte	N04, An2, v112
	.byte	W08
	.byte	PAN, 31
	.byte	N08, An1, v127
	.byte	W16
	.byte	N04, An1, v112
	.byte	W08
mus_encounter_hiker_4_B1:
	.byte	PAN, 86
	.byte	BEND, 64
	.byte	N08, Dn2, v127
	.byte	W48
	.byte	PAN, 31
	.byte	N08, An1, v112
	.byte	W48
	.byte	PAN, 88
	.byte	BEND, 64
	.byte	N08, Dn2, v127
	.byte	W24
	.byte	PAN, 32
	.byte	N08, An1, v112
	.byte	W24
	.byte	PAN, 88
	.byte	N08, Dn2
	.byte	W16
	.byte	N04, Dn2, v064
	.byte	W08
	.byte	PAN, 31
	.byte	N24, An1, v120
	.byte	W16
	.byte	BEND, 84
	.byte	W08
	.byte	PAN, 85
	.byte	BEND, 64
	.byte	N08, Dn2, v127
	.byte	W48
	.byte	PAN, 31
	.byte	N08, An1, v112
	.byte	W48
	.byte	PAN, 88
	.byte	BEND, 64
	.byte	N08, En2, v127
	.byte	W24
	.byte	PAN, 32
	.byte	N08, Bn1, v112
	.byte	W24
	.byte	PAN, 88
	.byte	N08, En2
	.byte	W16
	.byte	N04, En2, v064
	.byte	W08
	.byte	PAN, 31
	.byte	N24, Bn1, v120
	.byte	W16
	.byte	BEND, 84
	.byte	W08
	.byte	PAN, 89
	.byte	BEND, 64
	.byte	N08, En2, v127
	.byte	W48
	.byte	PAN, 32
	.byte	N08, Bn1, v112
	.byte	W48
	.byte	PAN, 88
	.byte	BEND, 64
	.byte	N08, En2, v127
	.byte	W24
	.byte	PAN, 32
	.byte	N08, Bn1, v112
	.byte	W24
	.byte	PAN, 92
	.byte	N08, En2
	.byte	W16
	.byte	N04, En2, v064
	.byte	W08
	.byte	PAN, 31
	.byte	N24, Bn1, v120
	.byte	W16
	.byte	BEND, 84
	.byte	W08
	.byte	PAN, 88
	.byte	BEND, 64
	.byte	N08, An1, v127
	.byte	W48
	.byte	PAN, 31
	.byte	N08, En1, v112
	.byte	W48
	.byte	PAN, 88
	.byte	BEND, 64
	.byte	N08, Dn2, v127
	.byte	W24
	.byte	PAN, 32
	.byte	N08, An1, v112
	.byte	W24
	.byte	PAN, 88
	.byte	N08, Dn2
	.byte	W16
	.byte	N04, Dn2, v064
	.byte	W08
	.byte	PAN, 32
	.byte	N24, An1, v120
	.byte	W16
	.byte	BEND, 84
	.byte	W08
	.byte	GOTO
	.4byte	mus_encounter_hiker_4_B1
	.byte	FINE

mus_encounter_hiker_5: @ 0x088B5A68
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 0
	.byte	VOL, 35
	.byte	N04, An2, v112
	.byte	W16
	.byte	Fs2
	.byte	W04
	.byte	Dn2
	.byte	W04
	.byte	N48, An1
	.byte	W24
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N16, Cs2
	.byte	W16
	.byte	N04, Dn3
	.byte	W04
	.byte	En3
	.byte	W04
mus_encounter_hiker_5_B1:
	.byte	N12, Fs3, v112
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Fs3, v088
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	An3, v112
	.byte	W08
	.byte	Fs3
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	PEND
	.byte	N04
	.byte	W12
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N08, Fn3
	.byte	W08
	.byte	N02, Fs3
	.byte	W08
	.byte	PATT
	.4byte	mus_encounter_hiker_5_B1
mus_encounter_hiker_5_000:
	.byte	N04, Gn3, v112
	.byte	W12
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	Bn3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N08, Fs3
	.byte	W08
	.byte	N02, Gn3
	.byte	W08
	.byte	PEND
	.byte	N12
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Gn3, v088
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	Gn3, v112
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	PATT
	.4byte	mus_encounter_hiker_5_000
	.byte	N12, En3, v112
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	En3, v088
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	An3, v112
	.byte	W08
	.byte	En3
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N04, Dn3
	.byte	W12
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N08, Cs3
	.byte	W08
	.byte	N02, Dn3
	.byte	W08
	.byte	GOTO
	.4byte	mus_encounter_hiker_5_B1
	.byte	FINE

mus_encounter_hiker_6: @ 0x088B5B33
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 37
	.byte	N04, Dn3, v112
	.byte	W16
	.byte	An2
	.byte	W04
	.byte	Gn2
	.byte	W04
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N16, Cs3
	.byte	W16
	.byte	N04, Fs3
	.byte	W04
	.byte	Gn3
	.byte	W04
mus_encounter_hiker_6_B1:
	.byte	N12, An3, v112
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	An3, v088
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	Dn4, v112
	.byte	W08
	.byte	An3
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	PEND
	.byte	N04
	.byte	W12
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N08, Gs3
	.byte	W08
	.byte	N02, An3
	.byte	W08
	.byte	PATT
	.4byte	mus_encounter_hiker_6_B1
mus_encounter_hiker_6_000:
	.byte	N04, Bn3, v112
	.byte	W12
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	En4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N08, As3
	.byte	W08
	.byte	N02, Bn3
	.byte	W08
	.byte	PEND
	.byte	N12
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Bn3, v088
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	Bn3, v112
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	PATT
	.4byte	mus_encounter_hiker_6_000
	.byte	N12, An3, v112
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	An3, v088
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	Cs4, v112
	.byte	W08
	.byte	An3
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N04
	.byte	W12
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	N08, Gs3
	.byte	W08
	.byte	N02, An3
	.byte	W08
	.byte	GOTO
	.4byte	mus_encounter_hiker_6_B1
	.byte	FINE

mus_encounter_hiker_7: @ 0x088B5BFD
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 56
	.byte	W96
mus_encounter_hiker_7_B1:
	.byte	N04, En1, v112
	.byte	W16
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v112
	.byte	W08
	.byte	En1, v060
	.byte	W08
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
mus_encounter_hiker_7_000:
	.byte	N04, En1, v112
	.byte	W08
	.byte	En1, v060
	.byte	W08
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_hiker_7_B1
	.byte	PATT
	.4byte	mus_encounter_hiker_7_000
	.byte	PATT
	.4byte	mus_encounter_hiker_7_B1
	.byte	PATT
	.4byte	mus_encounter_hiker_7_000
	.byte	PATT
	.4byte	mus_encounter_hiker_7_B1
	.byte	PATT
	.4byte	mus_encounter_hiker_7_000
	.byte	GOTO
	.4byte	mus_encounter_hiker_7_B1
	.byte	FINE

mus_encounter_hiker_8: @ 0x088B5C7C
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 22
	.byte	W48
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	W24
mus_encounter_hiker_8_B1:
	.byte	BEND, 65
	.byte	N08, Dn4, v112
	.byte	W08
	.byte	N04, Cs4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Fs4
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	N48, An3
	.byte	W24
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N08, Fs3
	.byte	W08
	.byte	N04, Fn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	An3
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	N24, Dn3
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N04, Fs3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Fn3
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	N16, An3
	.byte	W16
	.byte	N04, Gs3, v080
	.byte	W04
	.byte	Gn3
	.byte	W04
	.byte	N24, Fs3, v112
	.byte	W24
	.byte	N72, Gn3
	.byte	W24
	.byte	MOD, 8
	.byte	W48
	.byte	0
	.byte	W24
	.byte	N08, En4
	.byte	W08
	.byte	N04, Ds4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Gn4
	.byte	W16
	.byte	En4
	.byte	W08
	.byte	N48, Bn3
	.byte	W48
	.byte	N08, Cs4
	.byte	W08
	.byte	N04, Cn4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	En4
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N32, Bn4, v068
	.byte	W32
	.byte	N08, As4, v076
	.byte	W08
	.byte	N04, An4
	.byte	W08
	.byte	N08, An3, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08, Gs3
	.byte	W16
	.byte	N04, An3
	.byte	W08
	.byte	N08, Bn3
	.byte	W16
	.byte	N04, Cs4
	.byte	W08
	.byte	N08, Dn4
	.byte	W16
	.byte	N04, En4
	.byte	W08
	.byte	N72, Fs4
	.byte	W24
	.byte	MOD, 5
	.byte	W48
	.byte	0
	.byte	W24
	.byte	GOTO
	.4byte	mus_encounter_hiker_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_encounter_hiker
mus_encounter_hiker: @ 0x088B5D24
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_encounter_hiker  @ tone
	.4byte 0x088B57CC, 0x088B57FB, 0x088B58F8, 0x088B5978, 0x088B5A68, 0x088B5B33, 0x088B5BFD, 0x088B5C7C  @ parts
