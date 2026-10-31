.include "sound/MPlayDef.s"

	.section .rodata

mus_b_pyramid_top_1: @ 0x088BEC94
	.byte	KEYSH, 0
mus_b_pyramid_top_1_B1:
	.byte	TEMPO, 45
	.byte	VOICE, 46
	.byte	VOL, 76
	.byte	PAN, 16
	.byte	N06, Cn3, v048
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Bn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	PAN, 96
	.byte	N06, Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	PAN, 16
	.byte	N06, En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	PAN, 112
	.byte	N06, Cn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Cn5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	PAN, 32
	.byte	N06, Gs5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Fn4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	PAN, 112
	.byte	N06, Fn4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	PAN, 16
	.byte	N06, Cn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Bn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	PAN, 96
	.byte	N06, Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	PAN, 16
	.byte	N06, En3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, Cn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, As4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	PAN, 32
	.byte	N06, Fs5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	PAN, 64
	.byte	N06, As3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	PAN, 112
	.byte	N06, As3
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_pyramid_top_1_B1
	.byte	W96
	.byte	FINE

mus_b_pyramid_top_2: @ 0x088BED60
	.byte	KEYSH, 0
mus_b_pyramid_top_2_B1:
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 25
	.byte	TIE, Cn3, v040
	.byte	W02
	.byte	VOL, 26
	.byte	W06
	.byte	25
	.byte	W10
	.byte	27
	.byte	W02
	.byte	28
	.byte	W04
	.byte	29
	.byte	W02
	.byte	30
	.byte	W04
	.byte	31
	.byte	W02
	.byte	32
	.byte	W06
	.byte	35
	.byte	W04
	.byte	37
	.byte	W02
	.byte	41
	.byte	W04
	.byte	44
	.byte	W02
	.byte	45
	.byte	W04
	.byte	49
	.byte	W02
	.byte	51
	.byte	W04
	.byte	55
	.byte	W02
	.byte	61
	.byte	W04
	.byte	66
	.byte	W02
	.byte	69
	.byte	W04
	.byte	70
	.byte	W02
	.byte	74
	.byte	W04
	.byte	75
	.byte	W12
	.byte	76
	.byte	W02
	.byte	77
	.byte	W04
mus_b_pyramid_top_2_000:
	.byte	VOL, 25
	.byte	W02
	.byte	26
	.byte	W06
	.byte	25
	.byte	W10
	.byte	27
	.byte	W02
	.byte	28
	.byte	W04
	.byte	29
	.byte	W02
	.byte	30
	.byte	W04
	.byte	31
	.byte	W02
	.byte	32
	.byte	W06
	.byte	35
	.byte	W04
	.byte	37
	.byte	W02
	.byte	41
	.byte	W04
	.byte	44
	.byte	W02
	.byte	45
	.byte	W04
	.byte	49
	.byte	W02
	.byte	51
	.byte	W04
	.byte	55
	.byte	W02
	.byte	61
	.byte	W04
	.byte	66
	.byte	W02
	.byte	69
	.byte	W04
	.byte	70
	.byte	W02
	.byte	74
	.byte	W04
	.byte	75
	.byte	W12
	.byte	76
	.byte	W02
	.byte	77
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_pyramid_top_2_000
	.byte	PATT
	.4byte	mus_b_pyramid_top_2_000
	.byte	EOT, Cn3
	.byte	GOTO
	.4byte	mus_b_pyramid_top_2_B1
	.byte	W96
	.byte	FINE

mus_b_pyramid_top_3: @ 0x088BEDE6
	.byte	KEYSH, 0
mus_b_pyramid_top_3_B1:
	.byte	VOICE, 5
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 37
	.byte	N06, Cn1, v068
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N12, Cn3, v032
	.byte	W12
mus_b_pyramid_top_3_000:
	.byte	N06, Cn1, v068
	.byte	W18
	.byte	N06
	.byte	W18
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N12, Cn3, v032
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_b_pyramid_top_3_000
	.byte	PATT
	.4byte	mus_b_pyramid_top_3_000
	.byte	GOTO
	.4byte	mus_b_pyramid_top_3_B1
	.byte	W96
	.byte	FINE

mus_b_pyramid_top_4: @ 0x088BEE2A
	.byte	KEYSH, 0
mus_b_pyramid_top_4_B1:
	.byte	VOICE, 53
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 50
	.byte	N96, En3, v044
	.byte	W12
	.byte	VOL, 37
	.byte	W12
	.byte	32
	.byte	W12
	.byte	25
	.byte	W12
	.byte	18
	.byte	W12
	.byte	12
	.byte	W12
	.byte	7
	.byte	W12
	.byte	3
	.byte	W12
	.byte	50
	.byte	N96, Fn3
	.byte	W12
	.byte	VOL, 37
	.byte	W12
	.byte	32
	.byte	W12
	.byte	25
	.byte	W12
	.byte	18
	.byte	W12
	.byte	12
	.byte	W12
	.byte	7
	.byte	W12
	.byte	3
	.byte	W12
	.byte	50
	.byte	N96, En3
	.byte	W12
	.byte	VOL, 37
	.byte	W12
	.byte	32
	.byte	W12
	.byte	25
	.byte	W12
	.byte	18
	.byte	W12
	.byte	12
	.byte	W12
	.byte	7
	.byte	W12
	.byte	3
	.byte	W12
	.byte	50
	.byte	N96, Ds3
	.byte	W12
	.byte	VOL, 37
	.byte	W12
	.byte	32
	.byte	W12
	.byte	25
	.byte	W12
	.byte	18
	.byte	W12
	.byte	12
	.byte	W12
	.byte	7
	.byte	W12
	.byte	3
	.byte	W12
	.byte	GOTO
	.4byte	mus_b_pyramid_top_4_B1
	.byte	VOL, 0
	.byte	W96
	.byte	FINE

mus_b_pyramid_top_5: @ 0x088BEE89
	.byte	KEYSH, 0
mus_b_pyramid_top_5_B1:
	.byte	VOICE, 14
	.byte	PAN, 32
	.byte	VOL, 75
	.byte	N18, As4, v020
	.byte	W18
	.byte	N42, En4, v048
	.byte	W18
	.byte	VOL, 62
	.byte	W12
	.byte	50
	.byte	W06
	.byte	37
	.byte	W06
	.byte	PAN, 87
	.byte	N24, Cn4
	.byte	W12
	.byte	VOL, 31
	.byte	W06
	.byte	25
	.byte	W06
	.byte	PAN, 32
	.byte	VOL, 50
	.byte	N30, Cn5
	.byte	W12
	.byte	VOL, 75
	.byte	W06
	.byte	37
	.byte	W06
	.byte	25
	.byte	W06
	.byte	PAN, 96
	.byte	N42, Fn4
	.byte	W18
	.byte	VOL, 62
	.byte	W12
	.byte	50
	.byte	W06
	.byte	37
	.byte	W06
	.byte	PAN, 40
	.byte	N24, Cn4
	.byte	W12
	.byte	VOL, 31
	.byte	W06
	.byte	25
	.byte	W06
	.byte	PAN, 96
	.byte	VOL, 50
	.byte	N30, Cn5
	.byte	W12
	.byte	PAN, 32
	.byte	VOL, 75
	.byte	W06
	.byte	37
	.byte	W06
	.byte	25
	.byte	W06
	.byte	62
	.byte	N36, En4
	.byte	W18
	.byte	VOL, 50
	.byte	W12
	.byte	38
	.byte	W06
	.byte	37
	.byte	N30, Cn4
	.byte	W06
	.byte	PAN, 87
	.byte	W12
	.byte	VOL, 31
	.byte	W06
	.byte	25
	.byte	W06
	.byte	PAN, 32
	.byte	VOL, 50
	.byte	N30, Cn5
	.byte	W12
	.byte	W06
	.byte	VOL, 37
	.byte	W06
	.byte	62
	.byte	W06
	.byte	PAN, 96
	.byte	N30, Ds4
	.byte	W18
	.byte	VOL, 50
	.byte	W12
	.byte	38
	.byte	N24, Cn4
	.byte	W06
	.byte	VOL, 37
	.byte	W06
	.byte	PAN, 40
	.byte	W12
	.byte	VOL, 31
	.byte	N24, As4
	.byte	W06
	.byte	VOL, 25
	.byte	W06
	.byte	PAN, 96
	.byte	VOL, 50
	.byte	W12
	.byte	GOTO
	.4byte	mus_b_pyramid_top_5_B1
	.byte	W96
	.byte	FINE

mus_b_pyramid_top_6: @ 0x088BEF26
	.byte	KEYSH, 0
mus_b_pyramid_top_6_B1:
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 25
	.byte	N06, Cn3, v048
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Gs5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Gn3
	.byte	W06
	.byte	En3
	.byte	W06
	.byte	Dn3
	.byte	W06
	.byte	Cn3
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Fs3
	.byte	W06
	.byte	As3
	.byte	W06
	.byte	Ds4
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_pyramid_top_6_B1
	.byte	W96
	.byte	FINE

mus_b_pyramid_top_7: @ 0x088BEFBE
	.byte	KEYSH, 0
mus_b_pyramid_top_7_B1:
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 25
	.byte	BEND, 65
	.byte	N06, Cn4, v048
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Bn5
	.byte	W06
	.byte	Dn6
	.byte	W06
	.byte	En6
	.byte	W06
	.byte	Gn6
	.byte	W06
	.byte	En6
	.byte	W06
	.byte	Cn6
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Gs5
	.byte	W06
	.byte	Cn6
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	Fn6
	.byte	W06
	.byte	Gs6
	.byte	W06
	.byte	Fn6
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	Cn6
	.byte	W06
	.byte	Gs5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Gs5
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	Bn5
	.byte	W06
	.byte	Dn6
	.byte	W06
	.byte	En6
	.byte	W06
	.byte	Gn6
	.byte	W06
	.byte	En6
	.byte	W06
	.byte	Cn6
	.byte	W06
	.byte	Gn5
	.byte	W06
	.byte	En5
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Cn4
	.byte	W06
	.byte	Cn5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	As5
	.byte	W06
	.byte	Cs6
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	Fs6
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	As5
	.byte	W06
	.byte	Fs5
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	As4
	.byte	W06
	.byte	Ds5
	.byte	W06
	.byte	GOTO
	.4byte	mus_b_pyramid_top_7_B1
	.byte	W96
	.byte	FINE

	.align 2, 0
	.globl mus_b_pyramid_top
mus_b_pyramid_top: @ 0x088BF05C
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_b_pyramid_top  @ tone
	.4byte mus_b_pyramid_top_1, mus_b_pyramid_top_2, mus_b_pyramid_top_3, mus_b_pyramid_top_4, mus_b_pyramid_top_5, mus_b_pyramid_top_6, mus_b_pyramid_top_7  @ parts
