.include "sound/MPlayDef.s"

	.section .rodata

mus_b_dome_lobby_1: @ 0x088CAC8C
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 56
	.byte	N06, Cn1, v112
	.byte	N06, Fn1
	.byte	W24
	.byte	Cn1
	.byte	N06, Fn1
	.byte	W24
	.byte	Dn1
	.byte	N06, Ds1
	.byte	W12
	.byte	Ds1, v064
	.byte	W12
	.byte	Ds1, v036
	.byte	W12
	.byte	Ds1, v028
	.byte	N06, Dn2, v112
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn1
	.byte	N12, Cn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N06, Cn1
	.byte	N12, Gn1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	N06, Dn1
	.byte	N06, Ds1
	.byte	W12
	.byte	Ds1, v064
	.byte	W12
	.byte	Ds1, v036
	.byte	W12
	.byte	Ds1, v028
	.byte	W12
mus_b_dome_lobby_1_000:
	.byte	N06, Cn1, v112
	.byte	N06, Fn1
	.byte	W24
	.byte	Cn1
	.byte	N06, Fn1
	.byte	W24
	.byte	Dn1
	.byte	N06, Ds1
	.byte	W12
	.byte	Ds1, v064
	.byte	W12
	.byte	Ds1, v036
	.byte	W12
	.byte	Ds1, v028
	.byte	N06, Dn2, v112
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PEND
	.byte	Cn1
	.byte	N12, Cn2
	.byte	W12
	.byte	N06, An1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn1
	.byte	N12, Gn1
	.byte	W12
	.byte	N06, Fn1
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	Cn1
	.byte	N36, Cs2, v068
	.byte	W12
	.byte	N06, Dn1, v112
	.byte	N06, Ds1
	.byte	W12
	.byte	Cn1
	.byte	N06, Ds1, v064
	.byte	W12
	.byte	Ds1, v112
	.byte	N12, An2, v072
	.byte	W06
	.byte	N06, Dn1, v112
	.byte	W06
mus_b_dome_lobby_1_B1:
	.byte	N06, Cn1, v112
	.byte	N06, Fn1
	.byte	N24, Gn2, v084
	.byte	W24
	.byte	N06, Cn1, v112
	.byte	N06, Fn1
	.byte	W24
	.byte	Dn1
	.byte	N06, Ds1
	.byte	W12
	.byte	Ds1, v064
	.byte	N06, Cn2, v112
	.byte	W12
	.byte	Ds1, v036
	.byte	N06, Bn1, v112
	.byte	W12
	.byte	Ds1, v028
	.byte	N06, Gn1, v112
	.byte	W12
mus_b_dome_lobby_1_001:
	.byte	N06, Cn1, v112
	.byte	N06, Fn1
	.byte	W24
	.byte	Cn1
	.byte	N06, Fn1
	.byte	W24
	.byte	Dn1
	.byte	N06, Ds1
	.byte	W12
	.byte	Ds1, v064
	.byte	W12
	.byte	Ds1, v036
	.byte	W12
	.byte	Ds1, v028
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_dome_lobby_1_000
	.byte	N06, Cn1, v112
	.byte	N12, Cn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	N06, Cn1
	.byte	N06, Dn1
	.byte	N12, Gn1
	.byte	N24, An2, v072
	.byte	W12
	.byte	N12, Fn1, v112
	.byte	W09
	.byte	N03, Dn1, v072
	.byte	W03
	.byte	N06, Dn1, v112
	.byte	N06, Ds1
	.byte	N24, Cs2, v076
	.byte	W12
	.byte	N06, Cn1, v112
	.byte	N06, Ds1, v064
	.byte	N12, Fn1, v112
	.byte	W12
	.byte	N06, Ds1, v036
	.byte	W12
	.byte	Dn1, v112
	.byte	N06, Ds1
	.byte	W06
	.byte	Dn1, v068
	.byte	W06
	.byte	Cn1, v112
	.byte	N06, Fn1
	.byte	W24
	.byte	Cn1
	.byte	N06, Fn1
	.byte	W24
	.byte	Dn1
	.byte	N06, Ds1
	.byte	W12
	.byte	Ds1, v064
	.byte	N12, Cn2, v112
	.byte	W12
	.byte	N06, Ds1, v036
	.byte	N12, Bn1, v112
	.byte	W12
	.byte	N06, Ds1, v028
	.byte	N12, Gn1, v112
	.byte	W12
	.byte	PATT
	.4byte	mus_b_dome_lobby_1_001
	.byte	PATT
	.4byte	mus_b_dome_lobby_1_000
	.byte	N06, Cn1, v112
	.byte	N06, Cn2
	.byte	W12
	.byte	An1
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	N06
	.byte	N06, Dn1
	.byte	N12, Gn1
	.byte	N12, Cs2, v076
	.byte	W12
	.byte	N06, Dn1, v112
	.byte	N12, An2, v088
	.byte	W06
	.byte	N06, Cn1, v112
	.byte	W06
	.byte	N06
	.byte	N06, Fn1
	.byte	W06
	.byte	Dn1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	Cn1
	.byte	W06
	.byte	Dn1
	.byte	N06, Ds1
	.byte	N24, Gn2, v084
	.byte	W06
	.byte	N06, Cn1, v112
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_dome_lobby_1_B1
	.byte	FINE

mus_b_dome_lobby_2: @ 0x088CADF9
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 38
	.byte	PAN, 127
	.byte	N01, Cn5, v112
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v036
	.byte	W12
	.byte	Cn5, v080
	.byte	W12
	.byte	Cn5, v048
	.byte	W12
mus_b_dome_lobby_2_000:
	.byte	N01, Cn5, v112
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v096
	.byte	W24
	.byte	PEND
mus_b_dome_lobby_2_001:
	.byte	N01, Cn5, v112
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_001
mus_b_dome_lobby_2_B1:
	.byte	N01, Cn5, v112
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v032
	.byte	W12
	.byte	Cn5, v060
	.byte	W12
	.byte	Cn5, v036
	.byte	W12
	.byte	Cn5, v080
	.byte	W12
	.byte	Cn5, v048
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_000
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_001
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_001
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_B1
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_000
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_001
	.byte	PATT
	.4byte	mus_b_dome_lobby_2_001
	.byte	GOTO
	.4byte	mus_b_dome_lobby_2_B1
	.byte	FINE

mus_b_dome_lobby_3: @ 0x088CAE9C
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 56
	.byte	PAN, 127
	.byte	W96
	.byte	W84
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	W96
	.byte	W96
mus_b_dome_lobby_3_B1:
	.byte	W96
	.byte	W84
	.byte	N12, Gn5, v064
	.byte	W12
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W84
	.byte	N12
	.byte	W12
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_b_dome_lobby_3_B1
	.byte	FINE

	.align 2, 0
	.globl mus_b_dome_lobby
mus_b_dome_lobby: @ 0x088CAEC4
	.byte 0x03, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_b_dome  @ tone
	.4byte mus_b_dome_lobby_1, mus_b_dome_lobby_2, mus_b_dome_lobby_3  @ parts
