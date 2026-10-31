.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_encounter_rocket_1: @ 0x088DB21C
	.byte	KEYSH, 0
	.byte	TEMPO, 73
	.byte	VOICE, 80
	.byte	PAN, 64
	.byte	VOL, 47
	.byte	W24
	.byte	N12, Gs2, v088
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	VOL, 23
	.byte	N24, Gs2
	.byte	W03
	.byte	VOL, 28
	.byte	W03
	.byte	MOD, 7
	.byte	VOL, 36
	.byte	W03
	.byte	41
	.byte	W03
	.byte	48
	.byte	W03
	.byte	56
	.byte	W03
	.byte	60
	.byte	W06
	.byte	PAN, 0
	.byte	MOD, 0
	.byte	VOL, 47
	.byte	N06, En2
	.byte	W24
	.byte	N06
	.byte	W24
mus_rg_encounter_rocket_1_B1:
	.byte	N06, En2, v088
	.byte	W24
	.byte	VOL, 23
	.byte	N24
	.byte	W03
	.byte	VOL, 28
	.byte	W03
	.byte	MOD, 8
	.byte	VOL, 36
	.byte	W03
	.byte	41
	.byte	W03
	.byte	48
	.byte	W03
	.byte	56
	.byte	W03
	.byte	60
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 47
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_encounter_rocket_1_B1
	.byte	PATT
	.4byte	mus_rg_encounter_rocket_1_B1
	.byte	PATT
	.4byte	mus_rg_encounter_rocket_1_B1
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_1_B1
	.byte	FINE

mus_rg_encounter_rocket_2: @ 0x088DB283
	.byte	KEYSH, 0
	.byte	VOICE, 38
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 95
	.byte	BEND, 64
	.byte	N12, Cs3, v120
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	N48, Cs3
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 84
	.byte	W12
	.byte	72
	.byte	W06
	.byte	MOD, 12
	.byte	W06
	.byte	0
	.byte	VOL, 96
	.byte	N12, Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Dn3
	.byte	W12
mus_rg_encounter_rocket_2_B1:
	.byte	N03, Cs3, v120
	.byte	W24
	.byte	VOL, 48
	.byte	N24
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 52
	.byte	W03
	.byte	60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	MOD, 12
	.byte	W03
	.byte	VOL, 96
	.byte	W06
	.byte	MOD, 0
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	VOL, 48
	.byte	N24, Cn3
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 52
	.byte	W03
	.byte	60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	W03
	.byte	96
	.byte	MOD, 12
	.byte	W06
	.byte	0
	.byte	N12, An2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	N03, Cs3
	.byte	W24
	.byte	VOL, 48
	.byte	N24
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 52
	.byte	W03
	.byte	60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	W03
	.byte	96
	.byte	MOD, 12
	.byte	W06
	.byte	0
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	VOL, 48
	.byte	N24, Cn3
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 52
	.byte	W03
	.byte	60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	W03
	.byte	96
	.byte	MOD, 12
	.byte	W06
	.byte	0
	.byte	N12, Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_2_B1
	.byte	FINE

mus_rg_encounter_rocket_3: @ 0x088DB330
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 88
	.byte	VOL, 47
	.byte	W24
	.byte	W24
	.byte	N12, Cs5, v124
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	N24, Cs5
	.byte	W06
	.byte	MOD, 7
	.byte	W06
	.byte	VOL, 30
	.byte	W06
	.byte	21
	.byte	W03
	.byte	12
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 48
	.byte	PAN, 96
	.byte	N06, Gs4, v127
	.byte	W24
mus_rg_encounter_rocket_3_B1:
	.byte	N06, Gs4, v127
	.byte	W24
	.byte	VOL, 23
	.byte	N24, Cn5, v120
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 30
	.byte	W03
	.byte	36
	.byte	W03
	.byte	40
	.byte	W03
	.byte	48
	.byte	W03
	.byte	60
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 42
	.byte	N06, Gs4, v127
	.byte	W03
	.byte	VOL, 48
	.byte	W21
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	VOL, 23
	.byte	N24, Cn5
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 30
	.byte	W03
	.byte	36
	.byte	W03
	.byte	40
	.byte	W03
	.byte	48
	.byte	W03
	.byte	60
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 48
	.byte	N06, Gs4, v120
	.byte	W24
	.byte	Gs4, v127
	.byte	W24
mus_rg_encounter_rocket_3_000:
	.byte	N06, Gs4, v127
	.byte	W24
	.byte	VOL, 23
	.byte	N24, Cn5
	.byte	W06
	.byte	MOD, 8
	.byte	VOL, 30
	.byte	W03
	.byte	36
	.byte	W03
	.byte	40
	.byte	W03
	.byte	48
	.byte	W03
	.byte	60
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 48
	.byte	N06, Gs4
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_encounter_rocket_3_000
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_3_B1
	.byte	FINE

mus_rg_encounter_rocket_4: @ 0x088DB3C9
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 48
	.byte	BEND, 64
	.byte	N12, Cs2, v120
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	N36, Cs1
	.byte	W06
	.byte	BEND, 74
	.byte	W06
	.byte	64
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
mus_rg_encounter_rocket_4_B1:
	.byte	N06, Cs1, v120
	.byte	W24
	.byte	N24, Cs2
	.byte	W12
	.byte	VOL, 60
	.byte	W06
	.byte	72
	.byte	W06
	.byte	48
	.byte	N06, Gs1
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	N06, Cs1
	.byte	W24
	.byte	N24, Cn2
	.byte	W12
	.byte	VOL, 60
	.byte	W06
	.byte	72
	.byte	W06
	.byte	48
	.byte	N06, Cs1
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	Cs2
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	N12, Cs1
	.byte	W12
	.byte	N06, Dn1
	.byte	W12
	.byte	Gs1
	.byte	W24
	.byte	N24, Cs2
	.byte	W12
	.byte	VOL, 60
	.byte	W06
	.byte	72
	.byte	W06
	.byte	48
	.byte	N06, Cs1
	.byte	W24
	.byte	N24, Cn2
	.byte	W12
	.byte	VOL, 60
	.byte	W06
	.byte	72
	.byte	W06
	.byte	48
	.byte	N06, Cs1
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_4_B1
	.byte	FINE

mus_rg_encounter_rocket_5: @ 0x088DB439
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 95
	.byte	PAN, 64
	.byte	N12, Cs3, v084
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	N48, Cs3
	.byte	W12
	.byte	MOD, 9
	.byte	W12
	.byte	VOL, 84
	.byte	W12
	.byte	72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N12, Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Dn4
	.byte	W12
mus_rg_encounter_rocket_5_B1:
	.byte	N03, Cs4, v084
	.byte	W24
	.byte	VOL, 48
	.byte	N24
	.byte	W06
	.byte	VOL, 52
	.byte	MOD, 10
	.byte	W03
	.byte	VOL, 60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	W03
	.byte	96
	.byte	W06
	.byte	MOD, 0
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	PEND
	.byte	N06
	.byte	W24
	.byte	VOL, 48
	.byte	W06
	.byte	52
	.byte	MOD, 10
	.byte	W03
	.byte	VOL, 60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	W03
	.byte	96
	.byte	W06
	.byte	MOD, 0
	.byte	N12, An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_encounter_rocket_5_B1
	.byte	N06, Cs4, v084
	.byte	W24
	.byte	VOL, 48
	.byte	W06
	.byte	52
	.byte	MOD, 10
	.byte	W03
	.byte	VOL, 60
	.byte	W03
	.byte	72
	.byte	W03
	.byte	84
	.byte	W03
	.byte	96
	.byte	W06
	.byte	MOD, 0
	.byte	N12, Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_5_B1
	.byte	FINE

mus_rg_encounter_rocket_6: @ 0x088DB4C6
	.byte	KEYSH, 0
	.byte	VOICE, 83
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 0
	.byte	VOL, 36
	.byte	BEND, 66
	.byte	N12, Cs3, v127
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	N48, Cs3
	.byte	W12
	.byte	MOD, 9
	.byte	W36
	.byte	0
	.byte	N12, Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Dn3
	.byte	W12
mus_rg_encounter_rocket_6_B1:
	.byte	N03, Cs3, v127
	.byte	W24
	.byte	N24
	.byte	W06
	.byte	MOD, 8
	.byte	W18
	.byte	0
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	PEND
	.byte	N06
	.byte	W24
	.byte	N24, Cn3
	.byte	W06
	.byte	MOD, 8
	.byte	W18
	.byte	0
	.byte	N12, An2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_encounter_rocket_6_B1
	.byte	N06, Cs3, v127
	.byte	W24
	.byte	N24, Cn3
	.byte	W06
	.byte	MOD, 8
	.byte	W18
	.byte	0
	.byte	N12, Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_6_B1
	.byte	FINE

mus_rg_encounter_rocket_7: @ 0x088DB52F
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 61
	.byte	PAN, 63
	.byte	N12, Cs1, v120
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	N48, Fn2, v064
	.byte	W48
	.byte	N06, En3, v104
	.byte	W12
	.byte	Dn3, v084
	.byte	W12
	.byte	En3, v104
	.byte	W12
	.byte	Gs2, v080
	.byte	W12
mus_rg_encounter_rocket_7_B1:
	.byte	N12, Cn1, v096
	.byte	W12
	.byte	Fs2, v120
	.byte	W12
	.byte	N24, Fn2, v048
	.byte	W24
	.byte	N12, En1, v120
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	N24, Fn2, v048
	.byte	W24
	.byte	N06, Cn1, v120
	.byte	W12
	.byte	N12, Fs2, v096
	.byte	W12
	.byte	N06, En3, v120
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Gs2, v080
	.byte	W12
	.byte	Dn3, v120
	.byte	W12
	.byte	En3, v112
	.byte	W12
	.byte	Gs2, v080
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	N12, Cn1
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N24, Fn2, v048
	.byte	W24
	.byte	N06, Dn3, v120
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn1
	.byte	W12
	.byte	Cs1, v096
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, Cn2, v120
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_rocket_7_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_encounter_rocket
mus_rg_encounter_rocket: @ 0x088DB5B4
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_encounter_rocket  @ tone
	.4byte mus_rg_encounter_rocket_1, mus_rg_encounter_rocket_2, mus_rg_encounter_rocket_3, mus_rg_encounter_rocket_4, mus_rg_encounter_rocket_5, mus_rg_encounter_rocket_6, mus_rg_encounter_rocket_7  @ parts
