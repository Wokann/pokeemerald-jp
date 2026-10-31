.include "sound/MPlayDef.s"

	.section .rodata

mus_poke_mart_1: @ 0x0888BF8C
	.byte	KEYSH, 0
	.byte	TEMPO, 86
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	VOL, 53
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N06, Bn5, v112
	.byte	W12
	.byte	N03, An5, v088
	.byte	W03
	.byte	Gn5
	.byte	W03
	.byte	Fn5, v084
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	Dn5, v076
	.byte	W03
	.byte	Cn5
	.byte	W03
	.byte	Bn4
	.byte	W03
	.byte	An4
	.byte	W03
	.byte	Gn4, v072
	.byte	W03
	.byte	Fn4
	.byte	W03
	.byte	En4
	.byte	W03
	.byte	Dn4
	.byte	W03
	.byte	Cn4, v068
	.byte	W03
	.byte	Bn3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Gn3
	.byte	W03
	.byte	Fn3
	.byte	W04
	.byte	VOL, 79
	.byte	W08
	.byte	VOICE, 17
	.byte	N04, Fs3, v112
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	As3
	.byte	W08
mus_poke_mart_1_B1:
	.byte	VOICE, 17
	.byte	VOL, 83
	.byte	N08, Cs4, v120
	.byte	W08
	.byte	Cs4, v032
	.byte	W08
	.byte	N04, Fs3, v112
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N32, Bn3, v112
	.byte	W24
	.byte	MOD, 8
	.byte	W08
	.byte	0
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4, v120
	.byte	W16
	.byte	Dn4, v112
	.byte	W08
	.byte	Ds4
	.byte	W16
	.byte	N16, En4
	.byte	W16
	.byte	N02, Ds4, v080
	.byte	W02
	.byte	Cs4
	.byte	W02
	.byte	Bn3
	.byte	W02
	.byte	As3, v076
	.byte	W02
	.byte	An3, v072
	.byte	W02
	.byte	Gn3
	.byte	W02
	.byte	Fn3
	.byte	W04
	.byte	N04, Ds4, v112
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	N08, Fs4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Cs4, v032
	.byte	W08
	.byte	N04, Fs3, v112
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N32, Bn3, v112
	.byte	W24
	.byte	MOD, 8
	.byte	W08
	.byte	0
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	Ds4
	.byte	W12
	.byte	N04, Gn4, v068
	.byte	W04
	.byte	N16, Gs4, v112
	.byte	W16
	.byte	N02, Gn4, v084
	.byte	W02
	.byte	Fn4
	.byte	W02
	.byte	En4, v080
	.byte	W02
	.byte	Dn4, v076
	.byte	W02
	.byte	Cn4
	.byte	W02
	.byte	Bn3, v072
	.byte	W06
	.byte	N04, En4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N04, Gs3, v112
	.byte	W08
	.byte	N08, En4
	.byte	W08
	.byte	En4, v032
	.byte	W08
	.byte	N40, Cs4, v112
	.byte	W32
	.byte	MOD, 8
	.byte	W08
	.byte	0
	.byte	N02, Bn3, v080
	.byte	W02
	.byte	As3, v076
	.byte	W02
	.byte	Gs3, v072
	.byte	W02
	.byte	Fs3, v064
	.byte	W02
	.byte	En3, v056
	.byte	W02
	.byte	Ds3
	.byte	W06
	.byte	W24
	.byte	N24, Gs3, v112
	.byte	W24
	.byte	As3
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	N40, Ds4
	.byte	W40
	.byte	MOD, 8
	.byte	N04, En4
	.byte	W04
	.byte	Ds4
	.byte	W04
	.byte	MOD, 0
	.byte	N24, Cs4
	.byte	W24
	.byte	N08, Bn3
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	N10, Cs4
	.byte	W10
	.byte	N02, Cn4, v080
	.byte	W02
	.byte	Bn3, v076
	.byte	W02
	.byte	An3, v072
	.byte	W02
	.byte	Gn3, v064
	.byte	W02
	.byte	Fn3, v056
	.byte	W02
	.byte	En3
	.byte	W04
	.byte	VOL, 83
	.byte	N02, Cs3, v076
	.byte	W02
	.byte	Ds3
	.byte	W02
	.byte	En3, v080
	.byte	W02
	.byte	Fs3
	.byte	W02
	.byte	Gs3
	.byte	W02
	.byte	As3, v084
	.byte	W02
	.byte	Bn3
	.byte	W02
	.byte	Cs4, v088
	.byte	W02
	.byte	Ds4
	.byte	W02
	.byte	En4
	.byte	W02
	.byte	Fs4, v092
	.byte	W02
	.byte	Gs4
	.byte	W02
	.byte	As4
	.byte	W02
	.byte	VOICE, 1
	.byte	N02, Bn4
	.byte	W02
	.byte	N04, Cn5, v096
	.byte	W04
	.byte	N16, Bn4
	.byte	W16
	.byte	N08, Fs4, v112
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	N20, Cs4
	.byte	W20
	.byte	N04, Dn4
	.byte	W04
	.byte	N16, Ds4
	.byte	W16
	.byte	N32, Bn3
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W40
	.byte	En4
	.byte	W24
	.byte	Ds4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	En4, v032
	.byte	W08
	.byte	Fs4, v112
	.byte	W08
	.byte	Cs4
	.byte	N08, Fs4, v032
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Fs3, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N32, Bn3, v112
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W36
	.byte	N04, Gn4
	.byte	W04
	.byte	N08, Gs4
	.byte	W24
	.byte	Fs4
	.byte	W16
	.byte	N04, Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	Gs3, v112
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	En4, v032
	.byte	W08
	.byte	N56, Cs4, v112
	.byte	W56
	.byte	N08, Cs4, v032
	.byte	W24
	.byte	Gs3, v088
	.byte	W10
	.byte	N06, Gn3
	.byte	W06
	.byte	N04, Gs3
	.byte	W08
	.byte	N08, As3, v096
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N04, As3
	.byte	W08
	.byte	N08, Bn3, v112
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	N04, Bn3
	.byte	W08
	.byte	N40, Ds4
	.byte	W40
	.byte	N04, En4
	.byte	W04
	.byte	Ds4
	.byte	W04
	.byte	N24, Cs4
	.byte	W24
	.byte	N08, Bn3
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Cs4
	.byte	W72
	.byte	VOICE, 17
	.byte	VOL, 79
	.byte	N08, Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	Cs4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	N04, Ds4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	N08, As4
	.byte	W08
	.byte	W24
	.byte	Gn4
	.byte	W08
	.byte	Gn4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Cs4, v112
	.byte	W08
	.byte	Cs4, v032
	.byte	W16
	.byte	VOICE, 1
	.byte	VOL, 78
	.byte	N20, Cs4, v112
	.byte	W20
	.byte	N04, Dn4
	.byte	W04
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N24, Bn3, v112
	.byte	W24
	.byte	N08, As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	N32, Cs4, v112
	.byte	W08
	.byte	W24
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N24, Bn3, v112
	.byte	W24
	.byte	N08, As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	Cs4, v112
	.byte	W08
	.byte	VOICE, 17
	.byte	VOL, 79
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	N16, Ds4, v112
	.byte	W16
	.byte	N08, Dn4
	.byte	W08
	.byte	N04, Ds4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	N08, As4
	.byte	W08
	.byte	As4, v032
	.byte	W24
	.byte	Gn4, v112
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	N04, Gn4
	.byte	W08
	.byte	N08, Gs4
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	N04, Gs4
	.byte	W08
	.byte	N08, As4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N04, As4
	.byte	W08
	.byte	VOICE, 1
	.byte	VOL, 80
	.byte	N24
	.byte	W24
	.byte	N08, Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	Gs4, v112
	.byte	W08
	.byte	Gs4, v032
	.byte	W16
	.byte	Gn4, v112
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Gs4, v032
	.byte	W08
	.byte	N32, As4, v112
	.byte	W08
	.byte	W24
	.byte	N08, Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	N24, Gs4, v112
	.byte	W24
	.byte	N08, Cs5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	As4, v112
	.byte	W08
	.byte	VOICE, 17
	.byte	VOL, 43
	.byte	N92, Bn5
	.byte	W04
	.byte	VOL, 42
	.byte	W03
	.byte	38
	.byte	W04
	.byte	27
	.byte	W04
	.byte	17
	.byte	W04
	.byte	14
	.byte	W04
	.byte	12
	.byte	W04
	.byte	10
	.byte	W12
	.byte	12
	.byte	W04
	.byte	16
	.byte	W04
	.byte	18
	.byte	W04
	.byte	24
	.byte	W04
	.byte	29
	.byte	W04
	.byte	37
	.byte	W04
	.byte	43
	.byte	W01
	.byte	43
	.byte	W08
	.byte	MOD, 4
	.byte	W20
	.byte	N04, As5
	.byte	W04
	.byte	MOD, 0
	.byte	N72, Bn5
	.byte	W04
	.byte	VOL, 42
	.byte	W03
	.byte	38
	.byte	W04
	.byte	27
	.byte	W04
	.byte	17
	.byte	W04
	.byte	14
	.byte	W04
	.byte	12
	.byte	W04
	.byte	10
	.byte	W12
	.byte	12
	.byte	W04
	.byte	16
	.byte	W04
	.byte	18
	.byte	W04
	.byte	24
	.byte	W04
	.byte	29
	.byte	W04
	.byte	37
	.byte	W04
	.byte	43
	.byte	W01
	.byte	43
	.byte	W08
	.byte	MOD, 4
	.byte	N08, Gs5
	.byte	W08
	.byte	As5
	.byte	W08
	.byte	Bn5
	.byte	W08
	.byte	MOD, 0
	.byte	N72, As5
	.byte	W04
	.byte	VOL, 42
	.byte	W03
	.byte	38
	.byte	W04
	.byte	27
	.byte	W04
	.byte	17
	.byte	W04
	.byte	14
	.byte	W04
	.byte	12
	.byte	W04
	.byte	10
	.byte	W12
	.byte	12
	.byte	W04
	.byte	16
	.byte	W04
	.byte	18
	.byte	W04
	.byte	24
	.byte	W04
	.byte	29
	.byte	W04
	.byte	37
	.byte	W04
	.byte	43
	.byte	W01
	.byte	43
	.byte	W08
	.byte	MOD, 4
	.byte	N08, Gs5
	.byte	W08
	.byte	N04, As5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	MOD, 0
	.byte	N24, Fs5
	.byte	W24
	.byte	VOICE, 1
	.byte	VOL, 75
	.byte	N08, En5, v084
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	Gs4, v080
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Fs4, v076
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Gs3, v084
	.byte	W08
	.byte	As3, v096
	.byte	W08
	.byte	GOTO
	.4byte	mus_poke_mart_1_B1
	.byte	FINE

mus_poke_mart_2: @ 0x0888C30C
	.byte	KEYSH, 0
	.byte	VOICE, 87
	.byte	PAN, 64
	.byte	XCMD, xIECV, 12
	.byte	xIECL, 8
	.byte	BENDR, 12
	.byte	VOL, 29
	.byte	BEND, 64
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W72
	.byte	N04, Fs3, v112
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	As3
	.byte	W08
mus_poke_mart_2_B1:
	.byte	N08, Cs4, v120
	.byte	W08
	.byte	Cs4, v032
	.byte	W08
	.byte	N04, Fs3, v112
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N32, Bn3, v112
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4, v120
	.byte	W16
	.byte	Dn4, v112
	.byte	W08
	.byte	Ds4
	.byte	W16
	.byte	N16, En4
	.byte	W16
	.byte	N02, Ds4, v080
	.byte	W02
	.byte	Cs4
	.byte	W02
	.byte	Bn3
	.byte	W02
	.byte	As3, v076
	.byte	W02
	.byte	An3, v072
	.byte	W02
	.byte	Gn3
	.byte	W02
	.byte	Fn3
	.byte	W04
	.byte	N04, Ds4, v112
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	N08, Fs4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Cs4, v032
	.byte	W08
	.byte	N04, Fs3, v112
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N32, Bn3, v112
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	Ds4
	.byte	W12
	.byte	N04, Gn4, v068
	.byte	W04
	.byte	N16, Gs4, v112
	.byte	W16
	.byte	N02, Gn4, v084
	.byte	W02
	.byte	Fn4
	.byte	W02
	.byte	En4, v080
	.byte	W02
	.byte	Dn4, v076
	.byte	W02
	.byte	Cn4
	.byte	W02
	.byte	Bn3, v072
	.byte	W06
	.byte	N04, En4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N04, Gs3, v112
	.byte	W08
	.byte	N08, En4
	.byte	W08
	.byte	En4, v032
	.byte	W08
	.byte	N40, Cs4, v112
	.byte	W40
	.byte	N02, Bn3, v080
	.byte	W02
	.byte	As3, v076
	.byte	W02
	.byte	Gs3, v072
	.byte	W02
	.byte	Fs3, v064
	.byte	W02
	.byte	En3, v056
	.byte	W02
	.byte	Ds3
	.byte	W06
	.byte	W24
	.byte	N24, Gs3, v112
	.byte	W24
	.byte	As3
	.byte	W24
	.byte	Bn3
	.byte	W24
mus_poke_mart_2_000:
	.byte	N40, Ds4, v112
	.byte	W40
	.byte	N04, En4
	.byte	W04
	.byte	Ds4
	.byte	W04
	.byte	N24, Cs4
	.byte	W24
	.byte	N08, Bn3
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	PEND
	.byte	N10, Cs4
	.byte	W10
	.byte	N02, Cn4, v080
	.byte	W02
	.byte	Bn3, v076
	.byte	W02
	.byte	An3, v072
	.byte	W02
	.byte	Gn3, v064
	.byte	W02
	.byte	Fn3, v056
	.byte	W02
	.byte	En3
	.byte	W04
	.byte	Cs3, v076
	.byte	W02
	.byte	Ds3
	.byte	W02
	.byte	En3, v080
	.byte	W02
	.byte	Fs3
	.byte	W02
	.byte	Gs3
	.byte	W02
	.byte	As3, v084
	.byte	W02
	.byte	Bn3
	.byte	W02
	.byte	Cs4, v088
	.byte	W02
	.byte	Ds4
	.byte	W02
	.byte	En4
	.byte	W02
	.byte	Fs4, v092
	.byte	W02
	.byte	Gs4
	.byte	W02
	.byte	BEND, 64
	.byte	N02, As4
	.byte	W02
	.byte	Bn4
	.byte	W02
	.byte	N04, Cn5, v096
	.byte	W04
	.byte	N16, Bn4
	.byte	W16
	.byte	N08, Fs4, v112
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	N20, Cs4
	.byte	W20
	.byte	N04, Dn4
	.byte	W04
	.byte	N16, Ds4
	.byte	W16
	.byte	N32, Bn3
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W40
	.byte	En4
	.byte	W24
	.byte	Ds4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	En4, v032
	.byte	W08
	.byte	Fs4, v112
	.byte	W08
	.byte	Cs4
	.byte	N08, Fs4, v032
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Fs3, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N32, Bn3, v112
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W36
	.byte	N04, Gn4
	.byte	W04
	.byte	N08, Gs4
	.byte	W24
	.byte	Fs4
	.byte	W16
	.byte	N04, Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	Gs3, v112
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	En4, v032
	.byte	W08
	.byte	N56, Cs4, v112
	.byte	W56
	.byte	N08, Cs4, v032
	.byte	W24
	.byte	Gs3, v088
	.byte	W10
	.byte	N06, Gn3
	.byte	W06
	.byte	N04, Gs3
	.byte	W08
	.byte	N08, As3, v096
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N04, As3
	.byte	W08
	.byte	N08, Bn3, v112
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	N04, Bn3
	.byte	W08
	.byte	PATT
	.4byte	mus_poke_mart_2_000
	.byte	N08, Cs4, v112
	.byte	W72
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	Cs4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	N04, Ds4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	N08, As4
	.byte	W08
	.byte	W24
	.byte	Gn4
	.byte	W08
	.byte	Gn4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Cs4, v112
	.byte	W08
	.byte	Cs4, v032
	.byte	W16
	.byte	N20, Cs4, v112
	.byte	W20
	.byte	N04, Dn4
	.byte	W04
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N24, Bn3, v112
	.byte	W24
	.byte	N08, As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	N32, Cs4, v112
	.byte	W08
	.byte	W24
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N24, Bn3, v112
	.byte	W24
	.byte	N08, As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	Cs4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W16
	.byte	N16, Ds4, v112
	.byte	W16
	.byte	N08, Dn4
	.byte	W08
	.byte	N04, Ds4
	.byte	W08
	.byte	N08, Dn4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	As4, v032
	.byte	W24
	.byte	Gn4, v112
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	N04, Gn4
	.byte	W08
	.byte	N08, Gs4
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	N04, Gs4
	.byte	W08
	.byte	N08, As4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N04, As4
	.byte	W08
	.byte	N24
	.byte	W24
	.byte	N08, Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	Gs4, v112
	.byte	W08
	.byte	Gs4, v032
	.byte	W16
	.byte	Gn4, v112
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Gs4, v032
	.byte	W08
	.byte	N32, As4, v112
	.byte	W08
	.byte	W24
	.byte	N08, Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	N24, Gs4, v112
	.byte	W24
	.byte	N08, Cs5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	As4, v112
	.byte	W08
	.byte	BEND, 64
	.byte	N92, Bn5
	.byte	W92
	.byte	N04, As5
	.byte	W04
	.byte	N72, Bn5
	.byte	W72
	.byte	N08, Gs5
	.byte	W08
	.byte	As5
	.byte	W08
	.byte	Bn5
	.byte	W08
	.byte	N72, As5
	.byte	W72
	.byte	N08, Gs5
	.byte	W08
	.byte	N04, As5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	N24, Fs5
	.byte	W24
	.byte	N08, En6
	.byte	W08
	.byte	Cs6
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	As5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	Fs5
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	GOTO
	.4byte	mus_poke_mart_2_B1
	.byte	FINE

mus_poke_mart_3: @ 0x0888C5B6
	.byte	KEYSH, 0
	.byte	VOICE, 35
	.byte	VOL, 85
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
mus_poke_mart_3_B1:
	.byte	PAN, 64
	.byte	N08, Bn0, v127
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N08, Ds3, v048
	.byte	W08
	.byte	Ds3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Bn0, v120
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Ds3, v048
	.byte	W04
	.byte	N08, Ds3, v016
	.byte	W20
	.byte	PEND
	.byte	PAN, 64
	.byte	N08, Bn0, v127
	.byte	W08
	.byte	Bn0, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N08, Ds3, v048
	.byte	W08
	.byte	Ds3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Bn0, v120
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Ds3, v048
	.byte	W04
	.byte	N08, Ds3, v016
	.byte	W20
	.byte	PAN, 64
	.byte	N08, Bn0, v127
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N08, Ds3, v048
	.byte	W08
	.byte	Ds3, v016
	.byte	W08
	.byte	N04, Bn2, v064
	.byte	W04
	.byte	Bn2, v032
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Bn0, v120
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Ds3, v048
	.byte	W04
	.byte	N08, Ds3, v016
	.byte	W20
	.byte	PAN, 64
	.byte	N08, Bn0, v127
	.byte	W08
	.byte	Bn0, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N08, Ds3, v048
	.byte	W08
	.byte	Ds3, v016
	.byte	W08
	.byte	N04, Bn2, v064
	.byte	W04
	.byte	Bn2, v032
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Bn0, v120
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Ds3, v048
	.byte	W04
	.byte	N08, Ds3, v016
	.byte	W20
	.byte	PAN, 64
	.byte	N08, En1, v127
	.byte	W08
	.byte	En1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N08, Gs3, v052
	.byte	W08
	.byte	Gs3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, En1, v120
	.byte	W08
	.byte	En1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Gs3, v048
	.byte	W04
	.byte	Gs3, v016
	.byte	W04
	.byte	En3, v048
	.byte	W04
	.byte	En3, v016
	.byte	W04
	.byte	Gs3, v048
	.byte	W04
	.byte	Gs3, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Cs1, v127
	.byte	W08
	.byte	Cs1, v032
	.byte	W08
	.byte	N04, Cs1, v108
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N08, En3, v048
	.byte	W08
	.byte	En3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Cs1, v120
	.byte	W08
	.byte	Cs1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, En3, v048
	.byte	W04
	.byte	N08, En3, v016
	.byte	W20
mus_poke_mart_3_000:
	.byte	PAN, 64
	.byte	N08, Fs1, v127
	.byte	W08
	.byte	Fs1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N08, Cs3, v048
	.byte	W08
	.byte	Cs3, v016
	.byte	W08
	.byte	N04, Cs3, v048
	.byte	W04
	.byte	Cs3, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Fs1, v120
	.byte	W08
	.byte	Fs1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Cs3, v048
	.byte	W04
	.byte	N08, Cs3, v016
	.byte	W20
	.byte	PEND
	.byte	PAN, 64
	.byte	N08, Fs1, v127
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Fs1, v100
	.byte	W04
	.byte	Fs1, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N04, As3, v080
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	Fs3, v072
	.byte	W04
	.byte	Fs3, v032
	.byte	W04
	.byte	As3, v080
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Fs1, v120
	.byte	W08
	.byte	PAN, 32
	.byte	N08, As3, v084
	.byte	W08
	.byte	As3, v032
	.byte	W08
	.byte	N04, Bn3, v084
	.byte	W04
	.byte	N08, Bn3, v032
	.byte	W12
	.byte	N04, Cs4, v084
	.byte	W04
	.byte	Cs4, v032
	.byte	W04
	.byte	PATT
	.4byte	mus_poke_mart_3_B1
	.byte	PAN, 64
	.byte	N08, Bn0, v127
	.byte	W08
	.byte	Bn0, v032
	.byte	W08
	.byte	N04, Bn0, v116
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N08, Ds3, v052
	.byte	W08
	.byte	Ds3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Bn0, v120
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Ds3, v048
	.byte	W04
	.byte	N08, Ds3, v016
	.byte	W20
	.byte	PATT
	.4byte	mus_poke_mart_3_B1
	.byte	PAN, 64
	.byte	N08, Bn0, v127
	.byte	W08
	.byte	Bn0, v032
	.byte	W08
	.byte	N04, Bn0, v116
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N08, Ds3, v048
	.byte	W08
	.byte	Ds3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Bn0, v120
	.byte	W08
	.byte	Bn0, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Ds3, v048
	.byte	W04
	.byte	N08, Ds3, v016
	.byte	W20
	.byte	PAN, 64
	.byte	N08, En1, v127
	.byte	W08
	.byte	En1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N08, Gs3, v048
	.byte	W08
	.byte	Gs3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, En1, v120
	.byte	W08
	.byte	En1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, Gs3, v048
	.byte	W04
	.byte	Gs3, v016
	.byte	W04
	.byte	En3, v048
	.byte	W04
	.byte	En3, v016
	.byte	W04
	.byte	Gs3, v048
	.byte	W04
	.byte	Gs3, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Cs1, v127
	.byte	W08
	.byte	Cs1, v032
	.byte	W08
	.byte	N04, Cs1, v120
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N08, En3, v048
	.byte	W08
	.byte	En3, v016
	.byte	W08
	.byte	N04, Bn2, v048
	.byte	W04
	.byte	Bn2, v016
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Cs1, v127
	.byte	W08
	.byte	Cs1, v032
	.byte	W16
	.byte	PAN, 32
	.byte	N04, En3, v048
	.byte	W04
	.byte	N08, En3, v016
	.byte	W20
	.byte	PATT
	.4byte	mus_poke_mart_3_000
	.byte	PAN, 64
	.byte	N08, Fs1, v127
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Fs1, v096
	.byte	W04
	.byte	Fs1, v032
	.byte	W04
	.byte	PAN, 32
	.byte	N04, As3, v080
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	Fs3, v072
	.byte	W04
	.byte	Fs3, v032
	.byte	W04
	.byte	As3, v076
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Fs1, v120
	.byte	W08
	.byte	PAN, 32
	.byte	N08, As3, v080
	.byte	W08
	.byte	As3, v032
	.byte	W08
	.byte	N04, Bn3, v080
	.byte	W04
	.byte	N08, Bn3, v032
	.byte	W12
	.byte	N04, Cs4, v080
	.byte	W04
	.byte	Cs4, v032
	.byte	W04
	.byte	PAN, 64
	.byte	N08, Ds1, v127
	.byte	W08
	.byte	Ds1, v032
	.byte	W16
	.byte	Ds1, v120
	.byte	W08
	.byte	Ds1, v032
	.byte	W16
	.byte	N24, As0, v116
	.byte	W24
	.byte	N08, As0, v032
	.byte	W16
	.byte	Ds1, v124
	.byte	W08
	.byte	Ds1, v032
	.byte	W16
	.byte	Ds1, v112
	.byte	W08
	.byte	Ds1, v032
	.byte	W16
	.byte	Ds1, v112
	.byte	W08
	.byte	Gn1, v120
	.byte	W08
	.byte	Gn1, v032
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	Cs1
	.byte	W08
	.byte	Cs1, v032
	.byte	W08
	.byte	As0, v112
	.byte	W08
	.byte	N16, Gs1, v127
	.byte	W16
	.byte	N08, Bn1, v112
	.byte	W08
	.byte	Ds2
	.byte	W08
	.byte	Ds2, v032
	.byte	W08
	.byte	N24, Gn1, v120
	.byte	W24
	.byte	N08, Bn1, v112
	.byte	W08
	.byte	Ds2
	.byte	W08
	.byte	Ds2, v032
	.byte	W16
	.byte	N16, Fs1, v127
	.byte	W16
	.byte	N08, Gs1, v112
	.byte	W08
	.byte	Fs1
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N32, Fn1, v112
	.byte	W32
	.byte	N08, Ds1, v120
	.byte	W08
	.byte	Ds1, v032
	.byte	W08
	.byte	Fs1, v112
	.byte	W08
	.byte	Gn1, v127
	.byte	W08
	.byte	Gn1, v032
	.byte	W16
	.byte	Gn1, v112
	.byte	W08
	.byte	Gn1, v032
	.byte	W16
	.byte	N16, Ds1, v112
	.byte	W16
	.byte	N08, As0, v120
	.byte	W08
	.byte	Gn1, v112
	.byte	W08
	.byte	Gn1, v032
	.byte	W08
	.byte	Ds1, v124
	.byte	W08
	.byte	Ds1, v032
	.byte	W16
	.byte	As1, v116
	.byte	W08
	.byte	As1, v032
	.byte	W16
	.byte	As1, v112
	.byte	W08
	.byte	Ds2
	.byte	W08
	.byte	Ds2, v032
	.byte	W08
	.byte	As1, v112
	.byte	W08
	.byte	Gn1, v120
	.byte	W08
	.byte	Gn1, v032
	.byte	W08
	.byte	Ds1, v112
	.byte	W08
	.byte	N16, Gs1, v127
	.byte	W16
	.byte	N08, Bn1, v112
	.byte	W08
	.byte	Ds2
	.byte	W08
	.byte	Ds2, v032
	.byte	W08
	.byte	N16, Gn1, v120
	.byte	W16
	.byte	N08, Gn1, v032
	.byte	W08
	.byte	Bn1, v112
	.byte	W08
	.byte	N24, Ds2
	.byte	W24
	.byte	N16, Fs1, v127
	.byte	W16
	.byte	N08, Gs1, v112
	.byte	W08
	.byte	Fs1
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N32, Fn1, v120
	.byte	W32
	.byte	N08, Ds1, v112
	.byte	W08
	.byte	Ds1, v032
	.byte	W08
	.byte	Fn1, v112
	.byte	W08
	.byte	En1, v127
	.byte	W08
	.byte	En1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, En1, v112
	.byte	W08
	.byte	En1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, En1, v120
	.byte	W08
	.byte	En1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, En1, v112
	.byte	W08
	.byte	En1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, Fn1, v127
	.byte	W08
	.byte	Fn1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, Fn1, v112
	.byte	W08
	.byte	Fn1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, Fn1, v120
	.byte	W08
	.byte	Fn1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, Fn1, v112
	.byte	W08
	.byte	Fn1, v032
	.byte	W08
	.byte	N04, Bn0, v112
	.byte	W04
	.byte	Bn0, v032
	.byte	W04
	.byte	N08, Fs1, v127
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Cs1, v112
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	N08, Fs1, v112
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Cs1, v112
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	N08, Fs1, v120
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Cs1, v112
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	N08, Fs1, v112
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Cs1, v112
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	N08, Fs1, v127
	.byte	W08
	.byte	Fs1, v032
	.byte	W08
	.byte	N04, Fs1, v112
	.byte	W04
	.byte	Fs1, v032
	.byte	W04
	.byte	N08, En1, v112
	.byte	W08
	.byte	En1, v032
	.byte	W08
	.byte	N04, Cs1, v112
	.byte	W04
	.byte	Cs1, v032
	.byte	W04
	.byte	N08, As0, v120
	.byte	W08
	.byte	As0, v032
	.byte	W08
	.byte	N04, Gs0, v112
	.byte	W04
	.byte	Gs0, v032
	.byte	W04
	.byte	N08, Fs0, v112
	.byte	W08
	.byte	Fs0, v032
	.byte	W08
	.byte	As0, v112
	.byte	W08
	.byte	GOTO
	.4byte	mus_poke_mart_3_B1
	.byte	FINE

mus_poke_mart_4: @ 0x0888CA3E
	.byte	KEYSH, 0
	.byte	VOICE, 46
	.byte	PAN, 64
	.byte	VOL, 43
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
mus_poke_mart_4_B1:
	.byte	PAN, 64
	.byte	BEND, 64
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
	.byte	N04, Bn2, v112
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Fn5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	Fs5
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	PAN, 127
	.byte	BEND, 68
	.byte	W24
	.byte	N08, En6, v056
	.byte	W08
	.byte	Cs6
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	As5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	Fs5
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	GOTO
	.4byte	mus_poke_mart_4_B1
	.byte	FINE

mus_poke_mart_5: @ 0x0888CACF
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	PAN, 0
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 54
	.byte	BEND, 64
	.byte	W96
	.byte	W96
	.byte	W40
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 12
	.byte	W56
	.byte	W96
mus_poke_mart_5_B1:
	.byte	W24
	.byte	N08, Fs3, v112
	.byte	W08
	.byte	Fs3, v032
	.byte	W08
	.byte	N04, Ds3, v112
	.byte	W04
	.byte	Ds3, v032
	.byte	W28
	.byte	Fs3, v112
	.byte	W04
	.byte	N08, Fs3, v032
	.byte	W20
mus_poke_mart_5_000:
	.byte	W24
	.byte	N08, Gn3, v112
	.byte	W08
	.byte	Gn3, v032
	.byte	W08
	.byte	N04, Ds3, v112
	.byte	W04
	.byte	Ds3, v032
	.byte	W28
	.byte	Gn3, v112
	.byte	W04
	.byte	Gn3, v032
	.byte	W20
	.byte	PEND
mus_poke_mart_5_001:
	.byte	W24
	.byte	N08, Gs3, v112
	.byte	W08
	.byte	Gs3, v032
	.byte	W08
	.byte	N04, Ds3, v112
	.byte	W04
	.byte	Ds3, v032
	.byte	W28
	.byte	Gs3, v112
	.byte	W04
	.byte	Gs3, v032
	.byte	W20
	.byte	PEND
mus_poke_mart_5_002:
	.byte	W24
	.byte	N08, An3, v112
	.byte	W08
	.byte	An3, v032
	.byte	W08
	.byte	N04, Ds3, v112
	.byte	W04
	.byte	Ds3, v032
	.byte	W28
	.byte	An3, v112
	.byte	W04
	.byte	An3, v032
	.byte	W20
	.byte	PEND
mus_poke_mart_5_003:
	.byte	W24
	.byte	N08, Bn3, v112
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	N04, Gs3, v112
	.byte	W04
	.byte	Gs3, v032
	.byte	W28
	.byte	Bn3, v112
	.byte	W04
	.byte	Bn3, v032
	.byte	W04
	.byte	Gs3, v112
	.byte	W04
	.byte	Gs3, v032
	.byte	W04
	.byte	Bn3, v112
	.byte	W04
	.byte	Bn3, v032
	.byte	W04
	.byte	PEND
	.byte	W24
	.byte	N08, Gs3, v112
	.byte	W08
	.byte	N04, Gs3, v032
	.byte	W08
	.byte	En3, v112
	.byte	W04
	.byte	En3, v032
	.byte	W28
	.byte	Gs3, v112
	.byte	W04
	.byte	Gs3, v032
	.byte	W20
	.byte	W24
	.byte	N08, As3, v112
	.byte	W08
	.byte	N04, As3, v032
	.byte	W08
	.byte	Fs3, v112
	.byte	W04
	.byte	Fs3, v032
	.byte	W28
	.byte	As3, v112
	.byte	W04
	.byte	As3, v032
	.byte	W20
	.byte	VOL, 54
	.byte	W24
	.byte	N04, Cs4, v112
	.byte	W04
	.byte	Cs4, v032
	.byte	W04
	.byte	Bn3, v112
	.byte	W04
	.byte	Bn3, v032
	.byte	W04
	.byte	Cs4, v112
	.byte	W04
	.byte	Cs4, v032
	.byte	W12
	.byte	N08, Ds4, v112
	.byte	W08
	.byte	N04, Ds4, v032
	.byte	W08
	.byte	En4, v112
	.byte	W04
	.byte	En4, v032
	.byte	W12
	.byte	Fs4, v112
	.byte	W04
	.byte	Fs4, v032
	.byte	W04
	.byte	VOL, 54
	.byte	W24
	.byte	N08, Fs3, v112
	.byte	W08
	.byte	Fs3, v032
	.byte	W08
	.byte	N04, Ds3, v112
	.byte	W04
	.byte	Ds3, v032
	.byte	W28
	.byte	Fs3, v112
	.byte	W04
	.byte	N08, Fs3, v032
	.byte	W20
	.byte	PATT
	.4byte	mus_poke_mart_5_000
	.byte	PATT
	.4byte	mus_poke_mart_5_001
	.byte	PATT
	.4byte	mus_poke_mart_5_002
	.byte	PATT
	.4byte	mus_poke_mart_5_003
	.byte	W24
	.byte	N08, Gs3, v112
	.byte	W08
	.byte	Gs3, v032
	.byte	W08
	.byte	N04, En3, v112
	.byte	W04
	.byte	En3, v032
	.byte	W28
	.byte	Gs3, v112
	.byte	W04
	.byte	Gs3, v032
	.byte	W20
	.byte	W24
	.byte	N08, As3, v112
	.byte	W08
	.byte	As3, v032
	.byte	W08
	.byte	N04, Fs3, v112
	.byte	W04
	.byte	Fs3, v032
	.byte	W28
	.byte	As3, v112
	.byte	W04
	.byte	As3, v032
	.byte	W20
	.byte	W24
	.byte	Cs4, v112
	.byte	W04
	.byte	Cs4, v032
	.byte	W04
	.byte	Bn3, v112
	.byte	W04
	.byte	Bn3, v032
	.byte	W04
	.byte	Cs4, v112
	.byte	W04
	.byte	Cs4, v032
	.byte	W12
	.byte	N08, Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N04, En4, v112
	.byte	W04
	.byte	En4, v032
	.byte	W12
	.byte	Fs4, v112
	.byte	W04
	.byte	Fs4, v032
	.byte	W04
	.byte	N08, As3, v112
	.byte	W08
	.byte	As3, v032
	.byte	W16
	.byte	As3, v112
	.byte	W08
	.byte	As3, v032
	.byte	W16
	.byte	N16, As3, v112
	.byte	W16
	.byte	N08, Fs3
	.byte	W08
	.byte	N04, As3
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	Gn3, v112
	.byte	W04
	.byte	Gn3, v032
	.byte	W04
	.byte	N08, Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W24
	.byte	As3, v112
	.byte	W08
	.byte	As3, v032
	.byte	W16
	.byte	Gn3, v112
	.byte	W08
	.byte	Gn3, v032
	.byte	W16
	.byte	Ds3, v112
	.byte	W08
	.byte	Ds3, v032
	.byte	W16
	.byte	Gs3, v112
	.byte	W08
	.byte	Gs3, v032
	.byte	W08
	.byte	Gn3, v112
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Gs3, v032
	.byte	W08
	.byte	As3, v112
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	As3, v112
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	Cs4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	Dn4, v112
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N24, Gs4, v112
	.byte	W08
	.byte	MOD, 7
	.byte	W16
	.byte	0
	.byte	N08, Ds4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	As3, v032
	.byte	W16
	.byte	As3, v112
	.byte	W08
	.byte	As3, v032
	.byte	W16
	.byte	N16, As3, v112
	.byte	W16
	.byte	N08, Fs3
	.byte	W08
	.byte	N04, As3
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	Fs3, v112
	.byte	W04
	.byte	Fs3, v032
	.byte	W04
	.byte	N08, Ds4, v112
	.byte	W08
	.byte	Ds4, v032
	.byte	W24
	.byte	As3, v112
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N04, As3
	.byte	W04
	.byte	As3, v032
	.byte	W04
	.byte	N08, Bn3, v112
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	N04, Bn3
	.byte	W04
	.byte	Bn3, v032
	.byte	W04
	.byte	N08, Cs4, v112
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	N04, Cs4
	.byte	W04
	.byte	Cs4, v032
	.byte	W04
	.byte	N24, Cs4, v112
	.byte	W12
	.byte	MOD, 8
	.byte	W12
	.byte	0
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	Bn3, v112
	.byte	W08
	.byte	Bn3, v032
	.byte	W16
	.byte	As3, v112
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Bn3, v032
	.byte	W08
	.byte	N32, Cs4, v112
	.byte	W08
	.byte	W08
	.byte	MOD, 8
	.byte	W16
	.byte	0
	.byte	N08, Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	N24, Bn3, v112
	.byte	W12
	.byte	MOD, 8
	.byte	W12
	.byte	0
	.byte	N08, En4
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds4, v032
	.byte	W08
	.byte	Cs4, v112
	.byte	W08
	.byte	BEND, 65
	.byte	N04, Bn2, v064
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Fn3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Fn4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Fn5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	Fs5
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	BEND, 64
	.byte	W24
	.byte	N08, En6, v056
	.byte	W08
	.byte	Cs6
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	As5
	.byte	W08
	.byte	Gs5
	.byte	W08
	.byte	Fs5
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	GOTO
	.4byte	mus_poke_mart_5_B1
	.byte	FINE

mus_poke_mart_6: @ 0x0888CD99
	.byte	KEYSH, 0
	.byte	VOICE, 83
	.byte	PAN, 127
	.byte	XCMD, xIECV, 12
	.byte	xIECL, 8
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 32
	.byte	BEND, 64
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
mus_poke_mart_6_B1:
	.byte	W48
	.byte	N08, Ds5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	Ds5
	.byte	W08
	.byte	Ds4
	.byte	W08
	.byte	PEND
	.byte	W96
	.byte	PATT
	.4byte	mus_poke_mart_6_B1
	.byte	W96
	.byte	W48
	.byte	N08, En5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Ds5
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	N48, Bn4
	.byte	W24
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	N24, As4
	.byte	W24
	.byte	Gs4
	.byte	W24
	.byte	N40, Fs4
	.byte	W24
	.byte	MOD, 4
	.byte	W16
	.byte	0
	.byte	N04, Gs4
	.byte	W04
	.byte	An4
	.byte	W04
	.byte	N48, Gs4
	.byte	W24
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N08, As4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	Ds5
	.byte	W08
	.byte	En5
	.byte	W08
	.byte	Fs5
	.byte	W56
mus_poke_mart_6_000:
	.byte	W48
	.byte	N08, Bn5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	Bn5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	PEND
	.byte	W96
	.byte	PATT
	.4byte	mus_poke_mart_6_000
	.byte	W96
	.byte	W48
	.byte	N08, En6, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Ds6
	.byte	W08
	.byte	Cs6
	.byte	W08
	.byte	N48, Gs5
	.byte	W24
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, Bn5, v108
	.byte	W24
	.byte	Gs5, v112
	.byte	W24
	.byte	N40, As5
	.byte	W24
	.byte	MOD, 4
	.byte	W16
	.byte	0
	.byte	N04, Bn5
	.byte	W04
	.byte	As5
	.byte	W04
	.byte	N48, Gs5
	.byte	W24
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N08, As5
	.byte	W16
	.byte	Bn5
	.byte	W08
	.byte	Cs6
	.byte	W16
	.byte	Ds6
	.byte	W08
	.byte	En6
	.byte	W48
	.byte	W96
	.byte	N04, Ds5
	.byte	W08
	.byte	Ds6
	.byte	W08
	.byte	Ds5
	.byte	W08
	.byte	Ds6
	.byte	W16
	.byte	Ds5
	.byte	W08
	.byte	Ds6
	.byte	W16
	.byte	Ds5
	.byte	W08
	.byte	Ds6
	.byte	W16
	.byte	Ds5
	.byte	W08
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N08
	.byte	W08
	.byte	N04, Ds6
	.byte	W08
	.byte	Ds5
	.byte	W08
	.byte	Ds6
	.byte	W16
	.byte	Ds5
	.byte	W08
	.byte	Ds6
	.byte	W16
	.byte	Ds5
	.byte	W08
	.byte	Ds6
	.byte	W16
	.byte	Ds5
	.byte	W08
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_poke_mart_6_B1
	.byte	FINE

mus_poke_mart_7: @ 0x0888CE82
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	PAN, 127
	.byte	VOL, 45
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N12, Ds6, v120
	.byte	W09
	.byte	PAN, 126
	.byte	W03
	.byte	124
	.byte	N03, Bn5, v108
	.byte	W02
	.byte	PAN, 119
	.byte	W01
	.byte	N03, An5
	.byte	W02
	.byte	PAN, 116
	.byte	W01
	.byte	N03, Gn5, v100
	.byte	W02
	.byte	PAN, 106
	.byte	W01
	.byte	N03, Fn5
	.byte	W03
	.byte	PAN, 99
	.byte	N03, En5, v096
	.byte	W02
	.byte	PAN, 96
	.byte	W01
	.byte	N03, Dn5
	.byte	W02
	.byte	PAN, 90
	.byte	W01
	.byte	N03, Cn5
	.byte	W02
	.byte	PAN, 85
	.byte	W01
	.byte	N03, Bn4
	.byte	W03
	.byte	PAN, 80
	.byte	N03, An4
	.byte	W02
	.byte	PAN, 76
	.byte	W01
	.byte	N03, Gn4
	.byte	W02
	.byte	PAN, 64
	.byte	W01
	.byte	N03, Fn4, v092
	.byte	W02
	.byte	PAN, 55
	.byte	W01
	.byte	N03, En4
	.byte	W03
	.byte	PAN, 53
	.byte	N03, Dn4
	.byte	W02
	.byte	PAN, 46
	.byte	W01
	.byte	N03, Cn4
	.byte	W03
	.byte	Bn3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Gn3, v088
	.byte	W03
	.byte	Fn3
	.byte	W03
	.byte	En3
	.byte	W03
	.byte	Dn3
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	Bn2
	.byte	W21
mus_poke_mart_7_B1:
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
	.byte	W96
	.byte	GOTO
	.4byte	mus_poke_mart_7_B1
	.byte	FINE

mus_poke_mart_8: @ 0x0888CF1A
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 81
	.byte	N04, Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Fs1, v112
	.byte	W08
	.byte	En1
	.byte	N04, Fs2
	.byte	W16
	.byte	Fs1, v068
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Cn1
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	En1
	.byte	N04, Fs2
	.byte	W16
	.byte	Cn1
	.byte	N04, Fs1, v068
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W16
	.byte	En1, v080
	.byte	N04, Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Cn1
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Fs1, v112
	.byte	W08
	.byte	En1
	.byte	N04, Fs2
	.byte	W16
	.byte	Fs1, v068
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	En1
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Cn1
	.byte	N04, Fs2
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	En1
	.byte	N04, Fs1, v068
	.byte	W08
	.byte	Cn1
	.byte	N04, Fs1, v112
	.byte	W16
	.byte	En1
	.byte	N04, Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Cn1
	.byte	N04, Fs1, v064
	.byte	W04
	.byte	Cn1, v080
	.byte	W04
	.byte	En1, v112
	.byte	N04, Fs1
	.byte	W08
mus_poke_mart_8_B1:
	.byte	VOL, 73
	.byte	N04, Cn1, v112
	.byte	N48, An2
	.byte	W24
	.byte	N04, En1
	.byte	W24
	.byte	Cn1
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs2, v080
	.byte	W08
mus_poke_mart_8_000:
	.byte	N04, Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	En1
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v068
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	PEND
mus_poke_mart_8_001:
	.byte	N04, Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Fs1, v112
	.byte	W08
	.byte	En1
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v068
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs2, v080
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_poke_mart_8_000
	.byte	PATT
	.4byte	mus_poke_mart_8_001
mus_poke_mart_8_002:
	.byte	N04, Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	En1
	.byte	N04, Fs1
	.byte	W16
	.byte	Cn1
	.byte	N04, Fs1, v068
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	PEND
mus_poke_mart_8_003:
	.byte	N04, Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	Fs1, v060
	.byte	W08
	.byte	Fs1, v112
	.byte	W08
	.byte	En1
	.byte	N48, An2
	.byte	W24
	.byte	N04, Cn1
	.byte	W24
	.byte	En1
	.byte	N48, An2
	.byte	W16
	.byte	N04, Cn1
	.byte	W08
	.byte	PEND
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1
	.byte	N48, An2
	.byte	W08
	.byte	N04, En1
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	En1
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Cn1
	.byte	N48, An2
	.byte	W24
	.byte	N04, En1
	.byte	W24
	.byte	Cn1
	.byte	N04, Fs1
	.byte	W16
	.byte	Fs1, v064
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W08
	.byte	Fs1, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs2, v080
	.byte	W08
	.byte	PATT
	.4byte	mus_poke_mart_8_002
	.byte	PATT
	.4byte	mus_poke_mart_8_001
	.byte	PATT
	.4byte	mus_poke_mart_8_002
	.byte	PATT
	.4byte	mus_poke_mart_8_001
	.byte	PATT
	.4byte	mus_poke_mart_8_002
	.byte	PATT
	.4byte	mus_poke_mart_8_003
	.byte	N04, Cn1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1
	.byte	N48, An2
	.byte	W16
	.byte	N04, Cn1
	.byte	W08
	.byte	En1
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	N04
	.byte	N04, Fs2
	.byte	W08
	.byte	En1
	.byte	N04, Fs2, v064
	.byte	W08
	.byte	Cn1, v112
	.byte	N04, Fs1
	.byte	W08
	.byte	En1
	.byte	N04, Fs2
	.byte	W16
	.byte	Cn1
	.byte	N04, Fs2
	.byte	W08
	.byte	En1
	.byte	N24, As1
	.byte	W16
	.byte	N04, Cn1
	.byte	W08
	.byte	En1
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Cn1
	.byte	N24, As1
	.byte	W24
	.byte	N04, Dn3, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	En3
	.byte	W08
	.byte	N48, An2, v112
	.byte	N04, Dn3, v064
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	En3
	.byte	W08
	.byte	Fs2, v112
	.byte	W16
	.byte	Fs2, v064
	.byte	W08
	.byte	Fs2, v080
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v064
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v080
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v080
	.byte	W04
	.byte	Fs2, v072
	.byte	W04
	.byte	Fs2, v092
	.byte	W08
	.byte	Fs2, v108
	.byte	W08
	.byte	Fs2, v112
	.byte	W16
	.byte	Fs2, v080
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Fs2, v112
	.byte	W16
	.byte	Fs2, v080
	.byte	W08
	.byte	En1, v112
	.byte	N04, Fs2
	.byte	W16
	.byte	Cn1
	.byte	N04, Fs2
	.byte	W08
	.byte	En1
	.byte	N24, As1
	.byte	W16
	.byte	N04, Cn1
	.byte	W08
	.byte	En1
	.byte	W16
	.byte	Cn1
	.byte	W08
	.byte	Fs2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1
	.byte	W04
	.byte	En1, v080
	.byte	W04
	.byte	N04
	.byte	W08
	.byte	En1, v072
	.byte	W08
	.byte	En1, v112
	.byte	N24, As1
	.byte	W16
	.byte	N04, En1
	.byte	W08
	.byte	N04
	.byte	N48, An2
	.byte	W16
	.byte	N04, En1
	.byte	W08
	.byte	Cn1
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Fs2
	.byte	W08
	.byte	Fs2, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v104
	.byte	W04
	.byte	Fs2, v072
	.byte	W04
	.byte	Fs2, v092
	.byte	W08
	.byte	Fs2, v096
	.byte	W08
	.byte	Fs2, v112
	.byte	W16
	.byte	N04
	.byte	W08
mus_poke_mart_8_004:
	.byte	N04, Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	Fs2, v068
	.byte	W16
	.byte	Fs2, v112
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_poke_mart_8_004
	.byte	PATT
	.4byte	mus_poke_mart_8_004
	.byte	N04, Cn1, v112
	.byte	W08
	.byte	Fs2
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	En1
	.byte	W08
	.byte	Fs2
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	En1, v068
	.byte	W08
	.byte	Fs2, v112
	.byte	W08
	.byte	En1
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	Fs2
	.byte	W04
	.byte	Cn1, v080
	.byte	W04
	.byte	En1, v112
	.byte	W08
	.byte	GOTO
	.4byte	mus_poke_mart_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_poke_mart
mus_poke_mart: @ 0x0888D220
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_poke_mart  @ tone
	.4byte 0x0888BF8C, 0x0888C30C, 0x0888C5B6, 0x0888CA3E, 0x0888CACF, 0x0888CD99, 0x0888CE82, 0x0888CF1A  @ parts
