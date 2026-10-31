.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_title_1: @ 0x088D7940
	.byte	KEYSH, 0
	.byte	TEMPO, 70
	.byte	VOICE, 60
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 96
	.byte	VOL, 67
	.byte	N06, En2, v127
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	N03, Gn3
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	MOD, 6
	.byte	W18
	.byte	0
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N19
	.byte	W06
	.byte	MOD, 6
	.byte	W18
	.byte	0
	.byte	N05, An3
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	As3
	.byte	W08
mus_rg_title_1_B1:
	.byte	W96
	.byte	W96
	.byte	W48
	.byte	PAN, 64
	.byte	W48
	.byte	W48
	.byte	96
	.byte	W48
	.byte	W96
	.byte	W96
	.byte	W48
	.byte	64
	.byte	W48
	.byte	W60
	.byte	96
	.byte	W36
	.byte	W96
	.byte	64
	.byte	W96
	.byte	W96
	.byte	W48
	.byte	96
	.byte	W48
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 60
	.byte	VOL, 55
	.byte	PAN, 32
	.byte	N72, Dn3, v112
	.byte	W72
	.byte	N24, En3
	.byte	W24
	.byte	N48, Fn3
	.byte	W48
	.byte	N24, Gn3
	.byte	W24
	.byte	Fn3
	.byte	W24
	.byte	N72, En3
	.byte	W72
	.byte	N24, Fn3
	.byte	W24
	.byte	N48, Gn3
	.byte	W48
	.byte	N24, Cn4
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	VOICE, 48
	.byte	PAN, 96
	.byte	N06, Dn4, v127
	.byte	W12
	.byte	Dn2
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N16, Cn4
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Cs4
	.byte	W16
	.byte	N06, Dn4
	.byte	W12
	.byte	Dn2
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N16, En3
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Dn3
	.byte	W16
	.byte	GOTO
	.4byte	mus_rg_title_1_B1
	.byte	FINE

mus_rg_title_2: @ 0x088D7A1F
	.byte	KEYSH, 0
	.byte	VOICE, 87
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 45
	.byte	N03, Gn3, v127
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W24
	.byte	Gn4, v120
	.byte	W36
	.byte	Gn4, v127
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N18, Gn4, v120
	.byte	W24
	.byte	N05, Fn4, v127
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	Fs4
	.byte	W08
mus_rg_title_2_B1:
	.byte	VOICE, 87
	.byte	VOL, 45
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
	.byte	VOICE, 88
	.byte	VOL, 68
	.byte	W24
	.byte	W03
	.byte	N01, Cs4, v127
	.byte	W01
	.byte	Cn4
	.byte	W02
	.byte	Bn3
	.byte	W01
	.byte	As3
	.byte	W01
	.byte	An3
	.byte	W02
	.byte	Gs3
	.byte	W01
	.byte	Gn3
	.byte	W01
	.byte	Fs3
	.byte	W02
	.byte	N02, Fn3
	.byte	W02
	.byte	N01, En3
	.byte	W02
	.byte	Ds3
	.byte	W01
	.byte	N24, Dn3
	.byte	W28
	.byte	N01, Cn5
	.byte	N01, Cs5
	.byte	W01
	.byte	Bn4
	.byte	W02
	.byte	As4
	.byte	W01
	.byte	Gs4
	.byte	N01, An4
	.byte	W02
	.byte	Gn4
	.byte	W01
	.byte	Fs4
	.byte	W01
	.byte	Fn4
	.byte	W02
	.byte	En4
	.byte	W02
	.byte	Ds4
	.byte	W01
	.byte	N07, Dn4
	.byte	W08
	.byte	N01, Cs4
	.byte	W01
	.byte	Cn4
	.byte	W02
	.byte	As3
	.byte	N01, Bn3
	.byte	W01
	.byte	W01
	.byte	An3
	.byte	W02
	.byte	Gn3
	.byte	N01, Gs3
	.byte	W02
	.byte	Fs3
	.byte	W02
	.byte	N02, Fn3
	.byte	W02
	.byte	N01, En3
	.byte	W02
	.byte	Ds3
	.byte	W01
	.byte	N16, Dn3
	.byte	W84
	.byte	W36
	.byte	W03
	.byte	N01, Cn5
	.byte	N01, Cs5
	.byte	W01
	.byte	Bn4
	.byte	W02
	.byte	As4
	.byte	W01
	.byte	Gs4
	.byte	N01, An4
	.byte	W02
	.byte	Gn4
	.byte	W01
	.byte	Fs4
	.byte	W01
	.byte	Fn4
	.byte	W02
	.byte	En4
	.byte	W02
	.byte	Ds4
	.byte	W01
	.byte	N28, Dn4
	.byte	W30
	.byte	N01, Cs4
	.byte	W01
	.byte	Cn4
	.byte	W01
	.byte	Bn3
	.byte	W01
	.byte	As3
	.byte	W02
	.byte	An3
	.byte	W01
	.byte	Gs3
	.byte	W01
	.byte	Gn3
	.byte	W02
	.byte	Fs3
	.byte	W01
	.byte	N02, Fn3
	.byte	W03
	.byte	N01, En3
	.byte	W01
	.byte	Ds3
	.byte	W02
	.byte	N36, Dn3
	.byte	W92
	.byte	W02
	.byte	GOTO
	.4byte	mus_rg_title_2_B1
	.byte	FINE

mus_rg_title_3: @ 0x088D7B06
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 90
	.byte	PAN, 80
	.byte	N06, Gn1, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	N14, Gn2
	.byte	W24
	.byte	N09
	.byte	W06
	.byte	VOL, 56
	.byte	W18
	.byte	90
	.byte	W12
	.byte	N02, Dn2
	.byte	W06
	.byte	N02
	.byte	W06
	.byte	N10, Gn2
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N14
	.byte	W24
	.byte	N05, Fn1
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	Fn2
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	Cn2
	.byte	W08
mus_rg_title_3_B1:
	.byte	VOICE, 47
	.byte	N12, Dn2, v127
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Dn2
	.byte	W24
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Gn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W24
	.byte	An1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Fn2
	.byte	W12
	.byte	N06, Gn1
	.byte	W06
	.byte	An1, v120
	.byte	W06
	.byte	N12, Bn1, v127
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Gn2
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Gn2
	.byte	W12
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Gn2
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Fn2
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Gn2
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Gn2
	.byte	W18
	.byte	N06, Cs1
	.byte	W06
	.byte	N12, Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	N03, Gn1, v120
	.byte	W03
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W03
	.byte	N12, Gn1, v127
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn2
	.byte	W06
	.byte	Cn2, v120
	.byte	W06
	.byte	N12, Fn2, v127
	.byte	W12
	.byte	N06, Gn1
	.byte	W06
	.byte	An1, v120
	.byte	W06
	.byte	N12, Bn1, v127
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
mus_rg_title_3_000:
	.byte	N12, Gn1, v127
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	N03, Dn2
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	PEND
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	Gn1, v120
	.byte	W24
	.byte	N03, Dn2, v127
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Gn2
	.byte	W12
	.byte	N03, Dn2, v127
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn2
	.byte	W06
	.byte	Cn2, v120
	.byte	W06
	.byte	N12, Fn2, v127
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_title_3_000
	.byte	N12, Gn2, v127
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W24
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v120
	.byte	W06
	.byte	N12, An2, v127
	.byte	W12
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v120
	.byte	W06
	.byte	N12, As2, v127
	.byte	W24
	.byte	Fn1
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v120
	.byte	W06
	.byte	N12, As2, v127
	.byte	W12
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v120
	.byte	W06
	.byte	N12, As2, v127
	.byte	W24
	.byte	Fn1
	.byte	W12
	.byte	As1
	.byte	W24
	.byte	N03, Fn2
	.byte	W06
	.byte	Fn2, v120
	.byte	W06
	.byte	N12, Bn2, v127
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	En1
	.byte	W24
	.byte	N03, Gn2
	.byte	W06
	.byte	Gn2, v120
	.byte	W06
	.byte	N12, Cn3, v127
	.byte	W12
	.byte	N03, Gn2
	.byte	W06
	.byte	Gn2, v120
	.byte	W06
	.byte	N12, Cn3, v127
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W24
	.byte	N03, Gn2
	.byte	W06
	.byte	Gn2, v120
	.byte	W06
	.byte	N12, Cs2, v127
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn3
	.byte	W96
	.byte	W48
	.byte	N16, Cn3
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Cs3
	.byte	W16
	.byte	N06, Dn3
	.byte	W96
	.byte	W48
	.byte	N16, Cn2
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Bn1
	.byte	W16
	.byte	GOTO
	.4byte	mus_rg_title_3_B1
	.byte	FINE

mus_rg_title_4: @ 0x088D7CE7
	.byte	KEYSH, 0
	.byte	VOICE, 58
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 90
	.byte	PAN, 32
	.byte	N06, Gn1, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N06
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N05, Fn1
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	An1
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N08, Gs1
	.byte	W08
mus_rg_title_4_B1:
	.byte	N12, Gn1, v127
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	PEND
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn1
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
	.byte	N12, Fn1, v127
	.byte	W12
	.byte	N06, Gn1
	.byte	W06
	.byte	An1, v120
	.byte	W06
	.byte	N12, Bn1, v127
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	N03
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	N03, Dn2
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_title_4_B1
	.byte	N12, Fn1, v127
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn1
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
	.byte	N12, Fn1, v127
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W18
	.byte	N06, Dn1
	.byte	W06
	.byte	N12, Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Dn2, v127
	.byte	W12
	.byte	N03, Gn1
	.byte	W06
	.byte	Gn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W24
	.byte	N06, Dn1
	.byte	W12
	.byte	N12, Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	N03, Cn1
	.byte	W06
	.byte	N06, Cn1, v120
	.byte	W06
	.byte	N12, Fn1, v127
	.byte	W12
	.byte	N06, Gn1
	.byte	W06
	.byte	An1, v120
	.byte	W06
	.byte	N12, Bn1, v127
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	N03
	.byte	W06
	.byte	N06, Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn1
	.byte	W06
	.byte	N06, Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	N03, Gn1
	.byte	W06
	.byte	Gn1, v120
	.byte	W06
	.byte	N12, Dn2
	.byte	W12
	.byte	N03, Dn1, v127
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W24
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W24
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	N03, Dn1
	.byte	W06
	.byte	Dn1, v120
	.byte	W06
	.byte	N12, Gn1, v127
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W24
	.byte	N03, Fn1
	.byte	W06
	.byte	Fn1, v120
	.byte	W06
	.byte	N12, An1, v127
	.byte	W12
	.byte	N03, Fn1
	.byte	W06
	.byte	Fn1, v120
	.byte	W06
	.byte	N12, As1, v127
	.byte	W24
	.byte	Fn1
	.byte	W12
	.byte	Dn1
	.byte	W24
	.byte	Fn1
	.byte	W12
	.byte	As1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	As1
	.byte	W24
	.byte	Fn1
	.byte	W12
	.byte	As1
	.byte	W24
	.byte	Fn1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	En1
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Cn2
	.byte	W24
	.byte	Gn1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N06, Dn2
	.byte	W06
	.byte	VOICE, 48
	.byte	PAN, 64
	.byte	N06, As2, v056
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	VOICE, 58
	.byte	PAN, 32
	.byte	N16, Cn2, v127
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Cs2
	.byte	W16
	.byte	N06, Dn2
	.byte	W03
	.byte	VOICE, 48
	.byte	W03
	.byte	PAN, 64
	.byte	N06, Dn3, v056
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	VOICE, 58
	.byte	PAN, 32
	.byte	N16, Cn2, v127
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Bn1
	.byte	W16
	.byte	GOTO
	.4byte	mus_rg_title_4_B1
	.byte	FINE

mus_rg_title_5: @ 0x088D7F13
	.byte	KEYSH, 0
	.byte	VOICE, 56
	.byte	VOL, 70
	.byte	PAN, 96
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	W24
	.byte	W96
	.byte	W96
mus_rg_title_5_B1:
	.byte	VOICE, 60
	.byte	PAN, 96
	.byte	N36, Bn2, v120
	.byte	W36
	.byte	N03, Dn3
	.byte	W12
	.byte	N48, Gn3
	.byte	W24
	.byte	MOD, 5
	.byte	VOL, 63
	.byte	W03
	.byte	55
	.byte	W03
	.byte	51
	.byte	W03
	.byte	43
	.byte	W03
	.byte	39
	.byte	W03
	.byte	35
	.byte	W03
	.byte	29
	.byte	W03
	.byte	25
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 70
	.byte	W44
	.byte	W01
	.byte	N03, Cs4, v084
	.byte	W03
	.byte	VOICE, 56
	.byte	N36, Cn4, v120
	.byte	W36
	.byte	N06, An3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N48, Bn3
	.byte	W24
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 62
	.byte	W03
	.byte	55
	.byte	W03
	.byte	48
	.byte	W03
	.byte	43
	.byte	W03
	.byte	35
	.byte	W03
	.byte	26
	.byte	W03
	.byte	19
	.byte	W03
	.byte	VOICE, 60
	.byte	PAN, 32
	.byte	MOD, 0
	.byte	VOL, 70
	.byte	N36, Cn3
	.byte	W36
	.byte	N06, An2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	N48, Gn2
	.byte	W24
	.byte	VOL, 62
	.byte	MOD, 4
	.byte	W03
	.byte	VOL, 55
	.byte	W03
	.byte	48
	.byte	W03
	.byte	43
	.byte	W03
	.byte	35
	.byte	W03
	.byte	26
	.byte	W03
	.byte	19
	.byte	W03
	.byte	11
	.byte	W03
	.byte	VOICE, 48
	.byte	MOD, 0
	.byte	VOL, 70
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Bn2
	.byte	W12
	.byte	Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 48
	.byte	N36, Bn2
	.byte	W36
	.byte	N03, Dn3
	.byte	W12
	.byte	N12, Gn3
	.byte	W12
	.byte	VOICE, 56
	.byte	PAN, 96
	.byte	N03, Dn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn4
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W36
	.byte	VOICE, 14
	.byte	PAN, 48
	.byte	N16, Cn5, v076
	.byte	W16
	.byte	Bn4, v068
	.byte	W16
	.byte	Cn5
	.byte	W16
	.byte	N48, Dn5
	.byte	W48
	.byte	VOICE, 60
	.byte	PAN, 32
	.byte	N16, Dn3, v064
	.byte	W16
	.byte	Cn3
	.byte	W16
	.byte	An2
	.byte	W16
	.byte	N03, Bn2
	.byte	W12
	.byte	N06, Gn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	N72, Bn2
	.byte	W36
	.byte	MOD, 4
	.byte	W12
	.byte	VOL, 62
	.byte	W03
	.byte	55
	.byte	W03
	.byte	48
	.byte	W03
	.byte	43
	.byte	W03
	.byte	35
	.byte	W03
	.byte	26
	.byte	W03
	.byte	19
	.byte	W03
	.byte	12
	.byte	W03
	.byte	VOICE, 56
	.byte	PAN, 96
	.byte	MOD, 0
	.byte	VOL, 70
	.byte	N06, Gn4, v120
	.byte	W12
	.byte	Bn3
	.byte	W24
	.byte	N12, Gn3
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	N03, Gn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	N06, An3
	.byte	W12
	.byte	Fn3
	.byte	W24
	.byte	Cn4
	.byte	W09
	.byte	N03, Dn4, v080
	.byte	W03
	.byte	N36, Cn4, v120
	.byte	W36
	.byte	N06, An3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	N48, Bn3
	.byte	W24
	.byte	VOL, 62
	.byte	MOD, 7
	.byte	W03
	.byte	VOL, 55
	.byte	W03
	.byte	48
	.byte	W03
	.byte	43
	.byte	W03
	.byte	35
	.byte	W03
	.byte	26
	.byte	W03
	.byte	19
	.byte	W03
	.byte	13
	.byte	W03
	.byte	VOICE, 60
	.byte	PAN, 32
	.byte	VOL, 70
	.byte	MOD, 0
	.byte	N36, An2, v064
	.byte	W36
	.byte	N06, Fn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	N48, Bn2
	.byte	W24
	.byte	VOL, 62
	.byte	MOD, 4
	.byte	W03
	.byte	VOL, 55
	.byte	W03
	.byte	48
	.byte	W03
	.byte	43
	.byte	W03
	.byte	35
	.byte	W03
	.byte	26
	.byte	W03
	.byte	19
	.byte	W03
	.byte	70
	.byte	W03
	.byte	VOICE, 14
	.byte	PAN, 48
	.byte	MOD, 0
	.byte	N16, Fn5, v060
	.byte	W16
	.byte	En5
	.byte	W16
	.byte	Fn5
	.byte	W16
	.byte	N36, Gn5, v072
	.byte	W06
	.byte	VOL, 64
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	49
	.byte	W03
	.byte	44
	.byte	W03
	.byte	39
	.byte	W03
	.byte	33
	.byte	W03
	.byte	29
	.byte	W03
	.byte	22
	.byte	W03
	.byte	19
	.byte	W03
	.byte	VOICE, 56
	.byte	PAN, 96
	.byte	VOL, 70
	.byte	N03, Bn3, v092
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	N36, Gn4
	.byte	W36
	.byte	N12, Fs4, v084
	.byte	W12
	.byte	N24, Fn4, v088
	.byte	W48
	.byte	VOICE, 60
	.byte	PAN, 32
	.byte	N16, Cn4
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	Cn4
	.byte	W16
	.byte	N36, Dn4
	.byte	W36
	.byte	N12, Gn4
	.byte	W12
	.byte	N36, Dn4
	.byte	W36
	.byte	N06, Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	N32, Bn3
	.byte	W32
	.byte	W01
	.byte	N03, As3, v072
	.byte	W03
	.byte	N21, An3, v088
	.byte	W21
	.byte	N03, Gs3, v068
	.byte	W03
	.byte	N24, Gn3, v084
	.byte	W24
	.byte	N12, Fn3
	.byte	W12
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 14
	.byte	W18
	.byte	N24, Dn5, v052
	.byte	W18
	.byte	PAN, 96
	.byte	W06
	.byte	N24
	.byte	W18
	.byte	PAN, 32
	.byte	W06
	.byte	N24
	.byte	W18
	.byte	PAN, 95
	.byte	W06
	.byte	N24
	.byte	W06
	.byte	W15
	.byte	PAN, 32
	.byte	W03
	.byte	N24
	.byte	W18
	.byte	PAN, 96
	.byte	W06
	.byte	N06
	.byte	W54
	.byte	W12
	.byte	PAN, 32
	.byte	W06
	.byte	N24
	.byte	W18
	.byte	PAN, 96
	.byte	W06
	.byte	N24
	.byte	W18
	.byte	PAN, 32
	.byte	W06
	.byte	N24
	.byte	W18
	.byte	PAN, 96
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PAN, 32
	.byte	N18
	.byte	W15
	.byte	PAN, 96
	.byte	W03
	.byte	N24
	.byte	W18
	.byte	PAN, 32
	.byte	W06
	.byte	N06
	.byte	W54
	.byte	GOTO
	.4byte	mus_rg_title_5_B1
	.byte	FINE

mus_rg_title_6: @ 0x088D8129
	.byte	KEYSH, 0
	.byte	VOICE, 56
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 90
	.byte	N03, Gn3, v127
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W24
	.byte	Gn4, v120
	.byte	W06
	.byte	MOD, 6
	.byte	W18
	.byte	0
	.byte	W12
	.byte	N03, Gn4, v127
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N18, Gn4, v120
	.byte	W06
	.byte	MOD, 6
	.byte	W18
	.byte	0
	.byte	N05, Fn4, v127
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	Fs4
	.byte	W08
mus_rg_title_6_B1:
	.byte	VOICE, 60
	.byte	MOD, 0
	.byte	N36, Gn3, v108
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N03, Bn3
	.byte	W12
	.byte	N48, Dn4
	.byte	W24
	.byte	MOD, 5
	.byte	VOL, 80
	.byte	W03
	.byte	75
	.byte	W03
	.byte	70
	.byte	W03
	.byte	61
	.byte	W03
	.byte	53
	.byte	W03
	.byte	46
	.byte	W03
	.byte	42
	.byte	W03
	.byte	34
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N03, Cn3, v112
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Cn3
	.byte	W09
	.byte	Fs4, v080
	.byte	W03
	.byte	VOICE, 56
	.byte	N36, Fn4, v127
	.byte	W36
	.byte	N06, En4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N48, Dn4
	.byte	W24
	.byte	MOD, 7
	.byte	VOL, 79
	.byte	W03
	.byte	75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 60
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N36, Fn3, v108
	.byte	W36
	.byte	N06, En3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 7
	.byte	VOL, 79
	.byte	W03
	.byte	75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 56
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	W12
	.byte	N03, Dn3, v120
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Gn3
	.byte	W12
	.byte	Dn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	VOICE, 48
	.byte	N36, Gn3, v127
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N03, Bn3
	.byte	W12
	.byte	N48, Dn4
	.byte	W24
	.byte	VOL, 79
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	90
	.byte	MOD, 0
	.byte	W44
	.byte	W01
	.byte	N03, Cs4, v080
	.byte	W03
	.byte	VOICE, 48
	.byte	N16, Cn4, v127
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	Cn4
	.byte	W16
	.byte	N48, Dn4
	.byte	W24
	.byte	VOL, 79
	.byte	MOD, 4
	.byte	W03
	.byte	VOL, 75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 60
	.byte	VOL, 90
	.byte	MOD, 0
	.byte	N16, Fn3, v112
	.byte	W16
	.byte	En3, v108
	.byte	W16
	.byte	Cn3
	.byte	W16
	.byte	N03, Dn3
	.byte	W12
	.byte	N06, Bn2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	N72, Dn3
	.byte	W36
	.byte	MOD, 4
	.byte	W12
	.byte	VOL, 79
	.byte	W03
	.byte	75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 56
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N36, Gn3, v127
	.byte	W36
	.byte	N03, Bn3
	.byte	W12
	.byte	N48, Dn4
	.byte	W24
	.byte	VOL, 79
	.byte	MOD, 4
	.byte	W03
	.byte	VOL, 75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 60
	.byte	VOL, 90
	.byte	MOD, 0
	.byte	W44
	.byte	W01
	.byte	N03, Fs4, v080
	.byte	W03
	.byte	VOICE, 56
	.byte	N36, Fn4, v127
	.byte	W36
	.byte	N06, En4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N48, Dn4
	.byte	W24
	.byte	VOL, 79
	.byte	MOD, 7
	.byte	W03
	.byte	VOL, 75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 60
	.byte	VOL, 90
	.byte	MOD, 0
	.byte	N36, Fn3
	.byte	W36
	.byte	N06, En3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 5
	.byte	VOL, 79
	.byte	W03
	.byte	75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 48
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N16, Fn4, v056
	.byte	W16
	.byte	En4
	.byte	W16
	.byte	Fn4
	.byte	W16
	.byte	VOICE, 56
	.byte	N12, Gn3, v127
	.byte	W12
	.byte	N03, Fs3, v120
	.byte	W24
	.byte	Gn3, v127
	.byte	W06
	.byte	Bn3, v120
	.byte	W06
	.byte	N48, Dn4, v127
	.byte	W24
	.byte	VOL, 79
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 75
	.byte	W03
	.byte	68
	.byte	W03
	.byte	63
	.byte	W03
	.byte	58
	.byte	W03
	.byte	53
	.byte	W03
	.byte	47
	.byte	W03
	.byte	41
	.byte	W03
	.byte	VOICE, 60
	.byte	PAN, 32
	.byte	VOL, 90
	.byte	MOD, 0
	.byte	N03, Fn3, v120
	.byte	W12
	.byte	Cn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N24, An3
	.byte	W24
	.byte	VOICE, 48
	.byte	PAN, 64
	.byte	N16, Fn4, v104
	.byte	W16
	.byte	En4
	.byte	W16
	.byte	Fn4
	.byte	W16
	.byte	N36, Gn4
	.byte	W36
	.byte	N12, As4
	.byte	W12
	.byte	N48, Gn4
	.byte	W24
	.byte	VOL, 85
	.byte	W06
	.byte	80
	.byte	W06
	.byte	72
	.byte	W06
	.byte	64
	.byte	W06
	.byte	90
	.byte	N48
	.byte	W06
	.byte	VOL, 82
	.byte	W06
	.byte	72
	.byte	W06
	.byte	66
	.byte	W06
	.byte	79
	.byte	W06
	.byte	90
	.byte	W18
	.byte	82
	.byte	N48, An4
	.byte	W06
	.byte	VOL, 75
	.byte	W06
	.byte	65
	.byte	W06
	.byte	76
	.byte	W06
	.byte	82
	.byte	W06
	.byte	90
	.byte	W18
	.byte	N36, As4
	.byte	W36
	.byte	N06, Fn4
	.byte	W12
	.byte	N48
	.byte	W48
	.byte	VOICE, 60
	.byte	W48
	.byte	48
	.byte	N24, As4, v127
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	N36, Cn5
	.byte	W36
	.byte	N06, Gn4
	.byte	W12
	.byte	N48
	.byte	W48
	.byte	VOICE, 60
	.byte	W48
	.byte	56
	.byte	N24, Cn5
	.byte	W24
	.byte	Cs5
	.byte	W24
mus_rg_title_6_000:
	.byte	N06, Dn5, v127
	.byte	W18
	.byte	Dn4
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	PEND
	.byte	W18
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N16, Cn5
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Cs5
	.byte	W16
	.byte	PATT
	.4byte	mus_rg_title_6_000
	.byte	N06, Dn4, v127
	.byte	W18
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N16, Cn5
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Bn4
	.byte	W16
	.byte	GOTO
	.4byte	mus_rg_title_6_B1
	.byte	FINE

mus_rg_title_7: @ 0x088D83C4
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	VOL, 45
	.byte	PAN, 2
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	N03, En3, v100
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Bn3
	.byte	W24
	.byte	N06
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N19
	.byte	W24
	.byte	N05, Cn4
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	Cs4, v096
	.byte	W08
mus_rg_title_7_B1:
	.byte	VOL, 56
	.byte	N36, Dn3, v120
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N03, Bn2
	.byte	W12
	.byte	N12, Dn3
	.byte	W12
	.byte	N03, Bn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Gn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	N36, Cn3
	.byte	W36
	.byte	N21, Fn3
	.byte	W24
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Fn3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N48, Cn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N36, Gn3
	.byte	W24
	.byte	MOD, 6
	.byte	W15
	.byte	0
	.byte	N03, Fs3, v080
	.byte	W03
	.byte	Fn3
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	N16, Cn3, v120
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	Cn3
	.byte	W16
	.byte	N36, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N03, Bn2
	.byte	W12
	.byte	N09, Dn3
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Gn3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	N48, Cn3
	.byte	W24
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N16, En3
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	Cn3
	.byte	W16
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	W12
	.byte	N03, Gn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W18
	.byte	N06, An3
	.byte	W06
	.byte	N60, Bn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	W12
	.byte	N12, Bn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	N36
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N03, Bn2
	.byte	W12
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N36, Cn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N36, Fn3
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, Cn3
	.byte	W24
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N12, Fn3
	.byte	W12
	.byte	N36, Cn3
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N36, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	N12, Bn2
	.byte	W03
	.byte	MOD, 0
	.byte	W09
	.byte	N16, Cn3
	.byte	W16
	.byte	Bn2
	.byte	W16
	.byte	Cn3
	.byte	W16
	.byte	N36, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N03, Bn2
	.byte	W12
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 3
	.byte	W24
	.byte	0
	.byte	N36, Cn3
	.byte	W24
	.byte	MOD, 6
	.byte	W09
	.byte	0
	.byte	W03
	.byte	N36
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, En3
	.byte	W24
	.byte	N36, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N12, Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	N24, Dn3
	.byte	W24
	.byte	N12, Gn3
	.byte	W12
	.byte	MOD, 4
	.byte	N36
	.byte	W36
	.byte	MOD, 0
	.byte	N24, An3
	.byte	W24
	.byte	N12, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N36, As2
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, Fn2
	.byte	W24
	.byte	N12, Dn3
	.byte	W12
	.byte	N06, As2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	N09, Dn3
	.byte	W12
	.byte	N06, As3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	N24, Dn4
	.byte	W24
	.byte	N06, Fn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	N36, Gn3
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, En3
	.byte	W24
	.byte	N12, Dn3
	.byte	W12
	.byte	N06, Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	N48, En4
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N06, Gn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	VOL, 34
	.byte	N06, Gn2
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Fs2
	.byte	W06
	.byte	Gs2
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	Dn2
	.byte	W54
	.byte	Cs3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	An2
	.byte	W54
	.byte	GOTO
	.4byte	mus_rg_title_7_B1
	.byte	FINE

mus_rg_title_8: @ 0x088D85D8
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	PAN, 127
	.byte	VOL, 45
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	BEND, 64
	.byte	N03, Gn3, v096
	.byte	W02
	.byte	BEND, 64
	.byte	W04
	.byte	N03, Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4, v108
	.byte	W24
	.byte	N03
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N18
	.byte	W24
	.byte	N05, Fn4
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	Fs4
	.byte	W08
mus_rg_title_8_B1:
	.byte	N36, Bn3, v120
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N03, Gn3
	.byte	W12
	.byte	N12, Bn3
	.byte	W12
	.byte	N03, Gn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Bn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	N24, An3
	.byte	W24
	.byte	Fn3
	.byte	W36
	.byte	N03, Cn4
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Cn4
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	N48, Gn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N48, An3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N36, Bn3
	.byte	W24
	.byte	MOD, 6
	.byte	W15
	.byte	0
	.byte	N03, As3, v080
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	Gs3
	.byte	W03
	.byte	N16, Gn3, v120
	.byte	W16
	.byte	Dn3
	.byte	W16
	.byte	Bn3
	.byte	W16
	.byte	N36, Gn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N03, Bn3
	.byte	W12
	.byte	N06, Gn3
	.byte	W12
	.byte	N03, Bn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Dn4
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	N36, An3
	.byte	W36
	.byte	N12, Fn3
	.byte	W12
	.byte	N16, Cn4
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	An3
	.byte	W16
	.byte	N48, Gn2
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N36, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N06
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	N96, Gn3
	.byte	W48
	.byte	MOD, 4
	.byte	W48
	.byte	0
	.byte	N36
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N03, Dn3
	.byte	W12
	.byte	N48, Gn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N12, An3
	.byte	W12
	.byte	N36, Fn3
	.byte	W12
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N12, Cn3
	.byte	W12
	.byte	N24, Fn3
	.byte	W24
	.byte	N06, En3
	.byte	W06
	.byte	Ds3
	.byte	W06
	.byte	N48, Dn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N12, Cn4
	.byte	W12
	.byte	N36, An3
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N36, Bn3
	.byte	W24
	.byte	MOD, 4
	.byte	W12
	.byte	0
	.byte	N12, Gn3
	.byte	W12
	.byte	N16, Fn3
	.byte	W16
	.byte	En3
	.byte	W16
	.byte	Fn3
	.byte	W16
	.byte	N36, Gn3
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N12, Dn3
	.byte	W12
	.byte	N48, Gn3
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	0
	.byte	N16
	.byte	W16
	.byte	N20, Fn3
	.byte	W20
	.byte	N12, An3
	.byte	W12
	.byte	N16, Cn4
	.byte	W16
	.byte	N17, Bn3
	.byte	W17
	.byte	N15, Cn4
	.byte	W15
	.byte	N36, Dn4
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N36, Cn4
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, Bn3
	.byte	W24
	.byte	N36
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N36, An3
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N12, Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N36, Dn4
	.byte	W09
	.byte	MOD, 4
	.byte	W24
	.byte	W03
	.byte	0
	.byte	N24, As3
	.byte	W24
	.byte	N12, Fn3
	.byte	W12
	.byte	N06, As3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	N48, Dn4
	.byte	W24
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N06, As3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N36, En4
	.byte	W24
	.byte	MOD, 6
	.byte	W12
	.byte	0
	.byte	N24, Cn4
	.byte	W24
	.byte	N12, Gn3
	.byte	W12
	.byte	N06, Cn3
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	N24, En4
	.byte	W24
	.byte	N06, Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	VOL, 34
	.byte	N06, Bn2, v056
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Cs3
	.byte	W06
	.byte	As2
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Fs2
	.byte	W54
	.byte	Fn3, v120
	.byte	W06
	.byte	Dn3, v056
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Dn3
	.byte	W54
	.byte	GOTO
	.4byte	mus_rg_title_8_B1
	.byte	FINE

mus_rg_title_9: @ 0x088D87ED
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 85
	.byte	W12
	.byte	N03, En1, v127
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
mus_rg_title_9_000:
	.byte	N12, En1, v127
	.byte	W24
	.byte	N12
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	PEND
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
	.byte	N05
	.byte	W08
mus_rg_title_9_B1:
	.byte	PATT
	.4byte	mus_rg_title_9_000
mus_rg_title_9_001:
	.byte	N12, En1, v127
	.byte	W24
	.byte	N12
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_title_9_000
mus_rg_title_9_002:
	.byte	N12, En1, v127
	.byte	W24
	.byte	N12
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_title_9_000
	.byte	N12, En1, v127
	.byte	W24
	.byte	N12
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_title_9_000
mus_rg_title_9_003:
	.byte	N12, En1, v127
	.byte	W24
	.byte	N12
	.byte	W36
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	PEND
	.byte	N12
	.byte	W12
	.byte	En1, v068
	.byte	W24
	.byte	En1, v120
	.byte	W24
	.byte	N06, En1, v127
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_title_9_000
	.byte	PATT
	.4byte	mus_rg_title_9_001
	.byte	PATT
	.4byte	mus_rg_title_9_002
	.byte	PATT
	.4byte	mus_rg_title_9_000
	.byte	PATT
	.4byte	mus_rg_title_9_000
	.byte	PATT
	.4byte	mus_rg_title_9_002
	.byte	PATT
	.4byte	mus_rg_title_9_003
	.byte	PATT
	.4byte	mus_rg_title_9_001
	.byte	PATT
	.4byte	mus_rg_title_9_001
	.byte	PATT
	.4byte	mus_rg_title_9_002
	.byte	PATT
	.4byte	mus_rg_title_9_000
	.byte	N12, En1, v127
	.byte	W36
	.byte	N12
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N16
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	N12
	.byte	W36
	.byte	N12
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W24
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N16
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	N16
	.byte	W16
	.byte	GOTO
	.4byte	mus_rg_title_9_B1
	.byte	FINE

mus_rg_title_10: @ 0x088D88F3
	.byte	KEYSH, 0
	.byte	VOICE, 125
	.byte	PAN, 64
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 34
	.byte	W24
	.byte	W96
	.byte	W96
mus_rg_title_10_B1:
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
	.byte	W48
	.byte	BEND, 0
	.byte	N54, Cn3, v120
	.byte	W03
	.byte	BEND, 6
	.byte	W03
	.byte	13
	.byte	W03
	.byte	19
	.byte	W03
	.byte	28
	.byte	W03
	.byte	38
	.byte	W03
	.byte	44
	.byte	W03
	.byte	54
	.byte	W03
	.byte	64
	.byte	W03
	.byte	71
	.byte	W03
	.byte	78
	.byte	W03
	.byte	87
	.byte	W03
	.byte	97
	.byte	W03
	.byte	111
	.byte	W03
	.byte	117
	.byte	W03
	.byte	127
	.byte	W03
	.byte	W96
	.byte	0
	.byte	TIE
	.byte	W03
	.byte	BEND, 5
	.byte	W03
	.byte	8
	.byte	W03
	.byte	13
	.byte	W03
	.byte	18
	.byte	W03
	.byte	21
	.byte	W03
	.byte	25
	.byte	W03
	.byte	28
	.byte	W03
	.byte	32
	.byte	W03
	.byte	36
	.byte	W03
	.byte	41
	.byte	W03
	.byte	44
	.byte	W03
	.byte	49
	.byte	W03
	.byte	53
	.byte	W03
	.byte	57
	.byte	W03
	.byte	60
	.byte	W03
	.byte	64
	.byte	W03
	.byte	69
	.byte	W03
	.byte	73
	.byte	W03
	.byte	76
	.byte	W03
	.byte	80
	.byte	W03
	.byte	84
	.byte	W03
	.byte	88
	.byte	W03
	.byte	92
	.byte	W03
	.byte	95
	.byte	W03
	.byte	99
	.byte	W03
	.byte	102
	.byte	W03
	.byte	106
	.byte	W03
	.byte	110
	.byte	W03
	.byte	114
	.byte	W03
	.byte	117
	.byte	W03
	.byte	121
	.byte	W03
	.byte	127
	.byte	W06
	.byte	EOT
	.byte	W90
	.byte	BEND, 64
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_title_10_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_title
mus_rg_title: @ 0x088D898C
	.byte 0x0A, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_title  @ tone
	.4byte mus_rg_title_1, mus_rg_title_2, mus_rg_title_3, mus_rg_title_4, mus_rg_title_5, mus_rg_title_6, mus_rg_title_7, mus_rg_title_8, mus_rg_title_9, mus_rg_title_10  @ parts
