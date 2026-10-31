.include "sound/MPlayDef.s"

	.section .rodata

mus_abnormal_weather_1: @ 0x088B1124
	.byte	KEYSH, 0
	.byte	TEMPO, 54
	.byte	VOICE, 73
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	W24
mus_abnormal_weather_1_B1:
	.byte	PAN, 64
	.byte	VOL, 10
	.byte	TIE, As3, v112
	.byte	W48
	.byte	VOL, 10
	.byte	W32
	.byte	11
	.byte	W04
	.byte	12
	.byte	W04
	.byte	13
	.byte	W04
	.byte	14
	.byte	W04
	.byte	PEND
	.byte	15
	.byte	W08
	.byte	17
	.byte	W04
	.byte	18
	.byte	W04
	.byte	21
	.byte	W04
	.byte	25
	.byte	W04
	.byte	26
	.byte	W04
	.byte	29
	.byte	W04
	.byte	31
	.byte	W04
	.byte	32
	.byte	W04
	.byte	35
	.byte	W04
	.byte	39
	.byte	W04
	.byte	41
	.byte	MOD, 5
	.byte	W48
	.byte	EOT
	.byte	MOD, 0
	.byte	TIE, Bn3
	.byte	W96
	.byte	MOD, 9
	.byte	W12
	.byte	VOL, 40
	.byte	W04
	.byte	38
	.byte	W04
	.byte	36
	.byte	W04
	.byte	34
	.byte	W04
	.byte	31
	.byte	W08
	.byte	28
	.byte	W04
	.byte	26
	.byte	W04
	.byte	24
	.byte	W04
	.byte	22
	.byte	W04
	.byte	20
	.byte	W04
	.byte	18
	.byte	W04
	.byte	16
	.byte	W04
	.byte	14
	.byte	W04
	.byte	12
	.byte	W04
	.byte	10
	.byte	W24
	.byte	EOT
	.byte	PAN, 64
	.byte	VOL, 10
	.byte	MOD, 0
	.byte	TIE, As3
	.byte	W48
	.byte	VOL, 10
	.byte	W32
	.byte	11
	.byte	W04
	.byte	12
	.byte	W04
	.byte	13
	.byte	W04
	.byte	14
	.byte	W04
mus_abnormal_weather_1_000:
	.byte	VOL, 15
	.byte	W08
	.byte	17
	.byte	W04
	.byte	18
	.byte	W04
	.byte	21
	.byte	W04
	.byte	25
	.byte	W04
	.byte	26
	.byte	W04
	.byte	29
	.byte	W04
	.byte	31
	.byte	W04
	.byte	32
	.byte	W04
	.byte	35
	.byte	W04
	.byte	39
	.byte	W04
	.byte	41
	.byte	W48
	.byte	PEND
	.byte	EOT, As3
	.byte	TIE, Bn3, v112
	.byte	W96
mus_abnormal_weather_1_001:
	.byte	W12
	.byte	VOL, 40
	.byte	W04
	.byte	38
	.byte	W04
	.byte	36
	.byte	W04
	.byte	34
	.byte	W04
	.byte	31
	.byte	W08
	.byte	28
	.byte	W04
	.byte	26
	.byte	W04
	.byte	24
	.byte	W04
	.byte	22
	.byte	W04
	.byte	20
	.byte	W04
	.byte	18
	.byte	W04
	.byte	16
	.byte	W04
	.byte	14
	.byte	W04
	.byte	12
	.byte	W04
	.byte	10
	.byte	W24
	.byte	PEND
	.byte	EOT, Bn3
	.byte	PATT
	.4byte	mus_abnormal_weather_1_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_1_000
	.byte	EOT, As3
	.byte	TIE, Bn3, v112
	.byte	W96
	.byte	PATT
	.4byte	mus_abnormal_weather_1_001
	.byte	EOT, Bn3
	.byte	PATT
	.4byte	mus_abnormal_weather_1_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_1_000
	.byte	EOT, As3
	.byte	TIE, Bn3, v112
	.byte	W96
	.byte	PATT
	.4byte	mus_abnormal_weather_1_001
	.byte	EOT, Bn3
	.byte	GOTO
	.4byte	mus_abnormal_weather_1_B1
	.byte	FINE

mus_abnormal_weather_2: @ 0x088B1211
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 45
	.byte	W24
mus_abnormal_weather_2_B1:
	.byte	N02, Gn5, v112
	.byte	W08
	.byte	Gn5, v072
	.byte	W08
	.byte	Gn5, v076
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v072
	.byte	W08
	.byte	Gn5, v076
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v072
	.byte	W08
	.byte	Gn5, v076
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v072
	.byte	W08
	.byte	Gn5, v076
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_2_B1
	.byte	GOTO
	.4byte	mus_abnormal_weather_2_B1
	.byte	FINE

mus_abnormal_weather_3: @ 0x088B1295
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 1
	.byte	VOL, 42
	.byte	N24, An1, v112
	.byte	W04
	.byte	VOL, 47
	.byte	W04
	.byte	53
	.byte	W04
	.byte	MOD, 8
	.byte	VOL, 61
	.byte	W04
	.byte	71
	.byte	W08
mus_abnormal_weather_3_B1:
	.byte	VOL, 60
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Ds1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, Ds2
	.byte	W08
	.byte	N04, Dn1
	.byte	W08
mus_abnormal_weather_3_000:
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	N04, Ds1, v056
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Dn1, v112
	.byte	W08
	.byte	Ds1, v064
	.byte	W08
	.byte	Ds1, v100
	.byte	W08
	.byte	Dn1, v112
	.byte	W08
	.byte	N02, Ds1
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N08, Dn1
	.byte	W08
	.byte	N04, Ds1
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
mus_abnormal_weather_3_001:
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	N04, En1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	N04, En1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, En1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, En2
	.byte	W08
	.byte	N04, En1
	.byte	W08
	.byte	PEND
	.byte	N08
	.byte	W08
	.byte	N04, En1, v056
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v100
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	N02, En1
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	PAN, 2
	.byte	VOL, 42
	.byte	N24
	.byte	W04
	.byte	VOL, 47
	.byte	W04
	.byte	53
	.byte	W04
	.byte	MOD, 13
	.byte	VOL, 61
	.byte	W04
	.byte	71
	.byte	W08
	.byte	60
	.byte	PAN, 64
	.byte	MOD, 2
	.byte	N08, Dn1
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Ds1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, Ds2
	.byte	W08
	.byte	N04, Dn1
	.byte	W08
	.byte	PATT
	.4byte	mus_abnormal_weather_3_000
	.byte	PATT
	.4byte	mus_abnormal_weather_3_001
mus_abnormal_weather_3_002:
	.byte	N08, En1, v112
	.byte	W08
	.byte	N04, En1, v056
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v100
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	N02, En1
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	PAN, 2
	.byte	VOL, 42
	.byte	N24
	.byte	W04
	.byte	VOL, 47
	.byte	W04
	.byte	53
	.byte	W04
	.byte	61
	.byte	W04
	.byte	71
	.byte	W08
	.byte	PEND
mus_abnormal_weather_3_003:
	.byte	VOL, 60
	.byte	PAN, 64
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Ds1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, Ds2
	.byte	W08
	.byte	N04, Dn1
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_abnormal_weather_3_000
	.byte	PATT
	.4byte	mus_abnormal_weather_3_001
	.byte	PATT
	.4byte	mus_abnormal_weather_3_002
	.byte	PATT
	.4byte	mus_abnormal_weather_3_003
	.byte	PATT
	.4byte	mus_abnormal_weather_3_000
	.byte	PATT
	.4byte	mus_abnormal_weather_3_001
	.byte	PATT
	.4byte	mus_abnormal_weather_3_002
	.byte	GOTO
	.4byte	mus_abnormal_weather_3_B1
	.byte	FINE

mus_abnormal_weather_4: @ 0x088B13F9
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 40
	.byte	PAN, 127
	.byte	N24, En1, v112
	.byte	W04
	.byte	VOL, 42
	.byte	W04
	.byte	47
	.byte	W04
	.byte	MOD, 8
	.byte	VOL, 53
	.byte	W04
	.byte	61
	.byte	W04
	.byte	71
	.byte	W04
mus_abnormal_weather_4_B1:
	.byte	PAN, 64
	.byte	VOL, 10
	.byte	MOD, 0
	.byte	TIE, Ds3, v112
	.byte	W48
	.byte	VOL, 13
	.byte	W48
mus_abnormal_weather_4_000:
	.byte	VOL, 20
	.byte	W24
	.byte	30
	.byte	W24
	.byte	40
	.byte	W12
	.byte	51
	.byte	W12
	.byte	60
	.byte	W12
	.byte	73
	.byte	W12
	.byte	PEND
	.byte	EOT, Ds3
	.byte	VOL, 40
	.byte	TIE, Ds3, v112
	.byte	W48
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 36
	.byte	W12
	.byte	31
	.byte	W12
	.byte	27
	.byte	W12
	.byte	23
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 19
	.byte	W12
	.byte	15
	.byte	MOD, 9
	.byte	W12
	.byte	VOL, 11
	.byte	W12
	.byte	10
	.byte	W12
	.byte	10
	.byte	W12
	.byte	EOT
	.byte	PAN, 127
	.byte	VOL, 27
	.byte	MOD, 2
	.byte	N24, Bn1
	.byte	W04
	.byte	VOL, 42
	.byte	W04
	.byte	47
	.byte	W04
	.byte	MOD, 13
	.byte	VOL, 53
	.byte	W04
	.byte	61
	.byte	W04
	.byte	71
	.byte	W04
	.byte	PAN, 64
	.byte	VOL, 10
	.byte	MOD, 2
	.byte	TIE, Ds3
	.byte	W48
	.byte	VOL, 13
	.byte	W48
	.byte	PATT
	.4byte	mus_abnormal_weather_4_000
	.byte	EOT, Ds3
mus_abnormal_weather_4_001:
	.byte	VOL, 40
	.byte	TIE, Ds3, v112
	.byte	W60
	.byte	VOL, 36
	.byte	W12
	.byte	31
	.byte	W12
	.byte	27
	.byte	W12
	.byte	PEND
mus_abnormal_weather_4_002:
	.byte	VOL, 23
	.byte	W12
	.byte	19
	.byte	W12
	.byte	15
	.byte	W12
	.byte	11
	.byte	W12
	.byte	10
	.byte	W12
	.byte	10
	.byte	W12
	.byte	PEND
	.byte	EOT, Ds3
	.byte	PAN, 127
	.byte	VOL, 27
	.byte	N24, Bn1, v112
	.byte	W04
	.byte	VOL, 42
	.byte	W04
	.byte	47
	.byte	W04
	.byte	53
	.byte	W04
	.byte	61
	.byte	W04
	.byte	71
	.byte	W04
mus_abnormal_weather_4_003:
	.byte	PAN, 64
	.byte	VOL, 10
	.byte	TIE, Ds3, v112
	.byte	W48
	.byte	VOL, 13
	.byte	W48
	.byte	PEND
	.byte	PATT
	.4byte	mus_abnormal_weather_4_000
	.byte	EOT, Ds3
	.byte	PATT
	.4byte	mus_abnormal_weather_4_001
	.byte	PATT
	.4byte	mus_abnormal_weather_4_002
	.byte	EOT, Ds3
	.byte	PAN, 127
	.byte	VOL, 27
	.byte	N24, Bn1, v112
	.byte	W04
	.byte	VOL, 42
	.byte	W04
	.byte	47
	.byte	W04
	.byte	53
	.byte	W04
	.byte	61
	.byte	W04
	.byte	71
	.byte	W04
	.byte	PATT
	.4byte	mus_abnormal_weather_4_003
	.byte	PATT
	.4byte	mus_abnormal_weather_4_000
	.byte	EOT, Ds3
	.byte	PATT
	.4byte	mus_abnormal_weather_4_001
	.byte	PATT
	.4byte	mus_abnormal_weather_4_002
	.byte	EOT, Ds3
	.byte	PAN, 127
	.byte	VOL, 27
	.byte	N24, Bn1, v112
	.byte	W04
	.byte	VOL, 42
	.byte	W04
	.byte	47
	.byte	W04
	.byte	53
	.byte	W04
	.byte	61
	.byte	W04
	.byte	71
	.byte	W04
	.byte	GOTO
	.4byte	mus_abnormal_weather_4_B1
	.byte	FINE

mus_abnormal_weather_5: @ 0x088B151A
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	MOD, 64
	.byte	VOL, 80
	.byte	W24
mus_abnormal_weather_5_B1:
	.byte	N04, Cn1, v127
	.byte	W24
	.byte	Cn1, v112
	.byte	W24
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W24
	.byte	Cn1, v088
	.byte	W08
	.byte	PEND
mus_abnormal_weather_5_000:
	.byte	N04, Cn1, v127
	.byte	W24
	.byte	Cn1, v112
	.byte	W24
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	Dn1, v127
	.byte	W08
	.byte	Cn1, v088
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_B1
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	PATT
	.4byte	mus_abnormal_weather_5_000
	.byte	GOTO
	.4byte	mus_abnormal_weather_5_B1
	.byte	FINE

mus_abnormal_weather_6: @ 0x088B1592
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 40
	.byte	BEND, 65
	.byte	N24, An1, v112
	.byte	W12
	.byte	MOD, 8
	.byte	W12
mus_abnormal_weather_6_B1:
	.byte	VOICE, 82
	.byte	MOD, 0
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Ds1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, Ds2
	.byte	W08
	.byte	N04, Dn1
	.byte	W08
mus_abnormal_weather_6_000:
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	N04, Ds1, v056
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Dn1, v112
	.byte	W08
	.byte	Ds1, v064
	.byte	W08
	.byte	Ds1, v100
	.byte	W08
	.byte	Dn1, v112
	.byte	W08
	.byte	N02, Ds1
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N08, Dn1
	.byte	W08
	.byte	N04, Ds1
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	PEND
mus_abnormal_weather_6_001:
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	N04, En1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	N04, En1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, En1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, En2
	.byte	W08
	.byte	N04, En1
	.byte	W08
	.byte	PEND
	.byte	N08
	.byte	W08
	.byte	N04, En1, v056
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v100
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	N02, En1
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W12
	.byte	MOD, 13
	.byte	W12
	.byte	VOICE, 84
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N16, As4
	.byte	W16
	.byte	N04, Cs5
	.byte	W08
	.byte	Cn5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Fs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	N40, Ds4
	.byte	W12
	.byte	MOD, 7
	.byte	W28
	.byte	0
	.byte	N04, Dn4
	.byte	W04
	.byte	Ds4
	.byte	W04
	.byte	N24, Fs4
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N24, Gs4
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N08, Bn4
	.byte	W08
	.byte	N04, As4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	N08, Gs4
	.byte	W08
	.byte	N04, Bn4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Fs5
	.byte	W08
	.byte	Gs5
	.byte	W16
	.byte	Fs4
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N42, Ds4
	.byte	W12
	.byte	MOD, 7
	.byte	W30
	.byte	0
	.byte	N04, Dn4
	.byte	W04
	.byte	Ds4
	.byte	W02
	.byte	N24, Fs4
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N24, Gs4
	.byte	W14
	.byte	MOD, 7
	.byte	W10
	.byte	0
	.byte	BEND, 66
	.byte	N08, Dn1
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N08, Dn1, v112
	.byte	W08
	.byte	N04, Ds1, v076
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12, Ds1, v112
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, Ds2
	.byte	W08
	.byte	N04, Dn1
	.byte	W08
	.byte	PATT
	.4byte	mus_abnormal_weather_6_000
	.byte	PATT
	.4byte	mus_abnormal_weather_6_001
	.byte	N08, En1, v112
	.byte	W08
	.byte	N04, En1, v056
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	En1, v100
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	N02, En1
	.byte	W04
	.byte	N02
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W24
	.byte	VOICE, 83
	.byte	BEND, 64
	.byte	N16, As3
	.byte	W16
	.byte	N04, Cs4
	.byte	W08
	.byte	Cn4
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	Ds3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Fs4
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	N40, Ds3
	.byte	W12
	.byte	MOD, 7
	.byte	W28
	.byte	0
	.byte	N04, Dn3
	.byte	W04
	.byte	Ds3
	.byte	W04
	.byte	N24, Fs3
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N24, Gs3
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N08, Bn3
	.byte	W08
	.byte	N04, As3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	N08, Gs3
	.byte	W08
	.byte	N04, Bn3
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	Gs4
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N42, Ds3
	.byte	W12
	.byte	MOD, 7
	.byte	W30
	.byte	0
	.byte	N04, Dn3
	.byte	W04
	.byte	Ds3
	.byte	W02
	.byte	N24, Fs3
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N24, Gs3
	.byte	W14
	.byte	MOD, 7
	.byte	W10
	.byte	GOTO
	.4byte	mus_abnormal_weather_6_B1
	.byte	MOD, 0
	.byte	FINE

	.align 2, 0
	.globl mus_abnormal_weather
mus_abnormal_weather: @ 0x088B1758
	.byte 0x06, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_abnormal_weather  @ tone
	.4byte 0x088B1124, 0x088B1211, 0x088B1295, 0x088B13F9, 0x088B151A, 0x088B1592  @ parts
