.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_union_room_1: @ 0x088FEF20
	.byte	KEYSH, 0
	.byte	TEMPO, 67
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 63
	.byte	PAN, 112
	.byte	N06, Cn3, v096
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Bn3
	.byte	W06
mus_rg_union_room_1_B1:
	.byte	VOL, 63
	.byte	N36, Cn4, v080
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N12, Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fs3
	.byte	W96
	.byte	N24, En3, v072
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	Gn3
	.byte	W24
	.byte	Dn3
	.byte	W12
	.byte	MOD, 3
	.byte	W12
mus_rg_union_room_1_000:
	.byte	MOD, 0
	.byte	N12, Cn4, v072
	.byte	W12
	.byte	N48, Bn3
	.byte	W12
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N12
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	PEND
mus_rg_union_room_1_001:
	.byte	MOD, 0
	.byte	N36, Bn3, v072
	.byte	W12
	.byte	MOD, 3
	.byte	W24
	.byte	0
	.byte	N12, Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	MOD, 0
	.byte	N48, An3
	.byte	W24
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N48, Fs3
	.byte	W24
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N24
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	MOD, 0
	.byte	N12, Dn4
	.byte	W12
	.byte	N48, Cn4
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 51
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N12, Gn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	MOD, 0
	.byte	N36, Fs4
	.byte	W15
	.byte	MOD, 3
	.byte	W21
	.byte	0
	.byte	N12, En4
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	MOD, 0
	.byte	N12, Bn3
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N12, Bn3
	.byte	W12
	.byte	N48, An3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 50
	.byte	W12
	.byte	45
	.byte	W12
	.byte	VOICE, 17
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N24, En3
	.byte	W24
	.byte	Bn2
	.byte	W24
	.byte	Gn3
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_union_room_1_000
	.byte	PATT
	.4byte	mus_rg_union_room_1_001
	.byte	MOD, 0
	.byte	N48, An3, v072
	.byte	W24
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N24, Fs3
	.byte	W24
	.byte	En3
	.byte	W24
	.byte	MOD, 0
	.byte	N24, Fs3
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	MOD, 0
	.byte	N12, Dn4
	.byte	W12
	.byte	N48, Cn4
	.byte	W12
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N12, An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	MOD, 0
	.byte	N24, Dn4
	.byte	W24
	.byte	Cn4
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Gn3
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	N12, Gn3
	.byte	W12
	.byte	VOICE, 24
	.byte	N24
	.byte	W24
	.byte	N24
	.byte	W12
	.byte	W12
	.byte	N12, Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N60, Fs3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 49
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 34
	.byte	W12
	.byte	63
	.byte	N12, Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N48, Gn3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 50
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N24, Fs4
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	N18, Gn3
	.byte	W18
	.byte	N06, Fs3
	.byte	W06
	.byte	N12, En3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N60, Gn3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 49
	.byte	W12
	.byte	45
	.byte	W12
	.byte	63
	.byte	W12
	.byte	N12, Dn3
	.byte	W03
	.byte	MOD, 0
	.byte	W09
	.byte	N12, En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N60, Fs3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 49
	.byte	W12
	.byte	45
	.byte	W12
	.byte	63
	.byte	W12
	.byte	N12, Dn3
	.byte	W03
	.byte	MOD, 0
	.byte	W09
	.byte	N12, En3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N48, Gn3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 49
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	N24, Fs4
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	Cn4
	.byte	W24
	.byte	N12, Bn3
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	N48, Bn3
	.byte	W12
	.byte	VOL, 56
	.byte	MOD, 3
	.byte	W12
	.byte	VOL, 49
	.byte	W12
	.byte	45
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_union_room_1_B1
	.byte	MOD, 0
	.byte	VOL, 63
	.byte	FINE

mus_rg_union_room_2: @ 0x088FF13B
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 90
	.byte	N06, Gn3, v120
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Ds4
	.byte	W06
mus_rg_union_room_2_B1:
	.byte	VOICE, 24
	.byte	VOL, 90
	.byte	N36, En4, v127
	.byte	W12
	.byte	VOL, 79
	.byte	MOD, 6
	.byte	W12
	.byte	VOL, 68
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N12, Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W60
	.byte	N06, Dn3, v120
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	N24, Gn3, v127
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	Gn3
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	0
	.byte	N12, En4
	.byte	W12
	.byte	N84, Dn4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N36, Gn4
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	N12, Fs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	MOD, 0
	.byte	N96, Cn4
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N24, An3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	Cn4
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	MOD, 0
	.byte	N12, Fs4
	.byte	W12
	.byte	N84, En4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	90
	.byte	MOD, 0
	.byte	N36, An4
	.byte	W12
	.byte	VOL, 79
	.byte	W03
	.byte	MOD, 5
	.byte	W09
	.byte	VOL, 68
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N12, Gn4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	MOD, 0
	.byte	N96, Dn4
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	VOICE, 17
	.byte	VOL, 90
	.byte	MOD, 0
	.byte	N24, Gn4, v112
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	Gn4
	.byte	W24
	.byte	MOD, 0
	.byte	N12, En5
	.byte	W12
	.byte	N84, Dn5
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	90
	.byte	MOD, 0
	.byte	N36, Gn5
	.byte	W12
	.byte	MOD, 5
	.byte	W24
	.byte	0
	.byte	N12, Fs5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	MOD, 0
	.byte	N96, Cn5
	.byte	W24
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	90
	.byte	MOD, 0
	.byte	N24, An4
	.byte	W24
	.byte	Fs4
	.byte	W24
	.byte	Cn5
	.byte	W24
	.byte	An4
	.byte	W24
	.byte	MOD, 0
	.byte	N12, Fs5
	.byte	W12
	.byte	N84, En5
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	90
	.byte	MOD, 0
	.byte	N36, An5
	.byte	W12
	.byte	VOL, 79
	.byte	W03
	.byte	MOD, 5
	.byte	W09
	.byte	VOL, 68
	.byte	W12
	.byte	90
	.byte	MOD, 0
	.byte	N12, Gn5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	N12, Gn5
	.byte	W12
	.byte	VOICE, 24
	.byte	N12, Dn4, v127
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	N60, Fs4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N12, Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	VOL, 90
	.byte	N60, Gn4
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N12, Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	N24, An4
	.byte	W24
	.byte	Fs4
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	Cn5
	.byte	W24
	.byte	N18, Bn4, v120
	.byte	W18
	.byte	N06, Cn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	N03, Cn5, v092
	.byte	W03
	.byte	Bn4, v080
	.byte	W03
	.byte	N12, An4, v127
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	VOICE, 17
	.byte	N12, Dn5, v112
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N60, Fs5
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N12, Dn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	VOL, 90
	.byte	N60, Gn5
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	N12, Dn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	N24, An5
	.byte	W24
	.byte	Fs5
	.byte	W24
	.byte	Cn6
	.byte	W24
	.byte	An5
	.byte	W24
	.byte	N96, Dn6
	.byte	W12
	.byte	MOD, 5
	.byte	W12
	.byte	VOL, 79
	.byte	W12
	.byte	68
	.byte	W12
	.byte	56
	.byte	W12
	.byte	45
	.byte	W12
	.byte	34
	.byte	W12
	.byte	22
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_union_room_2_B1
	.byte	MOD, 0
	.byte	VOL, 90
	.byte	FINE

mus_rg_union_room_3: @ 0x088FF372
	.byte	KEYSH, 0
	.byte	VOICE, 87
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 0
	.byte	VOL, 44
	.byte	N06, En2, v120
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Ds3
	.byte	W06
mus_rg_union_room_3_B1:
	.byte	N36, En3, v127
	.byte	W36
	.byte	N12, Dn3, v120
	.byte	W12
	.byte	N06, An2
	.byte	W12
	.byte	Bn2, v127
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	N12, Dn3
	.byte	W48
	.byte	VOICE, 80
	.byte	W12
	.byte	N06, Dn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 0
	.byte	VOL, 28
	.byte	N06, Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Bn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Bn2
	.byte	W12
mus_rg_union_room_3_000:
	.byte	PAN, 0
	.byte	N06, Gn2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Bn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
	.byte	PEND
mus_rg_union_room_3_001:
	.byte	PAN, 0
	.byte	N06, Gn2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Dn3
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Dn3
	.byte	W12
	.byte	PEND
mus_rg_union_room_3_002:
	.byte	PAN, 0
	.byte	N06, Fs2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Cn3
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Cn3
	.byte	W12
	.byte	PEND
mus_rg_union_room_3_003:
	.byte	PAN, 0
	.byte	N06, Fs2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, An2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, An2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	PEND
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, An2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn2
	.byte	W12
	.byte	En2, v120
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
mus_rg_union_room_3_004:
	.byte	PAN, 0
	.byte	N06, An2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Cn3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Cn3
	.byte	W12
	.byte	PEND
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Cn3
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
mus_rg_union_room_3_005:
	.byte	PAN, 0
	.byte	N06, Gn2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Bn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Bn2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_union_room_3_000
	.byte	PATT
	.4byte	mus_rg_union_room_3_001
	.byte	PATT
	.4byte	mus_rg_union_room_3_002
	.byte	PAN, 0
	.byte	N06, Fs2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, An2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, En2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, An2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Fs2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Dn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Dn3
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	W12
	.byte	N06, Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	W12
	.byte	N06, Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06
	.byte	W24
	.byte	PAN, 0
	.byte	N06, Dn3
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_union_room_3_003
	.byte	PATT
	.4byte	mus_rg_union_room_3_005
	.byte	PATT
	.4byte	mus_rg_union_room_3_004
	.byte	PAN, 0
	.byte	N06, Gn2, v127
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Bn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Bn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 0
	.byte	N06, Gn2
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_union_room_3_003
	.byte	PATT
	.4byte	mus_rg_union_room_3_005
	.byte	PATT
	.4byte	mus_rg_union_room_3_004
	.byte	PATT
	.4byte	mus_rg_union_room_3_000
	.byte	GOTO
	.4byte	mus_rg_union_room_3_B1
	.byte	FINE

mus_rg_union_room_4: @ 0x088FF59D
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 56
	.byte	W24
mus_rg_union_room_4_B1:
	.byte	N36, En2, v120
	.byte	W36
	.byte	N12, Dn2
	.byte	W12
	.byte	N06, Cn2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	N12, Dn1
	.byte	W60
	.byte	N06, Cn2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An1
	.byte	W12
mus_rg_union_room_4_000:
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	PEND
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Cn3, v096
	.byte	W06
	.byte	Cn3, v032
	.byte	W06
	.byte	N12, Bn1, v120
	.byte	W12
	.byte	N06, Cs3, v096
	.byte	W06
	.byte	Cs3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v100
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
mus_rg_union_room_4_001:
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, An3, v096
	.byte	W06
	.byte	An3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	PEND
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Ds3, v096
	.byte	W06
	.byte	Ds3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Fn3, v096
	.byte	W06
	.byte	Fn3, v032
	.byte	W06
	.byte	N12, Cn2, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Ds3, v096
	.byte	W06
	.byte	Ds3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Cn2, v120
	.byte	W12
	.byte	N06, Cn3, v096
	.byte	W06
	.byte	Cn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_union_room_4_000
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Bn1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_union_room_4_001
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Ds3, v096
	.byte	W06
	.byte	Ds3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Cn2, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Fn3, v096
	.byte	W06
	.byte	Fn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Cn2, v120
	.byte	W12
	.byte	N06, Cn4, v088
	.byte	W06
	.byte	Cn4, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Bn2, v096
	.byte	W06
	.byte	Bn2, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Cn2, v120
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N06, An3, v096
	.byte	W06
	.byte	An3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Fn3, v096
	.byte	W06
	.byte	Fn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Bn1, v120
	.byte	W12
	.byte	N06, Bn3, v096
	.byte	W06
	.byte	Bn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, Bn1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Fn3, v096
	.byte	W06
	.byte	Fn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Cn4, v096
	.byte	W06
	.byte	Cn4, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Bn3, v096
	.byte	W06
	.byte	Bn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Dn4, v072
	.byte	W06
	.byte	Dn4, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, Cn3, v096
	.byte	W06
	.byte	Cn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, An1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, En3, v096
	.byte	W06
	.byte	En3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	N12, Fs1, v120
	.byte	W12
	.byte	N06, An3, v096
	.byte	W06
	.byte	An3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Fs3, v096
	.byte	W06
	.byte	Fs3, v032
	.byte	W06
	.byte	N12, En1, v120
	.byte	W12
	.byte	N06, Cn4, v096
	.byte	W06
	.byte	Cn4, v032
	.byte	W06
	.byte	N12, Fn1, v120
	.byte	W12
	.byte	N06, An3, v096
	.byte	W06
	.byte	An3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Bn3, v096
	.byte	W06
	.byte	Bn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, An3, v096
	.byte	W06
	.byte	An3, v032
	.byte	W06
	.byte	N12, Gn1, v120
	.byte	W12
	.byte	N06, Gn3, v096
	.byte	W06
	.byte	Gn3, v032
	.byte	W06
	.byte	N12, Dn1, v120
	.byte	W12
	.byte	N06, Dn3, v096
	.byte	W06
	.byte	Dn3, v032
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_union_room_4_B1
	.byte	FINE

mus_rg_union_room_5: @ 0x088FF997
	.byte	KEYSH, 0
	.byte	VOICE, 73
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 34
	.byte	W24
mus_rg_union_room_5_B1:
	.byte	VOICE, 73
	.byte	W96
	.byte	W12
	.byte	N06, Dn5, v127
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	N03, Dn5
	.byte	W03
	.byte	En5, v120
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	Dn5, v096
	.byte	W03
	.byte	En5, v076
	.byte	W03
	.byte	Dn5, v068
	.byte	W03
	.byte	En5, v060
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	En5, v032
	.byte	W03
	.byte	W96
	.byte	VOL, 34
	.byte	N06, Dn5, v120
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	N12, Dn5
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	W96
	.byte	VOL, 29
	.byte	W12
	.byte	N06, Dn6
	.byte	W06
	.byte	Cs6
	.byte	W06
	.byte	Dn6
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Cs6
	.byte	W06
	.byte	N03, Dn6
	.byte	W03
	.byte	Ds6, v060
	.byte	W03
	.byte	Dn6, v120
	.byte	W03
	.byte	Ds6, v064
	.byte	W03
	.byte	Dn6, v120
	.byte	W03
	.byte	Ds6, v060
	.byte	W03
	.byte	Dn6, v120
	.byte	W03
	.byte	Ds6, v060
	.byte	W03
	.byte	Dn6, v092
	.byte	W03
	.byte	Ds6, v040
	.byte	W03
	.byte	Dn6, v064
	.byte	W03
	.byte	Ds6, v028
	.byte	W03
	.byte	Dn6, v064
	.byte	W03
	.byte	Ds6, v028
	.byte	W03
	.byte	Dn6, v060
	.byte	W03
	.byte	Ds6, v032
	.byte	W03
	.byte	W96
	.byte	N06, Bn5, v120
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Gn5
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	W96
	.byte	VOICE, 73
	.byte	N06, Dn6
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Cs6
	.byte	W06
	.byte	Dn6
	.byte	W06
	.byte	Cs6
	.byte	W06
	.byte	Dn6
	.byte	W06
	.byte	En6
	.byte	W06
	.byte	N12, Dn6
	.byte	W12
	.byte	Cn6
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	W96
	.byte	VOICE, 14
	.byte	VOL, 36
	.byte	W24
	.byte	N24, Fs5
	.byte	W24
	.byte	En5
	.byte	W24
	.byte	Dn5
	.byte	W24
	.byte	W96
	.byte	W24
	.byte	Gn5
	.byte	W24
	.byte	Fs5
	.byte	W24
	.byte	En5
	.byte	W24
	.byte	An5
	.byte	W96
	.byte	W24
	.byte	Fs5
	.byte	W24
	.byte	En5
	.byte	W24
	.byte	Fs5
	.byte	W24
	.byte	An5
	.byte	W48
	.byte	Dn5
	.byte	W48
	.byte	VOICE, 14
	.byte	N24, Gn5
	.byte	W24
	.byte	Dn5
	.byte	W24
	.byte	Gn5
	.byte	W48
	.byte	VOICE, 73
	.byte	VOL, 34
	.byte	N03, Gs5
	.byte	W03
	.byte	N09, Gn5
	.byte	W09
	.byte	N12, Fs5
	.byte	W12
	.byte	N06, En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	N12, Dn5
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	N06, Bn5
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	N24, Cn5
	.byte	W24
	.byte	An4
	.byte	W24
	.byte	Fs4
	.byte	W24
	.byte	En5
	.byte	W24
	.byte	N06, Gn5
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	N03, Gn5
	.byte	W03
	.byte	An5
	.byte	W03
	.byte	Gn5
	.byte	W03
	.byte	An5
	.byte	W03
	.byte	Gn5
	.byte	W03
	.byte	An5
	.byte	W03
	.byte	Gn5
	.byte	W03
	.byte	An5
	.byte	W03
	.byte	Gn5, v096
	.byte	W03
	.byte	An5, v076
	.byte	W03
	.byte	Gn5, v088
	.byte	W03
	.byte	An5, v064
	.byte	W03
	.byte	Gn5
	.byte	W03
	.byte	An5, v048
	.byte	W03
	.byte	Gn5, v056
	.byte	W03
	.byte	An5, v032
	.byte	W03
	.byte	VOICE, 14
	.byte	VOL, 43
	.byte	N24, Fs5, v120
	.byte	W48
	.byte	Dn5
	.byte	W48
	.byte	VOL, 48
	.byte	N24, Gn5
	.byte	W48
	.byte	Dn5
	.byte	W48
	.byte	An4
	.byte	W24
	.byte	Fs4
	.byte	W24
	.byte	Cn5
	.byte	W24
	.byte	An4
	.byte	W24
	.byte	Dn5
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_union_room_5_B1
	.byte	FINE

mus_rg_union_room_6: @ 0x088FFB3C
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 44
	.byte	W24
mus_rg_union_room_6_B1:
	.byte	PAN, 96
	.byte	N12, En2, v120
	.byte	W24
	.byte	PAN, 32
	.byte	W12
	.byte	N06, An1
	.byte	W06
	.byte	An1, v080
	.byte	W06
	.byte	N12, An1, v120
	.byte	W24
	.byte	PAN, 96
	.byte	N12, An2
	.byte	W12
	.byte	PAN, 32
	.byte	N12, Dn3
	.byte	W12
	.byte	N24, Dn2
	.byte	W96
	.byte	Gn1
	.byte	W96
	.byte	PAN, 96
	.byte	W24
	.byte	N12, Dn2
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Bn1
	.byte	W24
	.byte	PAN, 96
	.byte	N12, An1
	.byte	W24
	.byte	PAN, 32
	.byte	N24, Gn1
	.byte	W96
	.byte	PAN, 96
	.byte	N12, An2
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Dn2
	.byte	W24
	.byte	PAN, 96
	.byte	N12, An2
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Dn2
	.byte	W24
	.byte	PAN, 96
	.byte	N24, An1
	.byte	W96
	.byte	W96
	.byte	Dn2
	.byte	W96
	.byte	N24
	.byte	W24
	.byte	PAN, 32
	.byte	N24, An1
	.byte	W24
	.byte	PAN, 96
	.byte	N24, Dn2
	.byte	W24
	.byte	PAN, 32
	.byte	N24, An1
	.byte	W24
	.byte	PAN, 96
	.byte	N24, Gn1
	.byte	W72
	.byte	PAN, 32
	.byte	N12
	.byte	W24
	.byte	PAN, 96
	.byte	N24, Dn2
	.byte	W96
	.byte	N24
	.byte	W48
	.byte	PAN, 32
	.byte	N24, Gn1
	.byte	W48
	.byte	PAN, 96
	.byte	N06
	.byte	N24, Cn2
	.byte	W96
	.byte	W96
	.byte	PAN, 32
	.byte	N24
	.byte	W96
	.byte	W96
	.byte	PAN, 96
	.byte	N24, Gn2
	.byte	W24
	.byte	PAN, 32
	.byte	N24, Dn2
	.byte	W24
	.byte	PAN, 96
	.byte	N24, Gn2
	.byte	W48
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	N12
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Dn2
	.byte	W24
	.byte	PAN, 96
	.byte	N12, Gn2
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Dn2
	.byte	W24
	.byte	W48
	.byte	N12
	.byte	W48
	.byte	W48
	.byte	Gn1
	.byte	W48
	.byte	W48
	.byte	PAN, 96
	.byte	N12, An2
	.byte	W24
	.byte	PAN, 32
	.byte	N12, Dn2
	.byte	W24
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_union_room_6_B1
	.byte	FINE

mus_rg_union_room_7: @ 0x088FFC09
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 74
	.byte	W24
mus_rg_union_room_7_B1:
	.byte	N48, Cs2, v120
	.byte	W48
	.byte	An2
	.byte	W48
	.byte	Gn2
	.byte	W96
	.byte	An2
	.byte	W96
	.byte	W96
	.byte	Cs2
	.byte	W96
	.byte	N12
	.byte	W96
	.byte	N48, An2
	.byte	W96
	.byte	W96
	.byte	N48
	.byte	W96
	.byte	W96
	.byte	Gn2
	.byte	W96
	.byte	N24, An2
	.byte	W96
	.byte	Gn2
	.byte	W48
	.byte	Cs2
	.byte	W48
	.byte	Bn2
	.byte	W96
	.byte	N48, Cs2
	.byte	W96
	.byte	N24, An2
	.byte	W96
	.byte	N48, Bn2
	.byte	W48
	.byte	Cs2
	.byte	W48
	.byte	W72
	.byte	N24, An2
	.byte	W24
	.byte	N48, Cs2
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	An2
	.byte	W96
	.byte	Cs2
	.byte	W96
	.byte	Bn2
	.byte	W96
	.byte	Cs2
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_union_room_7_B1
	.byte	FINE

mus_rg_union_room_8: @ 0x088FFC54
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 41
	.byte	W24
mus_rg_union_room_8_B1:
	.byte	N01, Gn3, v120
	.byte	W36
	.byte	N01
	.byte	W03
	.byte	Gn3, v064
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W12
	.byte	N01
	.byte	W03
	.byte	Gn3, v064
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W06
	.byte	Gn3, v064
	.byte	W06
	.byte	Gn3, v120
	.byte	W60
	.byte	Gn3, v064
	.byte	W12
	.byte	N01
	.byte	W12
	.byte	Gn3, v120
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
mus_rg_union_room_8_000:
	.byte	N01, Gn3, v120
	.byte	W06
	.byte	Gn3, v048
	.byte	W06
	.byte	Gn3, v112
	.byte	W12
	.byte	Gn3, v048
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v052
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	N01
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W12
	.byte	PEND
mus_rg_union_room_8_001:
	.byte	N01, Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v044
	.byte	W03
	.byte	Gn3, v100
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	N01
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
mus_rg_union_room_8_002:
	.byte	N01, Gn3, v120
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W06
	.byte	Gn3, v040
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	N01
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
	.byte	N01, Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v040
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	N01
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
	.byte	PATT
	.4byte	mus_rg_union_room_8_002
mus_rg_union_room_8_003:
	.byte	N01, Gn3, v120
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W06
	.byte	Gn3, v048
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v064
	.byte	W12
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	PEND
mus_rg_union_room_8_004:
	.byte	N01, Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v064
	.byte	W06
	.byte	Gn3, v108
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v064
	.byte	W12
	.byte	PEND
mus_rg_union_room_8_005:
	.byte	N01, Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	Gn3, v056
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v064
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	Gn3, v108
	.byte	W12
	.byte	Gn3, v084
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	PEND
	.byte	N01
	.byte	W12
	.byte	Gn3, v048
	.byte	W06
	.byte	Gn3, v120
	.byte	W06
	.byte	N01
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v064
	.byte	W06
	.byte	Gn3, v108
	.byte	W06
	.byte	Gn3, v120
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W06
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
	.byte	PATT
	.4byte	mus_rg_union_room_8_002
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
	.byte	N01, Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	Gn3, v064
	.byte	W06
	.byte	Gn3, v096
	.byte	W06
	.byte	Gn3, v064
	.byte	W06
	.byte	Gn3, v120
	.byte	W12
	.byte	N01
	.byte	W12
	.byte	N01
	.byte	W06
	.byte	N01
	.byte	W03
	.byte	Gn3, v048
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	N01
	.byte	W03
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
	.byte	PATT
	.4byte	mus_rg_union_room_8_001
	.byte	PATT
	.4byte	mus_rg_union_room_8_000
	.byte	PATT
	.4byte	mus_rg_union_room_8_002
	.byte	PATT
	.4byte	mus_rg_union_room_8_002
	.byte	PATT
	.4byte	mus_rg_union_room_8_003
	.byte	PATT
	.4byte	mus_rg_union_room_8_004
	.byte	PATT
	.4byte	mus_rg_union_room_8_005
	.byte	GOTO
	.4byte	mus_rg_union_room_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_union_room
mus_rg_union_room: @ 0x088FFE74
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_game_corner  @ tone
	.4byte mus_rg_union_room_1, mus_rg_union_room_2, mus_rg_union_room_3, mus_rg_union_room_4, mus_rg_union_room_5, mus_rg_union_room_6, mus_rg_union_room_7, mus_rg_union_room_8  @ parts
