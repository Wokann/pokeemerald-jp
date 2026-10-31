.include "sound/MPlayDef.s"

	.section .rodata

mus_roulette_1: @ 0x08881C98
	.byte	KEYSH, 0
	.byte	TEMPO, 90
	.byte	W48
	.byte	VOICE, 38
	.byte	VOL, 80
	.byte	PAN, 58
	.byte	N06, Dn1, v127
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	An0
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Bn0
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	TEMPO, 85
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	TEMPO, 80
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	TEMPO, 75
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	TEMPO, 70
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	TEMPO, 65
	.byte	Fn1
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	TEMPO, 60
	.byte	Cn1
	.byte	W12
	.byte	Fn1
	.byte	W12
	.byte	TEMPO, 55
	.byte	Dn1
	.byte	W12
	.byte	Fs1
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
	.byte	Dn2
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
	.byte	Dn2
	.byte	W12
	.byte	Dn1
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Gs1
	.byte	W12
mus_roulette_1_000:
	.byte	N06, An1, v127
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_roulette_1_000
mus_roulette_1_B1:
	.byte	PATT
	.4byte	mus_roulette_1_000
	.byte	PATT
	.4byte	mus_roulette_1_000
	.byte	GOTO
	.4byte	mus_roulette_1_B1
	.byte	W96
	.byte	FINE

mus_roulette_2: @ 0x08881D3C
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	N06, Dn3, v092
	.byte	W06
	.byte	Fs3, v072
	.byte	W06
	.byte	An3, v040
	.byte	W06
	.byte	Cs4, v048
	.byte	W06
	.byte	En4, v056
	.byte	W06
	.byte	Gn4, v064
	.byte	W06
	.byte	Bn4, v068
	.byte	W06
	.byte	Dn5, v076
	.byte	W06
	.byte	N03, Dn5, v080
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, An4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Bn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, An4
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Cn5
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Dn5
	.byte	W12
	.byte	N03, Fn5
	.byte	W12
	.byte	N12, Cn5
	.byte	W12
	.byte	N32, Gn4
	.byte	W36
	.byte	N03
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	N12, Gn4
	.byte	W12
	.byte	N03, Gn5
	.byte	W12
	.byte	N12, Dn5
	.byte	W12
	.byte	N32, Gn4
	.byte	W36
	.byte	N03
	.byte	W12
	.byte	Gn5
	.byte	W12
	.byte	N12, Gn4
	.byte	W12
	.byte	N03, Gn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
mus_roulette_2_000:
	.byte	N06, An4, v080
	.byte	W12
	.byte	N06
	.byte	W36
	.byte	N24, En4
	.byte	W24
	.byte	Gn4
	.byte	W24
	.byte	PEND
mus_roulette_2_001:
	.byte	N06, An4, v080
	.byte	W12
	.byte	N06
	.byte	W60
	.byte	N06
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	PEND
mus_roulette_2_B1:
	.byte	PATT
	.4byte	mus_roulette_2_000
	.byte	PATT
	.4byte	mus_roulette_2_001
	.byte	GOTO
	.4byte	mus_roulette_2_B1
	.byte	W96
	.byte	FINE

mus_roulette_3: @ 0x08881E0A
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 80
	.byte	PAN, 54
	.byte	W03
	.byte	N06, En3, v080
	.byte	W06
	.byte	Gn3, v064
	.byte	W06
	.byte	Bn3, v044
	.byte	W06
	.byte	Dn4, v052
	.byte	W06
	.byte	Fs4, v060
	.byte	W06
	.byte	An4, v064
	.byte	W06
	.byte	Cs5, v072
	.byte	W06
	.byte	N03, En5, v080
	.byte	W03
	.byte	An4
	.byte	W12
	.byte	N12, An3
	.byte	W12
	.byte	N03, An4
	.byte	W12
	.byte	N12, An3
	.byte	W12
	.byte	N03, An4
	.byte	W12
	.byte	N12, An3
	.byte	W12
	.byte	N03, An4
	.byte	W12
	.byte	N12, An3
	.byte	W12
	.byte	N03, An4
	.byte	W12
	.byte	N12, An3
	.byte	W12
	.byte	N03, An4
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, An4
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12, Cn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12, Cn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12, Cn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12, Cn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12, Cn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N03, Cn5
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N03
	.byte	W12
	.byte	N12, Fn4
	.byte	W12
	.byte	N32, Dn4
	.byte	W36
	.byte	N03
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Gn4
	.byte	W12
	.byte	N32, Dn4
	.byte	W36
	.byte	N03
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
	.byte	N03, Dn5
	.byte	W12
	.byte	N12, Gn3
	.byte	W12
mus_roulette_3_000:
	.byte	N06, En4, v080
	.byte	W12
	.byte	N06
	.byte	W36
	.byte	N24, An3
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	PEND
mus_roulette_3_001:
	.byte	N06, En4, v080
	.byte	W12
	.byte	N06
	.byte	W60
	.byte	N06
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	PEND
mus_roulette_3_B1:
	.byte	PATT
	.4byte	mus_roulette_3_000
	.byte	PATT
	.4byte	mus_roulette_3_001
	.byte	GOTO
	.4byte	mus_roulette_3_B1
	.byte	W96
	.byte	FINE

mus_roulette_4: @ 0x08881ED4
	.byte	KEYSH, 0
	.byte	W48
	.byte	VOICE, 4
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	N06, Dn5, v052
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
mus_roulette_4_000:
	.byte	N06, Fn5, v052
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_roulette_4_000
mus_roulette_4_001:
	.byte	N06, Gn5, v052
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_roulette_4_001
mus_roulette_4_002:
	.byte	N06, An5, v052
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_roulette_4_002
mus_roulette_4_B1:
	.byte	PATT
	.4byte	mus_roulette_4_002
	.byte	PATT
	.4byte	mus_roulette_4_002
	.byte	GOTO
	.4byte	mus_roulette_4_B1
	.byte	W96
	.byte	FINE

mus_roulette_5: @ 0x08881FA8
	.byte	KEYSH, 0
	.byte	W48
	.byte	VOICE, 5
	.byte	VOL, 80
	.byte	PAN, 112
	.byte	W12
	.byte	N06, Dn5, v032
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
mus_roulette_5_000:
	.byte	N06, En5, v032
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	PEND
mus_roulette_5_B1:
	.byte	N06, En5, v032
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	An5
	.byte	W06
	.byte	PATT
	.4byte	mus_roulette_5_000
	.byte	GOTO
	.4byte	mus_roulette_5_B1
	.byte	W96
	.byte	FINE

mus_roulette_6: @ 0x088820E1
	.byte	KEYSH, 0
	.byte	W48
	.byte	VOICE, 81
	.byte	VOL, 80
	.byte	N03, Dn2, v064
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	Bn2
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Fn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
mus_roulette_6_000:
	.byte	N03, An2, v064
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	PEND
mus_roulette_6_001:
	.byte	N03, An2, v064
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An2
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	An3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	PEND
mus_roulette_6_B1:
	.byte	PATT
	.4byte	mus_roulette_6_000
	.byte	PATT
	.4byte	mus_roulette_6_001
	.byte	GOTO
	.4byte	mus_roulette_6_B1
	.byte	W96
	.byte	FINE

mus_roulette_7: @ 0x08882201
	.byte	KEYSH, 0
	.byte	W48
	.byte	VOICE, 0
	.byte	VOL, 80
	.byte	N06, Cn1, v120
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Dn1, v112
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Fs1, v072
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
	.byte	Dn1, v112
	.byte	W12
	.byte	Fs1, v072
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
mus_roulette_7_000:
	.byte	N06, Cn1, v120
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Dn1, v112
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Dn1, v112
	.byte	W12
	.byte	Fs1, v072
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
	.byte	PEND
mus_roulette_7_001:
	.byte	N06, Cn1, v120
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Dn1, v112
	.byte	W12
	.byte	Fs1, v072
	.byte	W12
	.byte	Cn1, v120
	.byte	W12
	.byte	Fs1, v072
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
	.byte	Dn1, v112
	.byte	W12
	.byte	Fs1, v072
	.byte	W06
	.byte	Cn1, v120
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_roulette_7_000
	.byte	PATT
	.4byte	mus_roulette_7_001
	.byte	PATT
	.4byte	mus_roulette_7_000
	.byte	PATT
	.4byte	mus_roulette_7_001
	.byte	PATT
	.4byte	mus_roulette_7_000
mus_roulette_7_B1:
	.byte	PATT
	.4byte	mus_roulette_7_001
	.byte	PATT
	.4byte	mus_roulette_7_000
	.byte	GOTO
	.4byte	mus_roulette_7_B1
	.byte	W96
	.byte	FINE

	.align 2, 0
	.globl mus_roulette
mus_roulette: @ 0x08882290
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_roulette  @ tone
	.4byte 0x08881C98, 0x08881D3C, 0x08881E0A, 0x08881ED4, 0x08881FA8, 0x088820E1, 0x08882201  @ parts
