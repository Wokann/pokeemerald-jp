.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_poke_center_1: @ 0x088F17C8
	.byte	KEYSH, 0
mus_rg_poke_center_1_B1:
	.byte	TEMPO, 58
	.byte	VOICE, 4
	.byte	PAN, 32
	.byte	VOL, 33
	.byte	N12, An3, v127
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Fn4
	.byte	W24
	.byte	N12, En4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
mus_rg_poke_center_1_000:
	.byte	N12, Dn4, v127
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PEND
mus_rg_poke_center_1_001:
	.byte	N12, Cn4, v127
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N24, En4
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	PEND
	.byte	An3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N03, Dn4
	.byte	W03
	.byte	En4, v120
	.byte	W03
	.byte	N06, Dn4
	.byte	W06
	.byte	N12, Cn4, v127
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Fn4
	.byte	W24
	.byte	N12, En4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_poke_center_1_000
	.byte	PATT
	.4byte	mus_rg_poke_center_1_001
	.byte	N12, An3, v127
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	N24, Fn3
	.byte	W24
	.byte	N12, Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N24, As3
	.byte	W24
	.byte	N12, Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Gn3
	.byte	W24
	.byte	N12, En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N48, Cn4
	.byte	W48
	.byte	N12, Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N24, Dn4
	.byte	W24
	.byte	N12, Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	N24, En4
	.byte	W24
	.byte	N12, Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N24, Cn4
	.byte	W24
	.byte	N12, As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_poke_center_1_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_2: @ 0x088F18D2
	.byte	KEYSH, 0
mus_rg_poke_center_2_B1:
	.byte	VOICE, 17
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 84
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, Fn5, v096
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N24, Cn6
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N24, As5
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, An5
	.byte	W12
mus_rg_poke_center_2_000:
	.byte	N12, Gn5, v096
	.byte	W12
	.byte	N36, En5
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	W48
	.byte	PEND
mus_rg_poke_center_2_001:
	.byte	N12, En5, v096
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	N24, An5
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N24, Gn5
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, En5
	.byte	W12
	.byte	PEND
	.byte	Fn5
	.byte	W12
	.byte	N36, An5
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	W48
	.byte	N12, Fn5
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	N24, Cn6
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N24, As5
	.byte	W12
	.byte	MOD, 7
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, An5
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_poke_center_2_000
	.byte	PATT
	.4byte	mus_rg_poke_center_2_001
	.byte	N48, Fn5, v096
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	W24
	.byte	N24, Gn5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N48, An5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N48, Cn6
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, As5
	.byte	W12
	.byte	Cn6
	.byte	W12
	.byte	N03, As5
	.byte	W03
	.byte	Cn6
	.byte	W03
	.byte	N06, As5
	.byte	W06
	.byte	N12, An5
	.byte	W12
	.byte	N48, Gn5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N48, En5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N48, Gn5
	.byte	W12
	.byte	MOD, 6
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, An5
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	N48, Fn5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N48, An5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N48, Cn6
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	Cn6
	.byte	W12
	.byte	N48, Dn6
	.byte	W09
	.byte	MOD, 7
	.byte	W15
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N24, Cn6
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	N12, As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	N48, As5
	.byte	W12
	.byte	MOD, 7
	.byte	W12
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	N12, An5
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	N48, Fn5
	.byte	W15
	.byte	MOD, 7
	.byte	W09
	.byte	VOL, 72
	.byte	W12
	.byte	60
	.byte	W06
	.byte	48
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_poke_center_2_B1
	.byte	W24
	.byte	MOD, 0
	.byte	VOL, 84
	.byte	W72
	.byte	FINE

mus_rg_poke_center_3: @ 0x088F1A92
	.byte	KEYSH, 0
mus_rg_poke_center_3_B1:
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 30
	.byte	PAN, 96
	.byte	N06, Fn3, v127
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, As3
	.byte	W12
	.byte	An3
	.byte	W12
mus_rg_poke_center_3_000:
	.byte	PAN, 96
	.byte	N06, Gn3, v127
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 31
	.byte	N06, Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PEND
mus_rg_poke_center_3_001:
	.byte	PAN, 96
	.byte	N06, Gn3, v127
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 32
	.byte	N06, As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PEND
	.byte	PAN, 96
	.byte	N06, An3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 31
	.byte	N06, As3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, As3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_poke_center_3_000
	.byte	PATT
	.4byte	mus_rg_poke_center_3_001
	.byte	PAN, 96
	.byte	N06, Fn3, v127
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Fn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Fn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	PAN, 31
	.byte	N06, Cn4
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	VOICE, 48
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 31
	.byte	N12, As2
	.byte	W12
	.byte	N06, Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Gn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Gn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Gn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 31
	.byte	N06, Bn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 31
	.byte	N06, As2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 96
	.byte	N06, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 32
	.byte	N06, Gn2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 32
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 96
	.byte	N06, An2
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	PAN, 31
	.byte	N06, An2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_poke_center_3_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_4: @ 0x088F1C40
	.byte	KEYSH, 0
mus_rg_poke_center_4_B1:
	.byte	VOICE, 33
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 96
	.byte	N36, Fn1, v127
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N24, Cn2
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N12, As1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	N36, En1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N36, Cn2
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	W24
	.byte	VOL, 96
	.byte	N06, En1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	N24, Cn1
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N36, Cn2
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N12, As1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N06, Fn1
	.byte	W12
	.byte	N24, Cn1
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N36, Cn2
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N12, Dn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	N36, Fn1
	.byte	W12
	.byte	VOL, 72
	.byte	MOD, 8
	.byte	W24
	.byte	VOL, 96
	.byte	MOD, 0
	.byte	N24, Cn2
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	VOL, 96
	.byte	N12, As1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	VOL, 96
	.byte	N12, En1
	.byte	W12
	.byte	Ds1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	N36, Cn2
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	W24
	.byte	N06, En1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	N12, Cn1
	.byte	W12
	.byte	N36, Cn2
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	W12
	.byte	MOD, 0
	.byte	N12, En1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	N36, An1
	.byte	W12
	.byte	VOL, 72
	.byte	MOD, 8
	.byte	W24
	.byte	VOL, 96
	.byte	MOD, 0
	.byte	N12, Gn1
	.byte	W12
	.byte	N36, Fn1
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N12, Cn1
	.byte	W12
	.byte	N30, Fn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N06
	.byte	W48
	.byte	N12, En1
	.byte	W12
	.byte	N30, Fn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W24
	.byte	96
	.byte	MOD, 0
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N24, Fn2
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N30, Fn1
	.byte	W09
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 96
	.byte	N06
	.byte	W24
	.byte	N24, Cn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N12, En1
	.byte	W12
	.byte	N30, Fn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 96
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N12, En1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	VOL, 72
	.byte	N12, Cn1
	.byte	W12
	.byte	VOL, 96
	.byte	N30, Fn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 96
	.byte	N06
	.byte	W48
	.byte	N12, En1
	.byte	W12
	.byte	N30, Fn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	MOD, 0
	.byte	W12
	.byte	VOL, 96
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	N24, Gn1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N12, En1
	.byte	W12
	.byte	Ds1
	.byte	W12
	.byte	N24, En1
	.byte	W06
	.byte	MOD, 8
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N24, As1
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	VOL, 72
	.byte	W12
	.byte	96
	.byte	MOD, 0
	.byte	N12, Fn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	N48, Fn1
	.byte	W06
	.byte	MOD, 6
	.byte	W06
	.byte	VOL, 72
	.byte	W36
	.byte	GOTO
	.4byte	mus_rg_poke_center_4_B1
	.byte	MOD, 0
	.byte	W96
	.byte	FINE

mus_rg_poke_center_5: @ 0x088F1E14
	.byte	KEYSH, 0
mus_rg_poke_center_5_B1:
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 75
	.byte	VOL, 36
	.byte	N12, An2, v120
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	N24, Fn3
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	N12, Cn3
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	N36, Gn2
	.byte	W36
	.byte	N18, Cn3, v127
	.byte	W18
	.byte	N03, As2, v076
	.byte	W03
	.byte	An2
	.byte	W03
	.byte	N12, Gn2, v127
	.byte	W12
	.byte	As2, v120
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	N24, Cn3
	.byte	W24
	.byte	As2
	.byte	W24
	.byte	N12, Gn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	N36, Cn3
	.byte	W36
	.byte	N12, Cn3, v127
	.byte	W12
	.byte	N24, En3
	.byte	W36
	.byte	N12, An2, v120
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	N24, Fn3
	.byte	W24
	.byte	Gn3
	.byte	W24
	.byte	N12, An3
	.byte	W12
	.byte	En3
	.byte	W15
	.byte	N32, Cn3
	.byte	W32
	.byte	W01
	.byte	N18, As2, v127
	.byte	W18
	.byte	N03, An2, v080
	.byte	W03
	.byte	Gs2
	.byte	W03
	.byte	N12, Gn2, v127
	.byte	W24
	.byte	Gn2, v120
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	N24, Cn3
	.byte	W24
	.byte	Dn3
	.byte	W24
	.byte	N12, En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N36, An3
	.byte	W84
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_poke_center_5_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_6: @ 0x088F1EA7
	.byte	KEYSH, 0
mus_rg_poke_center_6_B1:
	.byte	VOICE, 14
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 36
	.byte	PAN, 52
	.byte	W96
	.byte	W48
	.byte	N18, Cn5, v127
	.byte	W18
	.byte	N03, As4, v064
	.byte	W03
	.byte	An4
	.byte	W03
	.byte	N12, Gn4, v127
	.byte	W24
	.byte	W96
	.byte	W48
	.byte	Cn5, v120
	.byte	W12
	.byte	N24, En5
	.byte	W36
	.byte	W96
	.byte	W48
	.byte	N18, As4, v127
	.byte	W18
	.byte	N03, An4, v068
	.byte	W03
	.byte	Gs4
	.byte	W03
	.byte	N12, Gn4, v127
	.byte	W24
	.byte	W96
	.byte	W48
	.byte	An4, v120
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	N24, Cn5
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_poke_center_6_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_7: @ 0x088F1EF4
	.byte	KEYSH, 0
mus_rg_poke_center_7_B1:
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 30
	.byte	PAN, 4
	.byte	N06, Fn2, v127
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 3
	.byte	N06, Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, As2
	.byte	W12
	.byte	An2
	.byte	W12
mus_rg_poke_center_7_000:
	.byte	PAN, 4
	.byte	N06, Gn2, v127
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Gn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 3
	.byte	N06, Gn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Gn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PEND
mus_rg_poke_center_7_001:
	.byte	PAN, 4
	.byte	N06, Gn2, v127
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Gn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 3
	.byte	N06, Gn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, As2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PEND
	.byte	PAN, 4
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 3
	.byte	N06, An2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, As2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	PAN, 4
	.byte	N06, Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 3
	.byte	N06, Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, As2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_poke_center_7_000
	.byte	PATT
	.4byte	mus_rg_poke_center_7_001
	.byte	PAN, 4
	.byte	N06, Fn2, v127
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PAN, 3
	.byte	N06, Fn2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	PAN, 127
	.byte	N06, Cn3
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	VOICE, 80
	.byte	PAN, 2
	.byte	VOL, 29
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	An3, v048
	.byte	W12
mus_rg_poke_center_7_002:
	.byte	N09, As3, v120
	.byte	W12
	.byte	N03, As3, v048
	.byte	W12
	.byte	As3, v064
	.byte	W12
	.byte	N09, As3, v120
	.byte	W12
	.byte	N03, As3, v048
	.byte	W12
	.byte	As3, v064
	.byte	W12
	.byte	N09, As3, v120
	.byte	W12
	.byte	N03, As3, v048
	.byte	W12
	.byte	PEND
	.byte	N09, Cn4, v120
	.byte	W12
	.byte	N03, Cn4, v048
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	Cn4, v048
	.byte	W12
	.byte	N09, Cn4, v120
	.byte	W12
	.byte	N03, Cn4, v048
	.byte	W12
	.byte	As3, v064
	.byte	W12
	.byte	As3, v048
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	As3, v064
	.byte	W12
	.byte	N09, As3, v120
	.byte	W12
	.byte	N03, As3, v048
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	N09, Cn4, v120
	.byte	W12
	.byte	N03, Cn4, v048
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	An3, v048
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_poke_center_7_002
	.byte	N09, Cn4, v120
	.byte	W12
	.byte	N03, Cn4, v048
	.byte	W12
	.byte	Cn4, v064
	.byte	W12
	.byte	Cn4, v048
	.byte	W12
	.byte	N09, As3, v120
	.byte	W12
	.byte	N03, As3, v048
	.byte	W12
	.byte	As3, v064
	.byte	W12
	.byte	As3, v048
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	An3, v064
	.byte	W12
	.byte	N09, An3, v120
	.byte	W12
	.byte	N03, An3, v048
	.byte	W12
	.byte	GOTO
	.4byte	mus_rg_poke_center_7_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_8: @ 0x088F2098
	.byte	KEYSH, 0
mus_rg_poke_center_8_B1:
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 48
	.byte	BEND, 66
	.byte	W02
	.byte	65
	.byte	W92
	.byte	W02
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	VOICE, 81
	.byte	PAN, 127
	.byte	VOL, 28
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
mus_rg_poke_center_8_000:
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	PEND
mus_rg_poke_center_8_001:
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
	.byte	N09, Fn4, v120
	.byte	W12
	.byte	N03, Fn4, v048
	.byte	W12
	.byte	Fn4, v064
	.byte	W12
	.byte	Fn4, v048
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_poke_center_8_000
	.byte	PATT
	.4byte	mus_rg_poke_center_8_001
	.byte	PATT
	.4byte	mus_rg_poke_center_8_000
	.byte	PATT
	.4byte	mus_rg_poke_center_8_001
	.byte	PATT
	.4byte	mus_rg_poke_center_8_000
	.byte	GOTO
	.4byte	mus_rg_poke_center_8_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_9: @ 0x088F2134
	.byte	KEYSH, 0
mus_rg_poke_center_9_B1:
	.byte	VOICE, 92
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 24
	.byte	N03, Fn5, v072
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	Cn6
	.byte	W24
	.byte	As5
	.byte	W24
	.byte	An5
	.byte	W12
mus_rg_poke_center_9_000:
	.byte	N03, Gn5, v072
	.byte	W12
	.byte	En5
	.byte	W84
	.byte	PEND
mus_rg_poke_center_9_001:
	.byte	N03, En5, v072
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	An5
	.byte	W24
	.byte	Gn5
	.byte	W24
	.byte	En5
	.byte	W12
	.byte	PEND
	.byte	Fn5
	.byte	W12
	.byte	An5
	.byte	W84
	.byte	Fn5
	.byte	W12
	.byte	Cn5
	.byte	W12
	.byte	Fn5
	.byte	W12
	.byte	Cn6
	.byte	W24
	.byte	As5
	.byte	W24
	.byte	An5
	.byte	W12
	.byte	PATT
	.4byte	mus_rg_poke_center_9_000
	.byte	PATT
	.4byte	mus_rg_poke_center_9_001
	.byte	N03, Fn5, v072
	.byte	W72
	.byte	Gn5
	.byte	W24
mus_rg_poke_center_9_002:
	.byte	N03, An5, v072
	.byte	W48
	.byte	Cn6
	.byte	W48
	.byte	PEND
	.byte	As5
	.byte	W12
	.byte	Cn6
	.byte	W12
	.byte	As5
	.byte	W03
	.byte	Cn6
	.byte	W03
	.byte	As5
	.byte	W06
	.byte	An5
	.byte	W12
	.byte	Gn5
	.byte	W48
	.byte	En5
	.byte	W48
	.byte	Gn5
	.byte	W48
mus_rg_poke_center_9_003:
	.byte	N03, An5, v072
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	Fn5
	.byte	W48
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_poke_center_9_002
	.byte	N03, As5, v072
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	As5
	.byte	W12
	.byte	Cn6
	.byte	W12
	.byte	Dn6
	.byte	W48
	.byte	Cn6
	.byte	W24
	.byte	As5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	As5
	.byte	W48
	.byte	PATT
	.4byte	mus_rg_poke_center_9_003
	.byte	GOTO
	.4byte	mus_rg_poke_center_9_B1
	.byte	W96
	.byte	FINE

mus_rg_poke_center_10: @ 0x088F21D4
	.byte	VOL, 96
	.byte	KEYSH, 0
mus_rg_poke_center_10_B1:
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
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
	.byte	W24
	.byte	N12, As5, v120
	.byte	W72
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_poke_center_10_B1
	.byte	W96
	.byte	FINE

	.align 2, 0
	.globl mus_rg_poke_center
mus_rg_poke_center: @ 0x088F21FC
	.byte 0x0A, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_poke_center  @ tone
	.4byte mus_rg_poke_center_1, mus_rg_poke_center_2, mus_rg_poke_center_3, mus_rg_poke_center_4, mus_rg_poke_center_5, mus_rg_poke_center_6, mus_rg_poke_center_7, mus_rg_poke_center_8, mus_rg_poke_center_9, mus_rg_poke_center_10  @ parts
