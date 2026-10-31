.include "sound/MPlayDef.s"

	.section .rodata

mus_sealed_chamber_1: @ 0x088ADCBC
	.byte	KEYSH, 0
mus_sealed_chamber_1_B1:
	.byte	TEMPO, 70
	.byte	VOICE, 46
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 100
	.byte	PAN, 64
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W60
	.byte	N06, An2, v064
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	VOICE, 60
	.byte	N60, Bn2, v080
	.byte	W60
	.byte	N06, Cs3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	N60, As3
	.byte	W60
	.byte	N06, Gs3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	TIE, Fn3
	.byte	W72
	.byte	W48
	.byte	EOT
	.byte	N12, Ds3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N60, Fs3
	.byte	W60
	.byte	N06, An3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N60, Bn3
	.byte	W60
	.byte	N06, Fs3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	W06
	.byte	N60, As3
	.byte	W60
	.byte	N06, Bn3
	.byte	W06
	.byte	N60, Cn4
	.byte	W60
	.byte	N06, Bn3, v064
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N72, Gs3
	.byte	W72
	.byte	N24
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	Gs3
	.byte	W24
	.byte	W72
	.byte	W72
	.byte	VOICE, 14
	.byte	N60, Fs3, v060
	.byte	W60
	.byte	N06, Dn3, v064
	.byte	W12
	.byte	N60, Fs3
	.byte	W60
	.byte	N06, Dn3
	.byte	W12
	.byte	N72, As3
	.byte	W72
	.byte	VOICE, 73
	.byte	N06, Fn4, v048
	.byte	W12
	.byte	As3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	N60, Bn4
	.byte	W60
	.byte	N06, Cn5, v040
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	N60, Dn5
	.byte	W60
	.byte	N06, Bn4
	.byte	W12
	.byte	N48, Cs5
	.byte	W48
	.byte	N06, Ds5, v064
	.byte	W12
	.byte	Bn4, v040
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	N12, Fs4
	.byte	W12
	.byte	N06, Gs4
	.byte	W12
	.byte	N12, As4
	.byte	W12
	.byte	N06, Bn4
	.byte	W12
	.byte	N12, As4
	.byte	W12
	.byte	N06, Gs4
	.byte	W12
	.byte	N60, Dn4, v048
	.byte	W60
	.byte	N06, Cs4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	N24, Gs3
	.byte	W24
	.byte	As3
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	N60, Cn4
	.byte	W60
	.byte	N06, Cs4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N60, Cn4
	.byte	W60
	.byte	VOICE, 60
	.byte	N06, An2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	GOTO
	.4byte	mus_sealed_chamber_1_B1
	.byte	FINE

mus_sealed_chamber_2: @ 0x088ADD9E
	.byte	KEYSH, 0
mus_sealed_chamber_2_B1:
	.byte	VOICE, 46
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 84
	.byte	PAN, 32
	.byte	N06, Bn2, v064
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn4
	.byte	W12
mus_sealed_chamber_2_000:
	.byte	PAN, 48
	.byte	N06, Fs4, v064
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	PEND
mus_sealed_chamber_2_001:
	.byte	PAN, 112
	.byte	N06, As5, v064
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Ds5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	PEND
	.byte	PAN, 88
	.byte	N04, As4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	PAN, 16
	.byte	N04, Ds4
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	PAN, 32
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_2_000
	.byte	PATT
	.4byte	mus_sealed_chamber_2_001
	.byte	PAN, 91
	.byte	N04, As4, v064
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	PAN, 16
	.byte	N04, Cn4
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	PAN, 32
	.byte	N06, Dn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PAN, 48
	.byte	N06, Gs4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	PAN, 112
	.byte	N06, Cs6
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Ds5
	.byte	W12
	.byte	PAN, 96
	.byte	N04, Cn5
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	PAN, 16
	.byte	N04, Fn4
	.byte	W08
	.byte	Cn4
	.byte	W04
	.byte	VOICE, 47
	.byte	PAN, 32
	.byte	N06, Fs1
	.byte	W06
	.byte	Fs1, v048
	.byte	W06
	.byte	PAN, 98
	.byte	VOL, 100
	.byte	N12, Bn1, v064
	.byte	W60
	.byte	PAN, 32
	.byte	N06, Fs1
	.byte	W06
	.byte	Fs1, v044
	.byte	W06
	.byte	PAN, 95
	.byte	N06, Bn1, v032
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	Bn1, v040
	.byte	W12
	.byte	Bn1, v048
	.byte	W12
	.byte	Bn1, v068
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Ds1, v084
	.byte	W06
	.byte	Ds1, v064
	.byte	W06
	.byte	PAN, 95
	.byte	N12, As1
	.byte	W60
	.byte	PAN, 32
	.byte	N06, Cn1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PAN, 95
	.byte	N12, Cn2
	.byte	W24
	.byte	PAN, 31
	.byte	N06, Fs1, v048
	.byte	W12
	.byte	PAN, 94
	.byte	N06, Fs2, v064
	.byte	W12
	.byte	PAN, 31
	.byte	N12, Fs1, v048
	.byte	W12
	.byte	N06, Fs1, v044
	.byte	W12
	.byte	VOICE, 73
	.byte	PAN, 64
	.byte	N60, Fs4, v064
	.byte	W60
	.byte	N03, Gs4, v036
	.byte	W03
	.byte	An4, v040
	.byte	W03
	.byte	Bn4, v044
	.byte	W03
	.byte	Cs5, v048
	.byte	W03
	.byte	VOL, 85
	.byte	N60, Dn5, v064
	.byte	W60
	.byte	N06, Bn4
	.byte	W12
	.byte	N60, Cs5
	.byte	W60
	.byte	N06, Ds5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fn4, v044
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Bn4, v064
	.byte	W06
	.byte	Fn4, v044
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Cn5, v064
	.byte	W06
	.byte	Fn4, v044
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	N60, Dn5, v064
	.byte	W60
	.byte	N06, Ds5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	N60, Fs5
	.byte	W60
	.byte	N06, Ds5
	.byte	W12
	.byte	N48, Fn5
	.byte	W48
	.byte	N06, Fs5
	.byte	W12
	.byte	Ds5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	N12, As4
	.byte	W12
	.byte	N06, Bn4
	.byte	W12
	.byte	N12, Cn5
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	N12, Cn5
	.byte	W12
	.byte	N06, Bn4
	.byte	W12
mus_sealed_chamber_2_002:
	.byte	N60, As4, v064
	.byte	W60
	.byte	N06, Gs4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	PEND
	.byte	N24, Fn4
	.byte	W24
	.byte	Fs4
	.byte	W24
	.byte	Gs4
	.byte	W24
	.byte	PATT
	.4byte	mus_sealed_chamber_2_002
	.byte	N60, Fn4, v064
	.byte	W72
	.byte	GOTO
	.4byte	mus_sealed_chamber_2_B1
	.byte	FINE

mus_sealed_chamber_3: @ 0x088ADF54
	.byte	KEYSH, 0
mus_sealed_chamber_3_B1:
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 73
	.byte	PAN, 82
	.byte	N12, Fs4, v024
	.byte	W12
	.byte	Gs4, v028
	.byte	W12
	.byte	Fs4, v032
	.byte	W12
	.byte	Gs4, v036
	.byte	W12
	.byte	Fs4, v040
	.byte	W12
	.byte	Gs4, v044
	.byte	W12
mus_sealed_chamber_3_000:
	.byte	N12, Fs4, v048
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	Fs4, v056
	.byte	W12
	.byte	Gs4, v060
	.byte	W12
	.byte	Fs4, v064
	.byte	W12
	.byte	Gs4, v068
	.byte	W12
	.byte	PEND
mus_sealed_chamber_3_001:
	.byte	N12, Fn4, v072
	.byte	W12
	.byte	As4, v068
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	As4, v060
	.byte	W12
	.byte	Fn4, v056
	.byte	W12
	.byte	As4, v048
	.byte	W12
	.byte	PEND
mus_sealed_chamber_3_002:
	.byte	N12, Fn4, v044
	.byte	W12
	.byte	As4, v040
	.byte	W12
	.byte	Fn4, v036
	.byte	W12
	.byte	As4, v028
	.byte	W12
	.byte	Fn4, v024
	.byte	W12
	.byte	As4, v020
	.byte	W12
	.byte	PEND
mus_sealed_chamber_3_003:
	.byte	N12, Fs4, v024
	.byte	W12
	.byte	Gs4, v028
	.byte	W12
	.byte	Fs4, v032
	.byte	W12
	.byte	Gs4, v036
	.byte	W12
	.byte	Fs4, v040
	.byte	W12
	.byte	Gs4, v044
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_sealed_chamber_3_000
	.byte	N12, Fn4, v076
	.byte	W12
	.byte	As4, v072
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	As4, v060
	.byte	W12
	.byte	Fn4, v056
	.byte	W12
	.byte	As4, v052
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
	.byte	As4, v044
	.byte	W12
	.byte	Fn4, v040
	.byte	W12
	.byte	As4, v032
	.byte	W12
	.byte	Fn4, v028
	.byte	W12
	.byte	As4, v024
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_3_003
	.byte	PATT
	.4byte	mus_sealed_chamber_3_000
mus_sealed_chamber_3_004:
	.byte	N12, Fn4, v072
	.byte	W12
	.byte	As4, v068
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	As4, v060
	.byte	W12
	.byte	Fn4, v056
	.byte	W12
	.byte	As4, v052
	.byte	W12
	.byte	PEND
	.byte	Fn4, v044
	.byte	W12
	.byte	As4, v040
	.byte	W12
	.byte	Fn4, v036
	.byte	W12
	.byte	As4, v032
	.byte	W12
	.byte	Fn4, v028
	.byte	W12
	.byte	As4, v024
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_3_003
	.byte	PATT
	.4byte	mus_sealed_chamber_3_000
	.byte	PATT
	.4byte	mus_sealed_chamber_3_004
	.byte	N12, Fn4, v044
	.byte	W12
	.byte	As4, v040
	.byte	W12
	.byte	Fn4, v036
	.byte	W12
	.byte	As4, v032
	.byte	W12
	.byte	Fn4, v028
	.byte	W12
	.byte	As4, v020
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_3_003
	.byte	PATT
	.4byte	mus_sealed_chamber_3_000
	.byte	PATT
	.4byte	mus_sealed_chamber_3_004
	.byte	N12, Fn4, v048
	.byte	W12
	.byte	As4, v044
	.byte	W12
	.byte	Fn4, v036
	.byte	W12
	.byte	As4, v032
	.byte	W12
	.byte	Fn4, v028
	.byte	W12
	.byte	As4, v024
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_3_003
	.byte	PATT
	.4byte	mus_sealed_chamber_3_000
	.byte	N12, Fn4, v076
	.byte	W12
	.byte	As4, v072
	.byte	W12
	.byte	Fn4, v068
	.byte	W12
	.byte	As4, v060
	.byte	W12
	.byte	Fn4, v056
	.byte	W12
	.byte	As4, v052
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
	.byte	As4, v044
	.byte	W12
	.byte	Fn4, v040
	.byte	W12
	.byte	As4, v036
	.byte	W12
	.byte	Fn4, v032
	.byte	W12
	.byte	As4, v028
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_3_003
	.byte	PATT
	.4byte	mus_sealed_chamber_3_000
	.byte	PATT
	.4byte	mus_sealed_chamber_3_001
	.byte	PATT
	.4byte	mus_sealed_chamber_3_002
	.byte	GOTO
	.4byte	mus_sealed_chamber_3_B1
	.byte	FINE

mus_sealed_chamber_4: @ 0x088AE0AA
	.byte	KEYSH, 0
mus_sealed_chamber_4_B1:
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 50
	.byte	PAN, 2
	.byte	TIE, Dn3, v064
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06, Ds3
	.byte	W06
	.byte	En3
	.byte	W06
mus_sealed_chamber_4_000:
	.byte	N60, Fn3, v064
	.byte	W60
	.byte	N06, Ds3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	PEND
mus_sealed_chamber_4_001:
	.byte	N60, Cn3, v064
	.byte	W60
	.byte	N06, Bn2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	PEND
	.byte	TIE, Dn3
	.byte	W72
	.byte	W66
	.byte	EOT
	.byte	N06, Cs3
	.byte	W06
mus_sealed_chamber_4_002:
	.byte	N60, Cn3, v064
	.byte	W60
	.byte	N06, As2
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	PEND
mus_sealed_chamber_4_003:
	.byte	N66, Fn2, v064
	.byte	W66
	.byte	N06, Fs2
	.byte	W06
	.byte	PEND
	.byte	TIE, Gn2
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06, Cs3
	.byte	W06
	.byte	Ds3
	.byte	W06
mus_sealed_chamber_4_004:
	.byte	N60, Fs3, v064
	.byte	W60
	.byte	N06, Gs3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	PEND
	.byte	N72, Fn3
	.byte	W72
	.byte	TIE, Dn3
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06, Ds3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_4_000
	.byte	PATT
	.4byte	mus_sealed_chamber_4_001
	.byte	TIE, Dn3, v064
	.byte	W72
	.byte	W66
	.byte	EOT
	.byte	N06, Cs3
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_4_002
	.byte	PATT
	.4byte	mus_sealed_chamber_4_003
	.byte	TIE, Gn2, v064
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06, Cs3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_4_004
	.byte	N72, Fn3, v064
	.byte	W72
	.byte	TIE, Dn3
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06, Ds3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_4_000
	.byte	PATT
	.4byte	mus_sealed_chamber_4_001
	.byte	GOTO
	.4byte	mus_sealed_chamber_4_B1
	.byte	FINE

mus_sealed_chamber_5: @ 0x088AE160
	.byte	KEYSH, 0
mus_sealed_chamber_5_B1:
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 50
	.byte	PAN, 127
	.byte	TIE, Gs3, v064
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	TIE, As3
	.byte	W72
	.byte	W66
	.byte	EOT
	.byte	N06, An3
	.byte	W06
mus_sealed_chamber_5_000:
	.byte	N60, Gs3, v064
	.byte	W60
	.byte	N06, Bn3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	PEND
mus_sealed_chamber_5_001:
	.byte	N60, Dn4, v064
	.byte	W60
	.byte	N12, Bn3
	.byte	W12
	.byte	PEND
mus_sealed_chamber_5_002:
	.byte	N60, Cs4, v064
	.byte	W60
	.byte	N12, As3
	.byte	W12
	.byte	PEND
mus_sealed_chamber_5_003:
	.byte	N66, Cn4, v064
	.byte	W66
	.byte	N06, Fn3
	.byte	W06
	.byte	PEND
mus_sealed_chamber_5_004:
	.byte	N60, Fs3, v064
	.byte	W60
	.byte	N06, Bn3
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_sealed_chamber_5_001
mus_sealed_chamber_5_005:
	.byte	N60, Cs4, v064
	.byte	W60
	.byte	N06, Ds4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	PEND
	.byte	N72, Cn4
	.byte	W72
	.byte	TIE, Gs3
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	TIE, As3
	.byte	W72
	.byte	W66
	.byte	EOT
	.byte	N06, An3
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_5_000
	.byte	PATT
	.4byte	mus_sealed_chamber_5_001
	.byte	PATT
	.4byte	mus_sealed_chamber_5_002
	.byte	PATT
	.4byte	mus_sealed_chamber_5_003
	.byte	PATT
	.4byte	mus_sealed_chamber_5_004
	.byte	PATT
	.4byte	mus_sealed_chamber_5_001
	.byte	PATT
	.4byte	mus_sealed_chamber_5_005
	.byte	N72, Cn4, v064
	.byte	W72
	.byte	TIE, Gs3
	.byte	W72
	.byte	W60
	.byte	EOT
	.byte	N06
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	TIE, As3
	.byte	W72
	.byte	W66
	.byte	EOT
	.byte	N06, An3
	.byte	W06
	.byte	GOTO
	.4byte	mus_sealed_chamber_5_B1
	.byte	FINE

mus_sealed_chamber_6: @ 0x088AE210
	.byte	KEYSH, 0
mus_sealed_chamber_6_B1:
	.byte	VOICE, 0
	.byte	VOL, 93
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	N48, An2, v052
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	GOTO
	.4byte	mus_sealed_chamber_6_B1
	.byte	FINE

mus_sealed_chamber_7: @ 0x088AE23B
	.byte	KEYSH, 0
mus_sealed_chamber_7_B1:
	.byte	VOICE, 87
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 75
	.byte	BEND, 64
	.byte	N60, Bn1, v064
	.byte	W60
	.byte	N06, Fs1
	.byte	W12
mus_sealed_chamber_7_000:
	.byte	N24, Bn1, v064
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	N03, As1
	.byte	W03
	.byte	N09, Bn1
	.byte	W09
	.byte	N06, An1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	PEND
mus_sealed_chamber_7_001:
	.byte	N60, Fs1, v064
	.byte	W60
	.byte	N06, Cn1
	.byte	W12
	.byte	PEND
mus_sealed_chamber_7_002:
	.byte	N30, Fs1, v064
	.byte	W36
	.byte	N06, Cn1
	.byte	W12
	.byte	N03, Fn1
	.byte	W03
	.byte	N09, Fs1
	.byte	W09
	.byte	N06, Gs1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	PEND
mus_sealed_chamber_7_003:
	.byte	N60, Bn1, v064
	.byte	W60
	.byte	N06, Fs1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_sealed_chamber_7_000
	.byte	PATT
	.4byte	mus_sealed_chamber_7_001
	.byte	N24, Fs1, v064
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N03, Fn1
	.byte	W03
	.byte	N09, Fs1
	.byte	W09
	.byte	N06, Dn1
	.byte	W06
	.byte	Fs1
	.byte	W06
mus_sealed_chamber_7_004:
	.byte	N60, Gn1, v064
	.byte	W60
	.byte	N06, Bn0
	.byte	W12
	.byte	PEND
mus_sealed_chamber_7_005:
	.byte	N48, Gn1, v064
	.byte	W48
	.byte	N06, Bn0
	.byte	W12
	.byte	N12, Gn1
	.byte	W12
	.byte	PEND
mus_sealed_chamber_7_006:
	.byte	N48, Fs1, v064
	.byte	W48
	.byte	N06, Cs1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	PEND
	.byte	N36, Fs1
	.byte	W36
	.byte	N06, Cn1
	.byte	W12
	.byte	N12, Fs1
	.byte	W12
	.byte	N06, As1
	.byte	W12
mus_sealed_chamber_7_007:
	.byte	N60, Bn1, v064
	.byte	W60
	.byte	N06, Fs1
	.byte	W12
	.byte	PEND
	.byte	N24, Bn1
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	N12, Bn1
	.byte	W12
	.byte	N06, An1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_7_001
	.byte	N30, Fs1, v064
	.byte	W36
	.byte	N06
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N06, Gs1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_7_003
	.byte	N60, Bn1, v064
	.byte	W60
	.byte	N06, An1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_7_001
	.byte	N24, Fs1, v064
	.byte	W36
	.byte	N06
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N06, Cn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	PATT
	.4byte	mus_sealed_chamber_7_004
	.byte	PATT
	.4byte	mus_sealed_chamber_7_005
	.byte	PATT
	.4byte	mus_sealed_chamber_7_006
	.byte	N36, Fs1, v064
	.byte	W36
	.byte	N06, Cn1
	.byte	W12
	.byte	N12, Fs1
	.byte	W12
	.byte	N06, Cn1
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_7_007
	.byte	PATT
	.4byte	mus_sealed_chamber_7_000
	.byte	PATT
	.4byte	mus_sealed_chamber_7_001
	.byte	PATT
	.4byte	mus_sealed_chamber_7_002
	.byte	GOTO
	.4byte	mus_sealed_chamber_7_B1
	.byte	FINE

mus_sealed_chamber_8: @ 0x088AE353
	.byte	KEYSH, 0
mus_sealed_chamber_8_B1:
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 100
	.byte	PAN, 47
	.byte	N12, Bn3, v024
	.byte	W12
	.byte	Dn4, v028
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Dn4, v036
	.byte	W12
	.byte	Bn3, v040
	.byte	W12
	.byte	Dn4, v044
	.byte	W12
mus_sealed_chamber_8_000:
	.byte	N12, Bn3, v048
	.byte	W12
	.byte	Dn4, v052
	.byte	W12
	.byte	Bn3, v056
	.byte	W12
	.byte	Dn4, v060
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Dn4, v068
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_001:
	.byte	N12, As3, v072
	.byte	W12
	.byte	Cn4, v068
	.byte	W12
	.byte	As3, v064
	.byte	W12
	.byte	Cn4, v060
	.byte	W12
	.byte	As3, v056
	.byte	W12
	.byte	Cn4, v048
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_002:
	.byte	N12, As3, v044
	.byte	W12
	.byte	Cn4, v040
	.byte	W12
	.byte	As3, v036
	.byte	W12
	.byte	Cn4, v028
	.byte	W12
	.byte	As3, v024
	.byte	W12
	.byte	Cn4, v020
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_003:
	.byte	N12, Bn3, v032
	.byte	W12
	.byte	Dn4, v068
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_004:
	.byte	N12, Bn3, v052
	.byte	W12
	.byte	Dn4, v064
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Bn3, v036
	.byte	W12
	.byte	Dn4, v048
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_005:
	.byte	N12, As3, v064
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	As3, v032
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_006:
	.byte	N12, As3, v052
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	As3, v032
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	As3, v036
	.byte	W12
	.byte	Cn4, v048
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_007:
	.byte	N12, Fs3, v064
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Fs3, v032
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	PEND
mus_sealed_chamber_8_008:
	.byte	N12, Gn3, v052
	.byte	W12
	.byte	Bn3, v064
	.byte	W12
	.byte	Gn3, v032
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Gn3, v036
	.byte	W12
	.byte	Bn3, v048
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_sealed_chamber_8_005
	.byte	PATT
	.4byte	mus_sealed_chamber_8_006
mus_sealed_chamber_8_009:
	.byte	N12, Bn3, v024
	.byte	W12
	.byte	Dn4, v028
	.byte	W12
	.byte	Bn3, v032
	.byte	W12
	.byte	Dn4, v036
	.byte	W12
	.byte	Bn3, v040
	.byte	W12
	.byte	Dn4, v044
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_sealed_chamber_8_000
	.byte	N12, As3, v076
	.byte	W12
	.byte	Cn4, v072
	.byte	W12
	.byte	As3, v068
	.byte	W12
	.byte	Cn4, v060
	.byte	W12
	.byte	As3, v056
	.byte	W12
	.byte	Cn4, v052
	.byte	W12
	.byte	As3, v044
	.byte	W12
	.byte	Cn4, v040
	.byte	W12
	.byte	As3, v036
	.byte	W12
	.byte	Cn4, v032
	.byte	W12
	.byte	As3, v024
	.byte	W12
	.byte	Cn4, v020
	.byte	W12
	.byte	PATT
	.4byte	mus_sealed_chamber_8_003
	.byte	PATT
	.4byte	mus_sealed_chamber_8_004
	.byte	PATT
	.4byte	mus_sealed_chamber_8_005
	.byte	PATT
	.4byte	mus_sealed_chamber_8_006
	.byte	PATT
	.4byte	mus_sealed_chamber_8_007
	.byte	PATT
	.4byte	mus_sealed_chamber_8_008
	.byte	PATT
	.4byte	mus_sealed_chamber_8_005
	.byte	PATT
	.4byte	mus_sealed_chamber_8_006
	.byte	PATT
	.4byte	mus_sealed_chamber_8_009
	.byte	PATT
	.4byte	mus_sealed_chamber_8_000
	.byte	PATT
	.4byte	mus_sealed_chamber_8_001
	.byte	PATT
	.4byte	mus_sealed_chamber_8_002
	.byte	GOTO
	.4byte	mus_sealed_chamber_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_sealed_chamber
mus_sealed_chamber: @ 0x088AE4A4
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_sealed_chamber  @ tone
	.4byte 0x088ADCBC, 0x088ADD9E, 0x088ADF54, 0x088AE0AA, 0x088AE160, 0x088AE210, 0x088AE23B, 0x088AE353  @ parts
