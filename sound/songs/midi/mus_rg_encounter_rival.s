.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_encounter_rival_1: @ 0x088FB66C
	.byte	KEYSH, 0
	.byte	TEMPO, 84
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 53
	.byte	N06, Dn4, v088
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	N12, As3
	.byte	W12
	.byte	N06, An3
	.byte	W06
	.byte	Gs3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	N36, Fn3
	.byte	W36
	.byte	VOL, 50
	.byte	N03, Dn3
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	PAN, 2
	.byte	W09
	.byte	VOICE, 82
	.byte	VOL, 53
	.byte	W03
	.byte	N12, An3, v127
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
mus_rg_encounter_rival_1_B1:
	.byte	VOICE, 82
	.byte	PAN, 0
	.byte	N24, Bn3, v127
	.byte	W24
	.byte	N12, As3
	.byte	W12
	.byte	N24, An3
	.byte	W24
	.byte	N12, Gn3
	.byte	W12
	.byte	N24, Cn4
	.byte	W24
	.byte	N12, Dn4
	.byte	W36
	.byte	PAN, 127
	.byte	N24
	.byte	W24
	.byte	N12, Cs4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	N24, Cn4
	.byte	W24
	.byte	N12, En4
	.byte	W12
	.byte	N24, Dn4
	.byte	W24
	.byte	N12, Cn4
	.byte	W12
	.byte	N24, Bn3
	.byte	W24
	.byte	N12, Cn4
	.byte	W36
	.byte	PAN, 0
	.byte	N24, Gn4
	.byte	W24
	.byte	PAN, 64
	.byte	N12
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	VOICE, 80
	.byte	PAN, 0
	.byte	N12, Dn4
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Fs4
	.byte	W12
	.byte	PAN, 1
	.byte	N12, An3
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Dn4
	.byte	W12
	.byte	PAN, 2
	.byte	N12, Fs4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N06, Dn4
	.byte	W06
	.byte	Cn4, v120
	.byte	W06
	.byte	N12, Dn3, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Dn4
	.byte	W24
	.byte	Dn3
	.byte	W12
	.byte	N24, Cn4
	.byte	W12
	.byte	PAN, 1
	.byte	W12
	.byte	N12, Bn3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	PAN, 1
	.byte	N12, Cn4
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Fn4
	.byte	W12
	.byte	PAN, 0
	.byte	N12, Gn3
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Cn4
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Fn4
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Cn4
	.byte	W06
	.byte	As3, v120
	.byte	W06
	.byte	Gn3, v127
	.byte	W06
	.byte	Ds3, v120
	.byte	W06
	.byte	N12, Gn3, v127
	.byte	W36
	.byte	PAN, 127
	.byte	N24, As3
	.byte	W24
	.byte	N12, Cn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 0
	.byte	N24, Gn3
	.byte	W24
	.byte	N12, Dn3
	.byte	W12
	.byte	N36, Fn3
	.byte	W36
	.byte	N24, Fs3
	.byte	W24
	.byte	N12, Dn3
	.byte	W36
	.byte	PAN, 127
	.byte	N24
	.byte	W24
	.byte	N12, An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Gn3
	.byte	W24
	.byte	N12, Dn3
	.byte	W12
	.byte	N36, Fn3
	.byte	W36
	.byte	N24, Fs3
	.byte	W24
	.byte	N12, Dn3
	.byte	W36
	.byte	PAN, 0
	.byte	N24
	.byte	W24
	.byte	N12, An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_1_B1
	.byte	FINE

mus_rg_encounter_rival_2: @ 0x088FB798
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 77
	.byte	N06, Bn4, v108
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	N12, Gn4
	.byte	W12
	.byte	N06, Fs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N36, Dn4
	.byte	W36
	.byte	N03, Gn3
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	Dn3
	.byte	W09
	.byte	VOL, 46
	.byte	W03
	.byte	VOICE, 81
	.byte	N12, Dn4, v127
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Fs4
	.byte	W12
mus_rg_encounter_rival_2_B1:
	.byte	N24, Gn4, v127
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	N36, Fn4
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, Fs4
	.byte	W24
	.byte	N12, Gn4
	.byte	W36
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N24, Cn5
	.byte	W24
	.byte	N12, Gn4
	.byte	W12
	.byte	N36, As4
	.byte	W12
	.byte	MOD, 4
	.byte	W24
	.byte	0
	.byte	N24, Bn4
	.byte	W24
	.byte	N12, Cn5
	.byte	W36
	.byte	N24
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	N96, Dn5
	.byte	W24
	.byte	MOD, 5
	.byte	W72
	.byte	N36
	.byte	W36
	.byte	MOD, 0
	.byte	N24, Fs5, v064
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12, Dn5, v127
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	VOL, 11
	.byte	N96, Cn5
	.byte	W15
	.byte	VOL, 17
	.byte	W09
	.byte	MOD, 5
	.byte	VOL, 22
	.byte	W09
	.byte	29
	.byte	W06
	.byte	38
	.byte	W06
	.byte	51
	.byte	W03
	.byte	68
	.byte	W24
	.byte	72
	.byte	W24
	.byte	MOD, 0
	.byte	VOL, 60
	.byte	N12, Cn4
	.byte	W36
	.byte	N24, As4
	.byte	W24
	.byte	N12, Gn4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	N96, Gn4
	.byte	W12
	.byte	W24
	.byte	MOD, 5
	.byte	W60
	.byte	0
	.byte	N12
	.byte	W12
	.byte	Gn3
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12, Gn4, v064
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N06, Dn5
	.byte	W12
	.byte	W24
	.byte	Gn5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N04, Dn5
	.byte	W04
	.byte	Cn5
	.byte	W04
	.byte	An4
	.byte	W04
	.byte	N24, Fs4
	.byte	W24
	.byte	N12, An4
	.byte	W12
	.byte	Gn3, v127
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_2_B1
	.byte	FINE

mus_rg_encounter_rival_3: @ 0x088FB88B
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 45
	.byte	N12, Dn4, v096
	.byte	W24
	.byte	PAN, 96
	.byte	N12, Cs4
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Cn4
	.byte	W24
	.byte	PAN, 96
	.byte	N12, Bn3
	.byte	W24
	.byte	PAN, 32
	.byte	BEND, 64
	.byte	N03, Gn3
	.byte	W24
	.byte	PAN, 96
	.byte	N03
	.byte	W24
	.byte	PAN, 32
	.byte	N03
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	PAN, 97
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W12
mus_rg_encounter_rival_3_B1:
	.byte	VOICE, 30
	.byte	PAN, 32
	.byte	VOL, 33
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	N06, Dn3
	.byte	W12
	.byte	N24, Gn2
	.byte	W24
	.byte	PAN, 96
	.byte	N06, Dn3
	.byte	W12
	.byte	N12, Gn2
	.byte	W12
	.byte	N03, Dn2, v120
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N06, Dn3, v127
	.byte	W12
	.byte	PAN, 32
	.byte	N12, Gn2
	.byte	W36
	.byte	PAN, 96
	.byte	N36, As2
	.byte	W12
	.byte	MOD, 9
	.byte	W03
	.byte	PAN, 80
	.byte	W06
	.byte	64
	.byte	W06
	.byte	48
	.byte	W09
	.byte	32
	.byte	N12
	.byte	W12
	.byte	MOD, 0
	.byte	N06, Bn2
	.byte	W12
	.byte	PAN, 32
	.byte	N12, Gn2
	.byte	W12
	.byte	N06, Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N24, Gn2
	.byte	W24
	.byte	N06, Cn3
	.byte	W12
	.byte	N12, Gn2
	.byte	W12
	.byte	N06, Ds2, v120
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	Bn2, v127
	.byte	W12
	.byte	PAN, 96
	.byte	N12, Cn3
	.byte	W36
	.byte	PAN, 32
	.byte	N36, Gn2
	.byte	W12
	.byte	MOD, 9
	.byte	W03
	.byte	PAN, 51
	.byte	W06
	.byte	63
	.byte	W03
	.byte	76
	.byte	W06
	.byte	96
	.byte	W06
	.byte	96
	.byte	MOD, 0
	.byte	N12, Bn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Fs2
	.byte	W12
	.byte	An2
	.byte	W24
	.byte	PAN, 96
	.byte	N06, Fs2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Fs2
	.byte	W24
	.byte	An2
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Fs2
	.byte	W12
	.byte	An2
	.byte	W24
	.byte	PAN, 32
	.byte	N06, Fs2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Fs2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 32
	.byte	N12, En2
	.byte	W12
	.byte	Cn3
	.byte	W24
	.byte	PAN, 96
	.byte	N12, En2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N12, En2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PAN, 64
	.byte	VOL, 55
	.byte	BEND, 127
	.byte	N48, En2, v120
	.byte	W03
	.byte	BEND, 111
	.byte	W03
	.byte	100
	.byte	W03
	.byte	83
	.byte	W03
	.byte	MOD, 9
	.byte	BEND, 67
	.byte	W03
	.byte	56
	.byte	W03
	.byte	45
	.byte	W03
	.byte	36
	.byte	W06
	.byte	25
	.byte	W03
	.byte	15
	.byte	W03
	.byte	5
	.byte	W03
	.byte	0
	.byte	W12
	.byte	PAN, 96
	.byte	MOD, 0
	.byte	VOL, 32
	.byte	BEND, 64
	.byte	N12, Cn3, v127
	.byte	W12
	.byte	PAN, 68
	.byte	N12, Bn2
	.byte	W12
	.byte	PAN, 41
	.byte	N12, As2
	.byte	W12
	.byte	PAN, 32
	.byte	N12, An2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	As2
	.byte	W24
	.byte	PAN, 96
	.byte	N12, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 32
	.byte	N24, Gn2
	.byte	W24
	.byte	N12, As2
	.byte	W12
	.byte	PAN, 96
	.byte	N12, Gn2
	.byte	W12
	.byte	N06, Dn3
	.byte	W12
	.byte	PAN, 32
	.byte	N24, Gn2
	.byte	W24
	.byte	N12, Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N12, Gn2
	.byte	W24
	.byte	N06, Dn3
	.byte	W12
	.byte	PAN, 32
	.byte	N12, Gn2
	.byte	W12
	.byte	As2
	.byte	W24
	.byte	PAN, 96
	.byte	N12, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 32
	.byte	N12, Gn2
	.byte	W24
	.byte	As2
	.byte	W12
	.byte	PAN, 96
	.byte	N12, Gn2
	.byte	W12
	.byte	N06, Dn3
	.byte	W12
	.byte	PAN, 32
	.byte	N24, Gn2
	.byte	W24
	.byte	N12, Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N24, Gn2
	.byte	W24
	.byte	N06, Dn3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_3_B1
	.byte	FINE

mus_rg_encounter_rival_4: @ 0x088FBA19
	.byte	KEYSH, 0
	.byte	VOICE, 38
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 48
	.byte	VOL, 79
	.byte	W96
	.byte	W60
	.byte	N12, As1, v127
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Gs1
	.byte	W12
mus_rg_encounter_rival_4_B1:
	.byte	N36, Gn1, v127
	.byte	W12
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N24, Dn1
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N03, Dn2
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	N12, Fs1
	.byte	W12
	.byte	Gn1
	.byte	W36
	.byte	N24, As1
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N12, Gn2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	N24, Cn2
	.byte	W24
	.byte	N06, As1
	.byte	W12
	.byte	N24, Gn1
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N03, Gn2
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N12, Bn1
	.byte	W12
	.byte	Cn2
	.byte	W36
	.byte	N24, Ds1
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N12
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N06, Dn1
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03, Dn2
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Cn2
	.byte	W06
	.byte	N12, An1
	.byte	W12
	.byte	N06, Dn1
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N12, Cs1
	.byte	W12
	.byte	N06, Dn1
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N12, Dn2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	N06, Cn2
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N12, Bn1
	.byte	W12
	.byte	N06, Cn2
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03, Bn1
	.byte	W12
	.byte	N12, Gn1
	.byte	W12
	.byte	N03, Bn1
	.byte	W12
	.byte	N12, Cn2
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12, Bn1
	.byte	W12
	.byte	As1
	.byte	W12
	.byte	An1
	.byte	W12
mus_rg_encounter_rival_4_000:
	.byte	N24, Gn1, v127
	.byte	W24
	.byte	N12, Dn1
	.byte	W12
	.byte	N36, Fn1
	.byte	W12
	.byte	MOD, 7
	.byte	W24
	.byte	0
	.byte	N24, Fs1
	.byte	W24
	.byte	PEND
mus_rg_encounter_rival_4_001:
	.byte	N12, Gn1, v127
	.byte	W12
	.byte	N03, Dn2
	.byte	W12
	.byte	N12, Dn1
	.byte	W12
	.byte	N24, Fn1
	.byte	W24
	.byte	N03, Dn2
	.byte	W12
	.byte	N12, Fs1
	.byte	W12
	.byte	N03, Dn2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_encounter_rival_4_000
	.byte	PATT
	.4byte	mus_rg_encounter_rival_4_001
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_4_B1
	.byte	FINE

mus_rg_encounter_rival_5: @ 0x088FBB02
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	PAN, 64
	.byte	VOL, 45
	.byte	N06, Bn4, v080
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	N12, Gn4
	.byte	W12
	.byte	N06, Fs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	N36, Dn4
	.byte	W36
	.byte	N03, Gn3
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N03
	.byte	W48
mus_rg_encounter_rival_5_B1:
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
	.4byte	mus_rg_encounter_rival_5_B1
	.byte	FINE

mus_rg_encounter_rival_6: @ 0x088FBB3C
	.byte	KEYSH, 0
	.byte	VOICE, 92
	.byte	VOL, 34
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 65
	.byte	W96
	.byte	W60
	.byte	N12, Dn4, v127
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Fs4
	.byte	W12
mus_rg_encounter_rival_6_B1:
	.byte	N24, Gn4, v127
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	N36, Fn4
	.byte	W36
	.byte	N24, Fs4
	.byte	W24
	.byte	N12, Gn4
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N24, Cn5
	.byte	W24
	.byte	N12, Gn4
	.byte	W12
	.byte	N36, As4
	.byte	W36
	.byte	N24, Bn4
	.byte	W24
	.byte	N12, Cn5
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	N96, Dn5
	.byte	W96
	.byte	N36
	.byte	W36
	.byte	N24, Fs5, v064
	.byte	W24
	.byte	N12, Dn5, v127
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	W48
	.byte	N48, Cn5
	.byte	W48
	.byte	N12, Cn4
	.byte	W36
	.byte	N24, As4
	.byte	W24
	.byte	N12, Gn4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	N96, Gn4
	.byte	W12
	.byte	W84
	.byte	N12
	.byte	W12
	.byte	Gn3
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12, Gn4, v064
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N06, Dn5
	.byte	W12
	.byte	W24
	.byte	Gn5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N04, Dn5
	.byte	W04
	.byte	Cn5
	.byte	W04
	.byte	An4
	.byte	W04
	.byte	N24, Fs4
	.byte	W24
	.byte	N12, An4
	.byte	W12
	.byte	Gn3, v127
	.byte	W36
	.byte	N24
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_6_B1
	.byte	FINE

mus_rg_encounter_rival_7: @ 0x088FBBDA
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 79
	.byte	W96
	.byte	78
	.byte	N06, Cn1, v120
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W06
	.byte	N06
	.byte	W06
mus_rg_encounter_rival_7_B1:
	.byte	VOL, 68
	.byte	N06, Cn1, v127
	.byte	N36, Cs2
	.byte	W24
	.byte	N06, Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	N36, An2
	.byte	W24
	.byte	N06, Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Bn1, v127
	.byte	N36, An2
	.byte	W06
	.byte	N06, An1, v120
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	N24, Gn2
	.byte	W24
	.byte	N06, Dn1, v100
	.byte	N36, Cs2
	.byte	W12
	.byte	N06, Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v127
	.byte	N36, Cs2
	.byte	W24
	.byte	N06, Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	N36, An2
	.byte	W24
	.byte	N06, Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn2, v127
	.byte	N24, En2, v120
	.byte	W06
	.byte	N06, An1, v127
	.byte	W06
	.byte	Gn1, v124
	.byte	W06
	.byte	Fn1, v127
	.byte	W06
	.byte	Dn1, v100
	.byte	N12, Cs2, v080
	.byte	W12
	.byte	N06, Cn1, v120
	.byte	N36, An2
	.byte	W24
	.byte	N06, Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v127
	.byte	W36
	.byte	Cn1, v120
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	Bn0, v104
	.byte	W06
	.byte	Bn0, v072
	.byte	W06
	.byte	Cn1, v127
	.byte	W24
	.byte	Cn1, v120
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Cn1, v127
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v124
	.byte	W24
	.byte	Cn1, v120
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	En1, v104
	.byte	W06
	.byte	En1, v072
	.byte	W06
	.byte	Dn1, v100
	.byte	N36, En2, v120
	.byte	W36
	.byte	N06, Cn1
	.byte	W12
	.byte	Dn2
	.byte	W06
	.byte	Bn1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Dn1, v100
	.byte	N06, Ds1, v120
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	Cn1
	.byte	W24
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W06
	.byte	En1
	.byte	W06
mus_rg_encounter_rival_7_000:
	.byte	N06, Cn1, v120
	.byte	W24
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Dn1, v100
	.byte	W24
	.byte	PEND
	.byte	Cn1, v120
	.byte	W24
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	Dn1, v100
	.byte	W12
	.byte	Cn1, v120
	.byte	W06
	.byte	Bn0
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_encounter_rival_7_000
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_7_B1
	.byte	FINE

mus_rg_encounter_rival_8: @ 0x088FBD03
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	PAN, 64
	.byte	VOL, 47
	.byte	W48
	.byte	N03, Cn5, v120
	.byte	W18
	.byte	Cn5, v032
	.byte	W06
	.byte	Cn5, v044
	.byte	W06
	.byte	N03
	.byte	W18
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v044
	.byte	W06
	.byte	Cn5, v104
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v040
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v120
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v040
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
mus_rg_encounter_rival_8_B1:
	.byte	N03, Cn5, v120
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v040
	.byte	W12
	.byte	Cn5, v120
	.byte	W06
	.byte	Cn5, v060
	.byte	W06
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v040
	.byte	W06
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v032
	.byte	W06
	.byte	Cn5, v044
	.byte	W24
	.byte	Cn5, v048
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v044
	.byte	W06
	.byte	Cn5, v104
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v040
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v120
	.byte	W06
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v040
	.byte	W06
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v032
	.byte	W06
	.byte	Cn5, v044
	.byte	W24
	.byte	Cn5, v048
	.byte	W12
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v048
	.byte	W24
	.byte	Cn5, v096
	.byte	W12
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v080
	.byte	W12
	.byte	Cn5, v120
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v080
	.byte	W12
	.byte	Cn5, v108
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v068
	.byte	W06
	.byte	Cn5, v040
	.byte	W18
	.byte	Cn5, v096
	.byte	W12
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v080
	.byte	W12
	.byte	Cn5, v120
	.byte	W06
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v080
	.byte	W12
	.byte	Cn5, v108
	.byte	W06
	.byte	Cn5, v048
	.byte	W18
	.byte	Cn5, v068
	.byte	W06
	.byte	Cn5, v040
	.byte	W06
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v076
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	Cn5, v092
	.byte	W12
	.byte	Cn5, v076
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	W96
mus_rg_encounter_rival_8_000:
	.byte	N03, Cn5, v120
	.byte	W12
	.byte	Cn5, v052
	.byte	W12
	.byte	Cn5, v048
	.byte	W12
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v048
	.byte	W12
	.byte	Cn5, v052
	.byte	W12
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v048
	.byte	W06
	.byte	Cn5, v060
	.byte	W06
	.byte	PEND
mus_rg_encounter_rival_8_001:
	.byte	N03, Cn5, v120
	.byte	W12
	.byte	Cn5, v052
	.byte	W12
	.byte	Cn5, v048
	.byte	W12
	.byte	Cn5, v120
	.byte	W12
	.byte	Cn5, v048
	.byte	W12
	.byte	Cn5, v052
	.byte	W12
	.byte	Cn5, v120
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_encounter_rival_8_000
	.byte	PATT
	.4byte	mus_rg_encounter_rival_8_001
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_8_B1
	.byte	FINE

mus_rg_encounter_rival_9: @ 0x088FBE43
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	PAN, 64
	.byte	VOL, 56
	.byte	W84
	.byte	N12, Gn5, v120
	.byte	W12
	.byte	W96
mus_rg_encounter_rival_9_B1:
	.byte	W96
	.byte	W36
	.byte	N12, Gn5, v100
	.byte	W24
	.byte	Gn5, v108
	.byte	W24
	.byte	Gn5, v120
	.byte	W12
	.byte	W96
	.byte	W36
	.byte	N12
	.byte	W48
	.byte	N12
	.byte	W12
	.byte	W84
	.byte	N12
	.byte	W12
	.byte	W72
	.byte	N12
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W84
	.byte	N12
	.byte	W12
	.byte	W96
	.byte	W84
	.byte	N12
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rival_9_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_encounter_rival
mus_rg_encounter_rival: @ 0x088FBE7C
	.byte 0x09, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_encounter_rival  @ tone
	.4byte mus_rg_encounter_rival_1, mus_rg_encounter_rival_2, mus_rg_encounter_rival_3, mus_rg_encounter_rival_4, mus_rg_encounter_rival_5, mus_rg_encounter_rival_6, mus_rg_encounter_rival_7, mus_rg_encounter_rival_8, mus_rg_encounter_rival_9  @ parts
