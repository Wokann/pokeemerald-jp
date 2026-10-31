.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_mt_moon_1: @ 0x088DDB18
	.byte	KEYSH, 0
mus_rg_mt_moon_1_B1:
	.byte	TEMPO, 55
	.byte	VOICE, 1
	.byte	PAN, 80
	.byte	VOL, 65
	.byte	BEND, 65
	.byte	N12, Bn2, v088
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
mus_rg_mt_moon_1_000:
	.byte	N12, Bn2, v088
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_000
	.byte	N12, Bn2, v088
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	En3
	.byte	W12
mus_rg_mt_moon_1_001:
	.byte	N12, En3, v088
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_001
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_001
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_001
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_000
	.byte	N12, Fn4, v088
	.byte	W12
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N06, As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	TEMPO, 56
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	TEMPO, 49
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	TEMPO, 45
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	TEMPO, 41
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	TEMPO, 39
	.byte	Gn1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	TEMPO, 37
	.byte	Fs1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	TEMPO, 33
	.byte	Fn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	TEMPO, 6
	.byte	Cn2
	.byte	W06
	.byte	TEMPO, 55
	.byte	N12, Dn4
	.byte	W12
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	N12
	.byte	W12
mus_rg_mt_moon_1_002:
	.byte	N12, Ds3, v088
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_002
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_002
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_002
mus_rg_mt_moon_1_003:
	.byte	N12, An2, v088
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_003
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_003
	.byte	N12, Cs3, v088
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
mus_rg_mt_moon_1_004:
	.byte	N12, Gs3, v088
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_1_004
	.byte	N12, Gs3, v088
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	W96
	.byte	W48
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W12
	.byte	W24
	.byte	N12, Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W36
	.byte	N12, Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W36
	.byte	N12, Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W36
	.byte	N12, Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3, v064
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2, v080
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2, v096
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_mt_moon_1_B1
	.byte	FINE

mus_rg_mt_moon_2: @ 0x088DDD66
	.byte	KEYSH, 0
mus_rg_mt_moon_2_B1:
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 73
	.byte	N12, Ds4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Ds4, v016
	.byte	W12
	.byte	PAN, 0
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Cs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Cs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Cs4, v016
	.byte	W12
	.byte	PAN, 0
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W12
	.byte	Cs4
	.byte	W12
mus_rg_mt_moon_2_000:
	.byte	MOD, 0
	.byte	N12, Ds4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Cs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, As3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PEND
mus_rg_mt_moon_2_001:
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Bn3, v016
	.byte	W12
	.byte	PAN, 0
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Cs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Cs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 1
	.byte	N12
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Cs4, v012
	.byte	W12
	.byte	PEND
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Gs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Fs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Fs4, v016
	.byte	W12
	.byte	PAN, 1
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Fs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	MOD, 0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Fs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, En4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Fs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Fs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, En4, v016
	.byte	W12
	.byte	VOICE, 24
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Ds4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Ds4, v016
	.byte	W12
	.byte	PAN, 0
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Cs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Cs4, v016
	.byte	W12
	.byte	PAN, 127
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Cs4, v016
	.byte	W12
	.byte	PAN, 0
	.byte	N12
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_mt_moon_2_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_2_001
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	N12, Gs4, v016
	.byte	W12
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, As4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, As4, v028
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, As4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Bn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, En3, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, En3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, Bn2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Bn2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, Ds3, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Ds3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, As2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, As2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, Dn3, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Dn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, An2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, An2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, Cs3, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cs3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, Gs2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gs2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, Cn3, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, Gn2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gn2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, Bn2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Bn2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, Fs2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Fs2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N12, As2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, As2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, Fn2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Fn2, v016
	.byte	W12
	.byte	PAN, 48
	.byte	N12, An2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, An2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 80
	.byte	MOD, 0
	.byte	N12, En2, v092
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, En2, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 1
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Bn4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, As4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 2
	.byte	MOD, 0
	.byte	N12, An4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, An4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 24
	.byte	MOD, 0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Bn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, As3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Bn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Cs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Bn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Ds4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 0
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gn4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gn4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 1
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Fn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Fn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Gn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Fn3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Gn3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, An3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, An3, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Cs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 24
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gn4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Gn4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gn4, v020
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Gn4, v012
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gn4, v008
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Fn4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Fn4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Fn4, v012
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Gn4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, An4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, An4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Gn4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, An4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, An4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Cs5, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Cs5, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 1
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Fs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Fs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Fs4, v008
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, En4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Ds4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Fs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Fs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Gs4, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Gs4, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Cn5, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cn5, v016
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 24
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Ds3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12, Cs3, v024
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 1
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, Ds3, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cs3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 1
	.byte	MOD, 0
	.byte	N12, Cs3, v024
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 127
	.byte	MOD, 0
	.byte	N12
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PAN, 64
	.byte	MOD, 0
	.byte	N12, En2, v096
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs2
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, En3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W03
	.byte	VOICE, 24
	.byte	W03
	.byte	MOD, 0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 1
	.byte	MOD, 0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 24
	.byte	MOD, 0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 1
	.byte	MOD, 0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	VOICE, 24
	.byte	MOD, 0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W03
	.byte	VOICE, 1
	.byte	W03
	.byte	MOD, 0
	.byte	N12, Bn2, v032
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Bn2
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Bn2
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Bn2
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Ds3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
mus_rg_mt_moon_2_002:
	.byte	MOD, 0
	.byte	N12, Bn2, v032
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PEND
mus_rg_mt_moon_2_003:
	.byte	MOD, 0
	.byte	N12, Ds3, v032
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PEND
	.byte	0
	.byte	N12, Gn3
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_mt_moon_2_002
	.byte	PATT
	.4byte	mus_rg_mt_moon_2_003
	.byte	GOTO
	.4byte	mus_rg_mt_moon_2_B1
	.byte	MOD, 0
	.byte	FINE

mus_rg_mt_moon_3: @ 0x088DE7C3
	.byte	KEYSH, 0
mus_rg_mt_moon_3_B1:
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 30
	.byte	VOL, 65
	.byte	BEND, 65
	.byte	W24
	.byte	N12, Bn2, v020
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
mus_rg_mt_moon_3_000:
	.byte	N12, Bn2, v020
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_000
	.byte	N12, Ds3, v020
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Cn4
	.byte	W12
mus_rg_mt_moon_3_001:
	.byte	N12, En3, v020
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_001
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_001
	.byte	N12, En3, v020
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_000
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_000
	.byte	N12, Bn2, v020
	.byte	W12
	.byte	Ds3
	.byte	W84
	.byte	W96
	.byte	N06, Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	En2
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Ds2
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Gs1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	As1
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	Cs2
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Fs1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Gs1
	.byte	W54
	.byte	W96
	.byte	W48
	.byte	N12, Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn3
	.byte	W12
mus_rg_mt_moon_3_002:
	.byte	N12, Ds3, v020
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_002
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_002
	.byte	N12, Ds3, v020
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
mus_rg_mt_moon_3_003:
	.byte	N12, An2, v020
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_003
	.byte	N12, An2, v020
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
mus_rg_mt_moon_3_004:
	.byte	N12, An3, v020
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_004
	.byte	N12, Cs4, v020
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
mus_rg_mt_moon_3_005:
	.byte	N12, En3, v020
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mt_moon_3_005
	.byte	N12, En3, v020
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	En3
	.byte	W84
	.byte	W72
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W36
	.byte	N12, Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W12
	.byte	W24
	.byte	N12, Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W36
	.byte	N12, Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	N36, Cs3
	.byte	W36
	.byte	N12, Ds3
	.byte	W12
	.byte	Bn2, v016
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_mt_moon_3_B1
	.byte	FINE

mus_rg_mt_moon_4: @ 0x088DE9E0
	.byte	KEYSH, 0
mus_rg_mt_moon_4_B1:
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 45
	.byte	PAN, 64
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
	.byte	VOL, 90
	.byte	W72
	.byte	PAN, 32
	.byte	N03, Bn1, v092
	.byte	W03
	.byte	Cn2
	.byte	W03
	.byte	Cs2
	.byte	W03
	.byte	Dn2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	En2
	.byte	W09
	.byte	PAN, 96
	.byte	N03, Cn2
	.byte	W03
	.byte	Cs2
	.byte	W03
	.byte	Dn2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	En2
	.byte	W03
	.byte	Fn2
	.byte	W80
	.byte	W01
	.byte	VOL, 79
	.byte	W48
	.byte	79
	.byte	PAN, 85
	.byte	N24, En2
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, Bn1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 86
	.byte	N24, Ds2, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, As1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 86
	.byte	N24, Dn2, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, An1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 87
	.byte	N24, Cs2, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, Gs1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 86
	.byte	N24, Cn2, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, Gn1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 85
	.byte	N24, Bn1, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, Fs1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 86
	.byte	N24, As1, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N24, Fn1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W12
	.byte	79
	.byte	PAN, 86
	.byte	N24, An1, v092
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	79
	.byte	PAN, 48
	.byte	N48, En1, v080
	.byte	W12
	.byte	VOL, 44
	.byte	W06
	.byte	29
	.byte	W03
	.byte	19
	.byte	W03
	.byte	10
	.byte	W03
	.byte	8
	.byte	W03
	.byte	5
	.byte	W03
	.byte	3
	.byte	W03
	.byte	1
	.byte	W03
	.byte	1
	.byte	W09
	.byte	0
	.byte	W24
	.byte	W72
	.byte	PAN, 96
	.byte	VOL, 90
	.byte	N03, Fn2, v092
	.byte	W03
	.byte	En2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	Dn2
	.byte	W03
	.byte	Cs2
	.byte	W03
	.byte	Cn2
	.byte	W09
	.byte	PAN, 32
	.byte	N03, En2
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	Dn2
	.byte	W03
	.byte	Cs2
	.byte	W03
	.byte	Cn2
	.byte	W03
	.byte	Bn1
	.byte	W09
	.byte	VOL, 45
	.byte	W72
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
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_mt_moon_4_B1
	.byte	FINE

mus_rg_mt_moon_5: @ 0x088DEB12
	.byte	KEYSH, 0
mus_rg_mt_moon_5_B1:
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 0
	.byte	VOL, 34
	.byte	BEND, 46
	.byte	N96, Gn3, v040
	.byte	W03
	.byte	BEND, 54
	.byte	W03
	.byte	58
	.byte	W03
	.byte	62
	.byte	W03
	.byte	64
	.byte	W36
	.byte	MOD, 3
	.byte	W36
	.byte	BEND, 59
	.byte	W06
	.byte	64
	.byte	W06
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N96
	.byte	W48
	.byte	MOD, 3
	.byte	W36
	.byte	BEND, 59
	.byte	W06
	.byte	64
	.byte	W06
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N96
	.byte	W03
	.byte	BEND, 66
	.byte	W06
	.byte	64
	.byte	W36
	.byte	W03
	.byte	MOD, 3
	.byte	W12
	.byte	BEND, 67
	.byte	W06
	.byte	64
	.byte	W30
	.byte	MOD, 0
	.byte	N96
	.byte	W48
	.byte	MOD, 3
	.byte	BEND, 64
	.byte	W03
	.byte	66
	.byte	W03
	.byte	69
	.byte	W03
	.byte	71
	.byte	W03
	.byte	72
	.byte	W03
	.byte	74
	.byte	W03
	.byte	75
	.byte	W03
	.byte	77
	.byte	W03
	.byte	80
	.byte	W03
	.byte	82
	.byte	W03
	.byte	84
	.byte	W03
	.byte	85
	.byte	W03
	.byte	86
	.byte	W03
	.byte	87
	.byte	W03
	.byte	89
	.byte	W03
	.byte	90
	.byte	W03
	.byte	MOD, 0
	.byte	BEND, 90
	.byte	N96
	.byte	W48
	.byte	MOD, 3
	.byte	W42
	.byte	BEND, 88
	.byte	W06
	.byte	MOD, 0
	.byte	BEND, 90
	.byte	N96
	.byte	W42
	.byte	BEND, 92
	.byte	W06
	.byte	MOD, 3
	.byte	BEND, 90
	.byte	W48
	.byte	MOD, 0
	.byte	N96
	.byte	W48
	.byte	MOD, 3
	.byte	W36
	.byte	BEND, 88
	.byte	W06
	.byte	90
	.byte	W06
	.byte	MOD, 0
	.byte	N96
	.byte	W48
	.byte	W03
	.byte	BEND, 88
	.byte	W03
	.byte	86
	.byte	W03
	.byte	85
	.byte	W03
	.byte	83
	.byte	W03
	.byte	82
	.byte	W03
	.byte	81
	.byte	W03
	.byte	80
	.byte	W03
	.byte	80
	.byte	W03
	.byte	78
	.byte	W03
	.byte	75
	.byte	W03
	.byte	73
	.byte	W03
	.byte	71
	.byte	W03
	.byte	69
	.byte	W03
	.byte	68
	.byte	W03
	.byte	66
	.byte	W03
	.byte	63
	.byte	N96
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	MOD, 4
	.byte	W48
	.byte	BEND, 60
	.byte	W06
	.byte	64
	.byte	W30
	.byte	N96
	.byte	W36
	.byte	W03
	.byte	BEND, 68
	.byte	W09
	.byte	64
	.byte	W48
	.byte	N96
	.byte	W32
	.byte	W01
	.byte	BEND, 66
	.byte	W06
	.byte	64
	.byte	W56
	.byte	W01
	.byte	N96
	.byte	W36
	.byte	BEND, 60
	.byte	W12
	.byte	64
	.byte	W48
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N03, Fn4, v032
	.byte	W12
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N03
	.byte	W60
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOL, 4
	.byte	W48
	.byte	4
	.byte	BEND, 48
	.byte	N48, Ds3, v052
	.byte	W03
	.byte	VOL, 7
	.byte	W03
	.byte	BEND, 49
	.byte	W03
	.byte	VOL, 11
	.byte	W03
	.byte	MOD, 5
	.byte	VOL, 15
	.byte	BEND, 51
	.byte	W06
	.byte	VOL, 17
	.byte	BEND, 52
	.byte	W06
	.byte	VOL, 21
	.byte	BEND, 55
	.byte	W06
	.byte	VOL, 24
	.byte	BEND, 57
	.byte	W03
	.byte	VOL, 28
	.byte	W03
	.byte	BEND, 58
	.byte	W06
	.byte	VOL, 31
	.byte	BEND, 61
	.byte	W06
	.byte	VOL, 34
	.byte	BEND, 64
	.byte	N96, Ds3, v040
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W48
	.byte	BEND, 62
	.byte	W06
	.byte	62
	.byte	W06
	.byte	61
	.byte	W06
	.byte	59
	.byte	W06
	.byte	59
	.byte	W12
	.byte	57
	.byte	W06
	.byte	56
	.byte	W03
	.byte	55
	.byte	W03
	.byte	53
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W30
	.byte	BEND, 55
	.byte	W06
	.byte	58
	.byte	W06
	.byte	60
	.byte	W06
	.byte	64
	.byte	W06
	.byte	67
	.byte	W06
	.byte	70
	.byte	W06
	.byte	72
	.byte	W06
	.byte	74
	.byte	W24
	.byte	MOD, 4
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	MOD, 7
	.byte	N96
	.byte	W84
	.byte	BEND, 72
	.byte	W12
	.byte	N96
	.byte	W12
	.byte	BEND, 70
	.byte	W12
	.byte	MOD, 0
	.byte	BEND, 69
	.byte	W12
	.byte	MOD, 4
	.byte	W60
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W32
	.byte	W01
	.byte	VOL, 27
	.byte	W03
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 22
	.byte	W12
	.byte	16
	.byte	W12
	.byte	10
	.byte	W12
	.byte	5
	.byte	W12
	.byte	0
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	W92
	.byte	W01
	.byte	VOL, 32
	.byte	W03
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W48
	.byte	BEND, 65
	.byte	W12
	.byte	N12, Bn3, v024
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_mt_moon_5_B1
	.byte	FINE

mus_rg_mt_moon_6: @ 0x088DECE8
	.byte	KEYSH, 0
mus_rg_mt_moon_6_B1:
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 34
	.byte	BEND, 64
	.byte	N96, Ds4, v040
	.byte	W48
	.byte	MOD, 3
	.byte	W36
	.byte	BEND, 65
	.byte	W12
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N96
	.byte	W06
	.byte	BEND, 61
	.byte	W06
	.byte	64
	.byte	W36
	.byte	MOD, 3
	.byte	W48
	.byte	0
	.byte	N96
	.byte	W36
	.byte	BEND, 66
	.byte	W12
	.byte	MOD, 3
	.byte	BEND, 64
	.byte	W48
	.byte	MOD, 0
	.byte	N96
	.byte	W36
	.byte	BEND, 61
	.byte	W12
	.byte	MOD, 3
	.byte	BEND, 64
	.byte	W03
	.byte	66
	.byte	W03
	.byte	69
	.byte	W03
	.byte	71
	.byte	W03
	.byte	72
	.byte	W03
	.byte	74
	.byte	W03
	.byte	75
	.byte	W03
	.byte	77
	.byte	W03
	.byte	80
	.byte	W03
	.byte	82
	.byte	W03
	.byte	84
	.byte	W03
	.byte	85
	.byte	W03
	.byte	86
	.byte	W03
	.byte	87
	.byte	W03
	.byte	89
	.byte	W03
	.byte	90
	.byte	W03
	.byte	MOD, 0
	.byte	BEND, 90
	.byte	N96
	.byte	W48
	.byte	MOD, 3
	.byte	W36
	.byte	BEND, 87
	.byte	W06
	.byte	90
	.byte	W06
	.byte	MOD, 0
	.byte	N96
	.byte	W36
	.byte	BEND, 91
	.byte	W06
	.byte	90
	.byte	W06
	.byte	MOD, 3
	.byte	W48
	.byte	0
	.byte	N96
	.byte	W48
	.byte	MOD, 3
	.byte	W36
	.byte	BEND, 87
	.byte	W12
	.byte	MOD, 0
	.byte	BEND, 90
	.byte	N96
	.byte	W48
	.byte	W03
	.byte	BEND, 88
	.byte	W03
	.byte	86
	.byte	W03
	.byte	85
	.byte	W03
	.byte	83
	.byte	W03
	.byte	82
	.byte	W03
	.byte	81
	.byte	W03
	.byte	80
	.byte	W03
	.byte	80
	.byte	W03
	.byte	78
	.byte	W03
	.byte	75
	.byte	W03
	.byte	73
	.byte	W03
	.byte	71
	.byte	W03
	.byte	69
	.byte	W03
	.byte	68
	.byte	W03
	.byte	66
	.byte	W03
	.byte	63
	.byte	N96
	.byte	W03
	.byte	BEND, 64
	.byte	W09
	.byte	MOD, 4
	.byte	W21
	.byte	BEND, 67
	.byte	W06
	.byte	64
	.byte	W48
	.byte	W03
	.byte	61
	.byte	W06
	.byte	64
	.byte	N96
	.byte	W60
	.byte	BEND, 67
	.byte	W06
	.byte	64
	.byte	W30
	.byte	N96
	.byte	W60
	.byte	BEND, 58
	.byte	W06
	.byte	64
	.byte	W30
	.byte	N96
	.byte	W12
	.byte	BEND, 68
	.byte	W06
	.byte	64
	.byte	W66
	.byte	68
	.byte	W06
	.byte	64
	.byte	W06
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	N03, Gs4, v032
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N03
	.byte	W60
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOL, 4
	.byte	W48
	.byte	4
	.byte	BEND, 42
	.byte	N48, Cs4, v052
	.byte	W03
	.byte	VOL, 7
	.byte	W03
	.byte	BEND, 46
	.byte	W03
	.byte	MOD, 4
	.byte	VOL, 11
	.byte	W03
	.byte	15
	.byte	BEND, 51
	.byte	W06
	.byte	VOL, 17
	.byte	BEND, 54
	.byte	W06
	.byte	VOL, 21
	.byte	BEND, 56
	.byte	W06
	.byte	VOL, 24
	.byte	BEND, 59
	.byte	W03
	.byte	VOL, 28
	.byte	W03
	.byte	BEND, 61
	.byte	W06
	.byte	VOL, 31
	.byte	BEND, 62
	.byte	W06
	.byte	VOL, 34
	.byte	BEND, 64
	.byte	N96, Cs4, v040
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W48
	.byte	BEND, 60
	.byte	W06
	.byte	57
	.byte	W06
	.byte	54
	.byte	W06
	.byte	52
	.byte	W06
	.byte	49
	.byte	W06
	.byte	45
	.byte	W06
	.byte	41
	.byte	W06
	.byte	38
	.byte	W06
	.byte	32
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W44
	.byte	W01
	.byte	BEND, 37
	.byte	W03
	.byte	42
	.byte	W03
	.byte	48
	.byte	W03
	.byte	53
	.byte	W03
	.byte	58
	.byte	W03
	.byte	62
	.byte	W03
	.byte	66
	.byte	W03
	.byte	69
	.byte	W03
	.byte	73
	.byte	W03
	.byte	78
	.byte	W03
	.byte	83
	.byte	W03
	.byte	86
	.byte	W03
	.byte	89
	.byte	W03
	.byte	93
	.byte	W03
	.byte	97
	.byte	W03
	.byte	101
	.byte	W03
	.byte	103
	.byte	W03
	.byte	MOD, 4
	.byte	BEND, 106
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	MOD, 7
	.byte	N96
	.byte	W54
	.byte	BEND, 104
	.byte	W06
	.byte	104
	.byte	W06
	.byte	101
	.byte	W06
	.byte	100
	.byte	W06
	.byte	97
	.byte	W06
	.byte	96
	.byte	W06
	.byte	92
	.byte	W06
	.byte	MOD, 0
	.byte	BEND, 90
	.byte	N96
	.byte	W24
	.byte	MOD, 0
	.byte	W12
	.byte	4
	.byte	W60
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W96
	.byte	N96
	.byte	W32
	.byte	W01
	.byte	VOL, 27
	.byte	W03
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 22
	.byte	W12
	.byte	16
	.byte	W12
	.byte	10
	.byte	W12
	.byte	5
	.byte	W12
	.byte	0
	.byte	MOD, 0
	.byte	BEND, 64
	.byte	W96
	.byte	VOL, 34
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W60
	.byte	N12, Bn2, v032
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_mt_moon_6_B1
	.byte	FINE

mus_rg_mt_moon_7: @ 0x088DEECD
	.byte	KEYSH, 0
mus_rg_mt_moon_7_B1:
	.byte	VOICE, 0
	.byte	VOL, 44
	.byte	PAN, 64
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
	.byte	W48
	.byte	VOL, 22
	.byte	N96, Cn3, v052
	.byte	W12
	.byte	VOL, 25
	.byte	W12
	.byte	27
	.byte	W12
	.byte	29
	.byte	W12
	.byte	34
	.byte	W09
	.byte	38
	.byte	W15
	.byte	39
	.byte	W12
	.byte	41
	.byte	W12
	.byte	44
	.byte	N48, Gn2, v076
	.byte	W48
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOL, 25
	.byte	N96, Cn3, v052
	.byte	W09
	.byte	VOL, 26
	.byte	W09
	.byte	29
	.byte	W06
	.byte	34
	.byte	W12
	.byte	35
	.byte	W12
	.byte	39
	.byte	W12
	.byte	42
	.byte	W12
	.byte	45
	.byte	W24
	.byte	N48, An2, v076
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
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_mt_moon_7_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_mt_moon
mus_rg_mt_moon: @ 0x088DEF38
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_mt_moon  @ tone
	.4byte mus_rg_mt_moon_1, mus_rg_mt_moon_2, mus_rg_mt_moon_3, mus_rg_mt_moon_4, mus_rg_mt_moon_5, mus_rg_mt_moon_6, mus_rg_mt_moon_7  @ parts
