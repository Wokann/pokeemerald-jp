.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_encounter_gym_leader_1: @ 0x0890CC3C
	.byte	KEYSH, 0
	.byte	TEMPO, 82
	.byte	VOICE, 48
	.byte	VOL, 53
	.byte	PAN, 96
	.byte	N06, Cs3, v092
	.byte	W06
	.byte	PAN, 80
	.byte	N06, Dn3
	.byte	W06
	.byte	PAN, 48
	.byte	N06, Ds3
	.byte	W06
	.byte	PAN, 21
	.byte	N06, En3
	.byte	W06
	.byte	PAN, 21
	.byte	N72, Fn3, v104
	.byte	W02
	.byte	PAN, 28
	.byte	W03
	.byte	32
	.byte	W01
	.byte	VOL, 19
	.byte	W02
	.byte	PAN, 45
	.byte	W04
	.byte	47
	.byte	W02
	.byte	53
	.byte	W03
	.byte	58
	.byte	W03
	.byte	67
	.byte	W04
	.byte	VOL, 32
	.byte	PAN, 70
	.byte	W02
	.byte	78
	.byte	W03
	.byte	84
	.byte	W01
	.byte	VOL, 38
	.byte	W02
	.byte	PAN, 90
	.byte	W04
	.byte	MOD, 5
	.byte	VOL, 46
	.byte	PAN, 94
	.byte	W06
	.byte	VOL, 53
	.byte	W06
	.byte	60
	.byte	W06
	.byte	66
	.byte	W06
	.byte	73
	.byte	W12
	.byte	VOICE, 48
	.byte	MOD, 0
	.byte	PAN, 92
	.byte	VOL, 41
	.byte	W96
mus_rg_encounter_gym_leader_1_B1:
	.byte	N21, Bn3, v127
	.byte	W21
	.byte	N03, As3, v120
	.byte	W03
	.byte	N24, An3, v127
	.byte	W24
	.byte	N12, Gs3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N03, Fn3, v088
	.byte	W03
	.byte	En3, v092
	.byte	W03
	.byte	Ds3
	.byte	W03
	.byte	Dn3
	.byte	W03
	.byte	N36, Cs3, v127
	.byte	W36
	.byte	N12, Bn2
	.byte	W12
	.byte	Cs3, v120
	.byte	W12
	.byte	En3, v127
	.byte	W12
	.byte	N48, Gn3
	.byte	W48
	.byte	Dn4
	.byte	W48
	.byte	Fs3
	.byte	W48
	.byte	Cs4
	.byte	W48
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_1_B1
	.byte	FINE

mus_rg_encounter_gym_leader_2: @ 0x0890CCD8
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 79
	.byte	N06, En4, v127
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	N72, Bn3
	.byte	W36
	.byte	MOD, 5
	.byte	W18
	.byte	VOL, 89
	.byte	W18
	.byte	VOICE, 48
	.byte	MOD, 0
	.byte	VOL, 48
	.byte	W96
mus_rg_encounter_gym_leader_2_B1:
	.byte	MOD, 1
	.byte	N36, En4, v127
	.byte	W36
	.byte	Ds4
	.byte	W36
	.byte	N24, Cs4
	.byte	W24
	.byte	N12, Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N03, Gs3, v108
	.byte	W03
	.byte	An3, v076
	.byte	W03
	.byte	N06, Gs3, v120
	.byte	W06
	.byte	N12, Fs3, v127
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	N96, Fn4
	.byte	W48
	.byte	MOD, 7
	.byte	W48
	.byte	0
	.byte	N96, En4
	.byte	W48
	.byte	MOD, 7
	.byte	W48
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_2_B1
	.byte	MOD, 0
	.byte	FINE

mus_rg_encounter_gym_leader_3: @ 0x0890CD3A
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 45
	.byte	W36
	.byte	N12, Bn2, v080
	.byte	W12
	.byte	PAN, 2
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 127
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 2
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 127
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 64
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Bn2
	.byte	W12
mus_rg_encounter_gym_leader_3_B1:
	.byte	PAN, 2
	.byte	N12, En2, v080
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 127
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 2
	.byte	N12, En2
	.byte	W12
	.byte	N06, Bn2
	.byte	W06
	.byte	N03, Gs2
	.byte	W03
	.byte	Fs2
	.byte	W03
	.byte	PAN, 127
	.byte	N12, En2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 2
	.byte	N12, Fs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Fs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PAN, 2
	.byte	N12, Fs2
	.byte	W12
	.byte	N06, Cs3
	.byte	W06
	.byte	N03, Bn2
	.byte	W03
	.byte	Gs2
	.byte	W03
	.byte	PAN, 127
	.byte	N12, Fs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PAN, 2
	.byte	N12, Gn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Gn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 2
	.byte	N12, Gn2
	.byte	W12
	.byte	N06, Dn3
	.byte	W06
	.byte	N03, Bn2
	.byte	W03
	.byte	An2
	.byte	W03
	.byte	PAN, 127
	.byte	N12, Gn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 2
	.byte	N12, Fs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Fs2
	.byte	W12
	.byte	N06, Cs3
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	PAN, 2
	.byte	N12, Fs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PAN, 127
	.byte	N12, Fs2
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_3_B1
	.byte	FINE

mus_rg_encounter_gym_leader_4: @ 0x0890CDFE
	.byte	KEYSH, 0
	.byte	VOICE, 35
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 90
	.byte	N06, Bn1, v120
	.byte	W06
	.byte	N03, Fn2
	.byte	W06
	.byte	N06, Bn1
	.byte	W06
	.byte	En1
	.byte	W06
	.byte	N48, Bn1
	.byte	W06
	.byte	VOL, 45
	.byte	W03
	.byte	MOD, 8
	.byte	W15
	.byte	VOL, 79
	.byte	W12
	.byte	90
	.byte	W12
	.byte	90
	.byte	MOD, 0
	.byte	N03
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	N12, Ds1
	.byte	W12
	.byte	VOL, 77
	.byte	N12, En1, v127
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Bn1
	.byte	W12
mus_rg_encounter_gym_leader_4_B1:
	.byte	BEND, 64
	.byte	N12, En1, v127
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	N06, Bn1
	.byte	W06
	.byte	N03, Cs2, v120
	.byte	W03
	.byte	Ds2
	.byte	W03
	.byte	N12, En2, v127
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	N06, Cs2
	.byte	W06
	.byte	N03, Ds2, v120
	.byte	W03
	.byte	Fn2
	.byte	W03
	.byte	N12, Fs2, v127
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	N06, Dn2
	.byte	W06
	.byte	N03, En2, v120
	.byte	W03
	.byte	Fs2
	.byte	W03
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	N06, Fs1
	.byte	W06
	.byte	Cn2, v120
	.byte	W06
	.byte	N12, Cs2, v127
	.byte	W12
	.byte	N03, Fs1, v120
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Fs1, v127
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_4_B1
	.byte	FINE

mus_rg_encounter_gym_leader_5: @ 0x0890CEB7
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 56
	.byte	BEND, 66
	.byte	N06, En4, v127
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	N72, Bn3
	.byte	W36
	.byte	MOD, 5
	.byte	W36
	.byte	0
	.byte	N12, En3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Bn3
	.byte	W12
mus_rg_encounter_gym_leader_5_B1:
	.byte	MOD, 1
	.byte	N36, En5, v127
	.byte	W36
	.byte	Ds5
	.byte	W36
	.byte	N24, Cs5
	.byte	W24
	.byte	N12, Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N03, Gs4, v120
	.byte	W03
	.byte	An4, v032
	.byte	W03
	.byte	N06, Gs4
	.byte	W06
	.byte	N12, Fs4, v127
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N96, Fn5
	.byte	W48
	.byte	MOD, 7
	.byte	W48
	.byte	0
	.byte	N96, En5
	.byte	W48
	.byte	MOD, 7
	.byte	W48
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_5_B1
	.byte	FINE

mus_rg_encounter_gym_leader_6: @ 0x0890CF25
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 79
	.byte	N06, Dn2, v120
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Dn1
	.byte	N24, Cs2, v080
	.byte	W24
	.byte	N06, Cn1, v120
	.byte	N48, Cn3, v080
	.byte	W12
	.byte	N06, Dn1, v120
	.byte	W18
	.byte	Cn1
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	Cn1, v096
	.byte	N48, En2, v072
	.byte	W18
	.byte	N06, Cn1, v096
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
mus_rg_encounter_gym_leader_6_B1:
	.byte	N06, Cn1, v096
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	Dn1
	.byte	W12
	.byte	Cn1
	.byte	W06
	.byte	N03
	.byte	W30
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	Dn1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn1
	.byte	W18
	.byte	Dn1
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	Dn1
	.byte	W12
	.byte	Cn1
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Dn1
	.byte	W24
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_6_B1
	.byte	FINE

mus_rg_encounter_gym_leader_7: @ 0x0890CFA1
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 38
	.byte	W96
	.byte	N06, Cn5, v096
	.byte	W12
	.byte	N03, Cn5, v044
	.byte	W12
	.byte	N06, Cn5, v096
	.byte	W12
	.byte	N03, Cn5, v044
	.byte	W12
	.byte	N06, Cn5, v096
	.byte	W12
	.byte	N03, Cn5, v044
	.byte	W12
	.byte	Cn5, v096
	.byte	W03
	.byte	Cn5, v044
	.byte	W03
	.byte	N03
	.byte	W06
	.byte	Cn5, v064
	.byte	W06
	.byte	Cn5, v044
	.byte	W06
mus_rg_encounter_gym_leader_7_B1:
	.byte	N06, Cn5, v108
	.byte	W12
	.byte	N03, Cn5, v052
	.byte	W12
	.byte	Cn5, v088
	.byte	W12
	.byte	Cn5, v056
	.byte	W12
	.byte	Cn5, v064
	.byte	W12
	.byte	N06, Cn5, v112
	.byte	W12
	.byte	N03, Cn5, v060
	.byte	W12
	.byte	Cn5, v040
	.byte	W12
	.byte	N06, Cn5, v096
	.byte	W12
	.byte	N03, Cn5, v048
	.byte	W12
	.byte	Cn5, v092
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v064
	.byte	W12
	.byte	N06, Cn5, v108
	.byte	W12
	.byte	N03, Cn5, v092
	.byte	W12
	.byte	Cn5, v052
	.byte	W12
	.byte	N06, Cn5, v108
	.byte	W12
	.byte	N03, Cn5, v048
	.byte	W12
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v064
	.byte	W12
	.byte	N06, Cn5, v100
	.byte	W12
	.byte	N03, Cn5, v084
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	N06, Cn5, v096
	.byte	W12
	.byte	N03, Cn5, v048
	.byte	W12
	.byte	Cn5, v088
	.byte	W12
	.byte	Cn5, v044
	.byte	W12
	.byte	Cn5, v064
	.byte	W12
	.byte	N06, Cn5, v108
	.byte	W12
	.byte	N03, Cn5, v088
	.byte	W06
	.byte	Cn5, v044
	.byte	W03
	.byte	VOICE, 126
	.byte	W03
	.byte	N12, Gn5, v104
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_encounter_gym_leader_7_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_encounter_gym_leader
mus_rg_encounter_gym_leader: @ 0x0890D058
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_encounter_boy  @ tone
	.4byte mus_rg_encounter_gym_leader_1, mus_rg_encounter_gym_leader_2, mus_rg_encounter_gym_leader_3, mus_rg_encounter_gym_leader_4, mus_rg_encounter_gym_leader_5, mus_rg_encounter_gym_leader_6, mus_rg_encounter_gym_leader_7  @ parts
