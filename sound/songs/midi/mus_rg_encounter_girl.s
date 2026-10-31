.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_encounter_girl_1: @ 0x088DB5D8
	.byte	KEYSH, 0
	.byte	TEMPO, 87
	.byte	VOICE, 1
	.byte	VOL, 51
	.byte	PAN, 35
	.byte	N18, En4, v104
	.byte	W12
	.byte	W24
	.byte	N03, Cn4, v127
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N12, Gs3
	.byte	W12
mus_rg_encounter_girl_1_B1:
	.byte	N03, Gn3, v127
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	N03, Fs3
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	N06, An3, v120
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_encounter_girl_1_B1
	.byte	N03, Fn3, v127
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_1_B1
	.byte	FINE

mus_rg_encounter_girl_2: @ 0x088DB61F
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 49
	.byte	N12, Gn4, v127
	.byte	W12
	.byte	N72, Gn5
	.byte	W72
mus_rg_encounter_girl_2_B1:
	.byte	VOICE, 24
	.byte	N12, Gn4, v127
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N01, Cn4, v096
	.byte	W09
	.byte	N01
	.byte	W03
	.byte	N24, Bn4, v127
	.byte	W06
	.byte	MOD, 2
	.byte	W18
	.byte	0
	.byte	N12, Cn5
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N01, Cn4, v096
	.byte	W12
	.byte	N12, Bn4, v127
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N01, Gn4, v096
	.byte	W12
	.byte	N12, An4, v127
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, Gn4
	.byte	W12
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, En4
	.byte	W12
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, En4
	.byte	W12
	.byte	N12, Fs4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, An4
	.byte	W12
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N01, Cn4, v096
	.byte	W09
	.byte	N01
	.byte	W03
	.byte	N24, An4, v127
	.byte	W06
	.byte	MOD, 2
	.byte	W18
	.byte	0
	.byte	N12, Gn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N01, Cn4, v096
	.byte	W12
	.byte	N12, Fn4, v127
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N01, En4, v120
	.byte	W12
	.byte	N12, En4, v127
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, Dn4
	.byte	W12
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, Bn3
	.byte	W12
	.byte	N12, Cn4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, Dn4
	.byte	W12
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 3
	.byte	W06
	.byte	0
	.byte	N03, Fn4
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_2_B1
	.byte	FINE

mus_rg_encounter_girl_3: @ 0x088DB6E5
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 39
	.byte	PAN, 24
	.byte	W12
	.byte	W36
	.byte	N03, An4, v104
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
mus_rg_encounter_girl_3_B1:
	.byte	VOL, 39
	.byte	N84, En4, v120
	.byte	W09
	.byte	VOL, 11
	.byte	W06
	.byte	16
	.byte	W09
	.byte	22
	.byte	W12
	.byte	28
	.byte	W12
	.byte	34
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 39
	.byte	W12
	.byte	45
	.byte	W12
	.byte	39
	.byte	MOD, 0
	.byte	N06, An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	VOL, 39
	.byte	N84, Ds4
	.byte	W09
	.byte	VOL, 11
	.byte	W06
	.byte	16
	.byte	W09
	.byte	22
	.byte	W12
	.byte	28
	.byte	W12
	.byte	34
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 39
	.byte	W12
	.byte	45
	.byte	W12
	.byte	39
	.byte	MOD, 0
	.byte	N06, Fn4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	VOL, 39
	.byte	N84, En4
	.byte	W09
	.byte	VOL, 11
	.byte	W06
	.byte	16
	.byte	W09
	.byte	22
	.byte	W12
	.byte	28
	.byte	W12
	.byte	34
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 39
	.byte	W12
	.byte	45
	.byte	W12
	.byte	39
	.byte	MOD, 0
	.byte	N06, Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	VOL, 39
	.byte	N84, Dn4
	.byte	W09
	.byte	VOL, 11
	.byte	W06
	.byte	16
	.byte	W09
	.byte	22
	.byte	W12
	.byte	28
	.byte	W12
	.byte	34
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 39
	.byte	W12
	.byte	45
	.byte	W12
	.byte	39
	.byte	MOD, 0
	.byte	N06, Fn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_3_B1
	.byte	FINE

mus_rg_encounter_girl_4: @ 0x088DB77F
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 45
	.byte	PAN, 64
	.byte	W12
	.byte	W72
mus_rg_encounter_girl_4_B1:
	.byte	N06, Cn2, v127
	.byte	W24
	.byte	N24, En1, v120
	.byte	W24
	.byte	N06, Cn2, v127
	.byte	W24
	.byte	N12, En1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	N06, Cn2
	.byte	W24
	.byte	N24, Ds1
	.byte	W24
	.byte	N06, Cn2
	.byte	W24
	.byte	N12, Ds1
	.byte	W12
	.byte	N15, Gn1, v120
	.byte	W12
	.byte	N06, Cn2, v127
	.byte	W24
	.byte	N24, En1
	.byte	W24
	.byte	N06, Cn2
	.byte	W24
	.byte	N24, En1
	.byte	W24
	.byte	N06, Cn2, v120
	.byte	W24
	.byte	N24, Dn1, v127
	.byte	W24
	.byte	N06, Cn2
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_4_B1
	.byte	FINE

mus_rg_encounter_girl_5: @ 0x088DB7D3
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 46
	.byte	PAN, 111
	.byte	BEND, 65
	.byte	N12, Gn4, v104
	.byte	W12
	.byte	N72, Gn5
	.byte	W72
mus_rg_encounter_girl_5_B1:
	.byte	PAN, 96
	.byte	BEND, 64
	.byte	N03, Cn3, v120
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W24
mus_rg_encounter_girl_5_000:
	.byte	N03, Cn3, v127
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N03
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_encounter_girl_5_000
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_5_B1
	.byte	FINE

mus_rg_encounter_girl_6: @ 0x088DB814
	.byte	KEYSH, 0
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 45
	.byte	N12, Gn4, v127
	.byte	W12
	.byte	N72, Gn5
	.byte	W24
	.byte	VOL, 41
	.byte	W03
	.byte	38
	.byte	W03
	.byte	36
	.byte	W03
	.byte	34
	.byte	W03
	.byte	31
	.byte	W03
	.byte	29
	.byte	W03
	.byte	25
	.byte	W03
	.byte	22
	.byte	W03
	.byte	20
	.byte	W03
	.byte	17
	.byte	W03
	.byte	14
	.byte	W03
	.byte	12
	.byte	W03
	.byte	9
	.byte	W03
	.byte	7
	.byte	W03
	.byte	5
	.byte	W03
	.byte	2
	.byte	W03
mus_rg_encounter_girl_6_B1:
	.byte	VOL, 0
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_6_B1
	.byte	FINE

mus_rg_encounter_girl_7: @ 0x088DB854
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 28
	.byte	W12
	.byte	W72
mus_rg_encounter_girl_7_B1:
	.byte	N12, Cn4, v120
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	W12
	.byte	N24, Dn4
	.byte	W06
	.byte	MOD, 5
	.byte	W18
	.byte	0
	.byte	N12, En4
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	W12
	.byte	N12, Dn4
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	W12
	.byte	PEND
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Cn4
	.byte	W12
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Cn4
	.byte	W12
	.byte	N12
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Gn3
	.byte	W12
	.byte	N12, Ds4
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Cn4
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_encounter_girl_7_B1
	.byte	N12, Cn4, v120
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Bn3
	.byte	W12
	.byte	N12, An3
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Gn3
	.byte	W12
	.byte	N12, Fn3
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Gn3
	.byte	W12
	.byte	N12, An3
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	0
	.byte	N01, Bn3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_7_B1
	.byte	FINE

mus_rg_encounter_girl_8: @ 0x088DB8E3
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 63
	.byte	VOL, 51
	.byte	W12
	.byte	W72
mus_rg_encounter_girl_8_B1:
	.byte	N03, Cn5, v104
	.byte	W24
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W36
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	PEND
	.byte	Cn5, v112
	.byte	W24
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v076
	.byte	W06
	.byte	Cn5, v052
	.byte	W06
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v056
	.byte	W06
	.byte	Cn5, v080
	.byte	W06
	.byte	Cn5, v052
	.byte	W06
	.byte	Cn5, v100
	.byte	W06
	.byte	Cn5, v072
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_encounter_girl_8_B1
	.byte	N03, Cn5, v112
	.byte	W24
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v096
	.byte	W06
	.byte	Cn5, v072
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_8_B1
	.byte	FINE

mus_rg_encounter_girl_9: @ 0x088DB94C
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 66
	.byte	VOL, 38
	.byte	W12
	.byte	W72
mus_rg_encounter_girl_9_B1:
	.byte	W48
	.byte	N24, Ds5, v096
	.byte	W48
	.byte	W96
	.byte	W48
	.byte	N24
	.byte	W48
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_encounter_girl_9_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_encounter_girl
mus_rg_encounter_girl: @ 0x088DB96C
	.byte 0x09, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_encounter_girl  @ tone
	.4byte mus_rg_encounter_girl_1, mus_rg_encounter_girl_2, mus_rg_encounter_girl_3, mus_rg_encounter_girl_4, mus_rg_encounter_girl_5, mus_rg_encounter_girl_6, mus_rg_encounter_girl_7, mus_rg_encounter_girl_8, mus_rg_encounter_girl_9  @ parts
