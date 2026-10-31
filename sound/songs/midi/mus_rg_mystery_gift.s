.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_mystery_gift_1: @ 0x08900900
	.byte	KEYSH, 0
	.byte	TEMPO, 62
	.byte	VOICE, 24
	.byte	VOL, 75
	.byte	N04, Cn4, v120
	.byte	W24
	.byte	N20
	.byte	W12
	.byte	MOD, 7
	.byte	W08
	.byte	0
	.byte	W04
	.byte	N16
	.byte	W08
	.byte	MOD, 7
	.byte	W08
	.byte	0
	.byte	N02, Bn3
	.byte	W08
	.byte	N16, Cn4
	.byte	W08
	.byte	MOD, 7
	.byte	W08
	.byte	N04, Dn4
	.byte	W02
	.byte	MOD, 0
	.byte	W06
mus_rg_mystery_gift_1_B1:
	.byte	N04, En4, v120
	.byte	W16
	.byte	N01, Gn3
	.byte	W08
	.byte	N16, En4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, Dn4
	.byte	W16
	.byte	N01, Gn3
	.byte	W08
	.byte	N16, Dn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	PEND
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N08, Cn4
	.byte	W08
	.byte	N04, Bn3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	N04, Dn4
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_mystery_gift_1_B1
	.byte	N16, Cn4, v120
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, Cn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	N02, An3
	.byte	W08
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	N04, Dn4
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, Fn4
	.byte	W16
	.byte	N01, An3
	.byte	W08
	.byte	N16, Fn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, An3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, En4
	.byte	W16
	.byte	N01, An3
	.byte	W08
	.byte	N16, En4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, An3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Dn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, An3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Dn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, An3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, Dn4
	.byte	W08
	.byte	Cn4
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N04, Dn4
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, Fn4
	.byte	W16
	.byte	N01, An3
	.byte	W08
	.byte	N16, Fn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, An3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N04, En4
	.byte	W16
	.byte	N01, Gn3
	.byte	W08
	.byte	N16, En4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Dn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N01, Fn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N02, Dn4
	.byte	W16
	.byte	N01, Gn3
	.byte	W08
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N02, Bn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Cn4
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N04, Dn4
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_1_B1
	.byte	FINE

mus_rg_mystery_gift_2: @ 0x08900A53
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 96
	.byte	VOL, 37
	.byte	N04, Fn3, v120
	.byte	W24
	.byte	N20
	.byte	W12
	.byte	MOD, 7
	.byte	W08
	.byte	0
	.byte	W04
	.byte	N16
	.byte	W08
	.byte	MOD, 7
	.byte	W08
	.byte	0
	.byte	N02, En3
	.byte	W08
	.byte	N16, Fn3
	.byte	W08
	.byte	MOD, 7
	.byte	W08
	.byte	N04, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
mus_rg_mystery_gift_2_B1:
	.byte	N04, Cn4, v120
	.byte	W24
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N04, Bn3
	.byte	W24
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	PEND
mus_rg_mystery_gift_2_000:
	.byte	N16, An3, v120
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N04
	.byte	W24
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N04, Bn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mystery_gift_2_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_2_000
mus_rg_mystery_gift_2_001:
	.byte	N04, Cn4, v120
	.byte	W24
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N04
	.byte	W24
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	PEND
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N04
	.byte	W24
	.byte	N16, An3
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N04, Cn4
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	PATT
	.4byte	mus_rg_mystery_gift_2_001
	.byte	N16, An3, v120
	.byte	W06
	.byte	MOD, 7
	.byte	W12
	.byte	0
	.byte	W06
	.byte	N02
	.byte	W16
	.byte	Fn3
	.byte	W08
	.byte	N16
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N02, En3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	N16, Fn3
	.byte	W06
	.byte	MOD, 7
	.byte	W10
	.byte	N04, Gn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_2_B1
	.byte	FINE

mus_rg_mystery_gift_3: @ 0x08900B1D
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 37
	.byte	N04, An3, v120
	.byte	W24
	.byte	N20
	.byte	W12
	.byte	MOD, 7
	.byte	W08
	.byte	0
	.byte	W04
	.byte	N16
	.byte	W08
	.byte	MOD, 7
	.byte	W08
	.byte	0
	.byte	N02, Gn3
	.byte	W08
	.byte	N16, An3
	.byte	W08
	.byte	MOD, 7
	.byte	W08
	.byte	N04, Bn3
	.byte	W02
	.byte	MOD, 0
	.byte	W06
mus_rg_mystery_gift_3_B1:
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_3_B1
	.byte	FINE

mus_rg_mystery_gift_4: @ 0x08900B57
	.byte	KEYSH, 0
	.byte	VOICE, 35
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 100
	.byte	N04, Gn1, v120
	.byte	W24
	.byte	N20
	.byte	W10
	.byte	VOL, 88
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N16
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N04
	.byte	W08
	.byte	Gn2
	.byte	W08
	.byte	Gn1
	.byte	W08
mus_rg_mystery_gift_4_B1:
	.byte	N04, Cn2, v120
	.byte	W40
	.byte	N02
	.byte	W08
	.byte	N04
	.byte	W40
	.byte	Gn1
	.byte	W08
	.byte	N16, Cn2
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N16
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W06
	.byte	0
	.byte	N02, Gn1
	.byte	W02
	.byte	VOL, 100
	.byte	W06
	.byte	N08, Cn2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16, Gn2
	.byte	W08
	.byte	VOL, 88
	.byte	MOD, 9
	.byte	W08
	.byte	N04, Gn1
	.byte	W02
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	W06
	.byte	N04, An1
	.byte	W24
	.byte	N16, An2
	.byte	W08
	.byte	VOL, 88
	.byte	MOD, 8
	.byte	W08
	.byte	N04, An1
	.byte	W02
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	W06
	.byte	N04
	.byte	W40
	.byte	Gn1
	.byte	W08
	.byte	N16, An1
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N16, En2
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W06
	.byte	N02, An1
	.byte	W02
	.byte	VOL, 100
	.byte	W06
	.byte	MOD, 0
	.byte	N04
	.byte	W16
	.byte	N02
	.byte	W08
	.byte	N16, En2
	.byte	W06
	.byte	MOD, 8
	.byte	W02
	.byte	VOL, 88
	.byte	W08
	.byte	MOD, 0
	.byte	N04, An1
	.byte	W02
	.byte	VOL, 100
	.byte	W06
	.byte	N04, Dn2
	.byte	W40
	.byte	An1
	.byte	W08
	.byte	Dn2
	.byte	W40
	.byte	An1
	.byte	W08
	.byte	N16, Dn2
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N08, An2
	.byte	W08
	.byte	N02, Gn2
	.byte	W08
	.byte	En2
	.byte	W08
	.byte	N04, Dn2
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	Gn1
	.byte	W40
	.byte	Dn1
	.byte	W08
	.byte	Gn1
	.byte	W40
	.byte	Dn1
	.byte	W08
	.byte	N16, Gn1
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N02, Bn1
	.byte	W16
	.byte	N04, Gn1
	.byte	W08
	.byte	N16
	.byte	W08
	.byte	VOL, 88
	.byte	W02
	.byte	MOD, 8
	.byte	W14
	.byte	VOL, 100
	.byte	MOD, 0
	.byte	N04, Gn2
	.byte	W08
	.byte	Fn2
	.byte	W08
	.byte	Gn1
	.byte	W08
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_4_B1
	.byte	FINE

mus_rg_mystery_gift_5: @ 0x08900C62
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 64
	.byte	W72
	.byte	N08, En1, v120
	.byte	W08
	.byte	N08
	.byte	W08
	.byte	Cn1
	.byte	W08
mus_rg_mystery_gift_5_B1:
	.byte	N08, Cn1, v120
	.byte	W24
	.byte	En1
	.byte	W16
	.byte	Cn1
	.byte	W08
	.byte	N08
	.byte	W24
	.byte	En1
	.byte	W16
	.byte	Cn1
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	N08, Cn1, v120
	.byte	W24
	.byte	En1
	.byte	W24
	.byte	Cn1
	.byte	W24
	.byte	En1
	.byte	W16
	.byte	Cn1
	.byte	W08
	.byte	PATT
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_5_B1
	.byte	FINE

mus_rg_mystery_gift_6: @ 0x08900CB0
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	VOL, 39
	.byte	PAN, 2
	.byte	W96
mus_rg_mystery_gift_6_B1:
	.byte	N02, Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v056
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v056
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_mystery_gift_6_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_6_B1
	.byte	N02, Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v056
	.byte	W08
	.byte	PATT
	.4byte	mus_rg_mystery_gift_6_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_6_B1
	.byte	PATT
	.4byte	mus_rg_mystery_gift_6_B1
	.byte	N02, Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W24
	.byte	Gn5, v056
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v060
	.byte	W08
	.byte	Gn5, v120
	.byte	W16
	.byte	Gn5, v056
	.byte	W08
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_6_B1
	.byte	FINE

mus_rg_mystery_gift_7: @ 0x08900D21
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	VOL, 37
	.byte	PAN, 2
	.byte	W96
mus_rg_mystery_gift_7_B1:
	.byte	W08
	.byte	N08, Dn6, v120
	.byte	W88
	.byte	W08
	.byte	N08
	.byte	W88
	.byte	W08
	.byte	N08
	.byte	W88
	.byte	W08
	.byte	N08
	.byte	W24
	.byte	N08
	.byte	W48
	.byte	N08
	.byte	W16
	.byte	W96
	.byte	W08
	.byte	N08
	.byte	W88
	.byte	W08
	.byte	N08
	.byte	W88
	.byte	W08
	.byte	N08
	.byte	W16
	.byte	N08
	.byte	W72
	.byte	GOTO
	.4byte	mus_rg_mystery_gift_7_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_mystery_gift
mus_rg_mystery_gift: @ 0x08900D50
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_mystery_gift  @ tone
	.4byte mus_rg_mystery_gift_1, mus_rg_mystery_gift_2, mus_rg_mystery_gift_3, mus_rg_mystery_gift_4, mus_rg_mystery_gift_5, mus_rg_mystery_gift_6, mus_rg_mystery_gift_7  @ parts
