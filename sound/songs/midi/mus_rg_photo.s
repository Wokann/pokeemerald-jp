.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_photo_1: @ 0x088FCDE8
	.byte	KEYSH, 0
	.byte	TEMPO, 96
	.byte	VOICE, 1
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 64
	.byte	VOL, 81
	.byte	BEND, 66
	.byte	N03, Ds4, v068
	.byte	W03
	.byte	Dn4, v032
	.byte	W03
	.byte	Fn4, v068
	.byte	W03
	.byte	Ds4, v032
	.byte	W03
	.byte	Gn4, v068
	.byte	W03
	.byte	Fn4, v032
	.byte	W03
	.byte	As4, v068
	.byte	W03
	.byte	Gn4, v032
	.byte	W03
	.byte	Ds5, v068
	.byte	W03
	.byte	As4, v032
	.byte	W03
	.byte	Fn5, v068
	.byte	W03
	.byte	Dn5, v032
	.byte	W03
	.byte	Gn5, v068
	.byte	W03
	.byte	Ds5, v032
	.byte	W03
	.byte	As5, v068
	.byte	W03
	.byte	Gn5, v032
	.byte	W03
	.byte	Ds6, v068
	.byte	W03
	.byte	As5, v056
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	Ds6, v028
	.byte	W03
	.byte	As5, v024
	.byte	W03
	.byte	Ds6, v016
	.byte	W03
	.byte	As5, v008
	.byte	W03
	.byte	VOL, 0
	.byte	W24
	.byte	0
	.byte	FINE

mus_rg_photo_2: @ 0x088FCE47
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 32
	.byte	VOL, 67
	.byte	BEND, 64
	.byte	N03, Gn4, v068
	.byte	W03
	.byte	Dn4, v032
	.byte	W03
	.byte	Gn4, v068
	.byte	W03
	.byte	Ds4, v032
	.byte	W03
	.byte	Gn4, v068
	.byte	W03
	.byte	Fn4, v032
	.byte	W03
	.byte	As4, v068
	.byte	W03
	.byte	Gn4, v032
	.byte	W03
	.byte	Ds5, v068
	.byte	W03
	.byte	As4, v032
	.byte	W03
	.byte	Fn5, v068
	.byte	W03
	.byte	Dn5, v032
	.byte	W03
	.byte	Gn5, v068
	.byte	W03
	.byte	Ds5, v032
	.byte	W03
	.byte	As5, v068
	.byte	W03
	.byte	Gn5, v032
	.byte	W03
	.byte	Ds6, v068
	.byte	W03
	.byte	As5, v056
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	Ds6, v028
	.byte	W03
	.byte	As5, v024
	.byte	W03
	.byte	Ds6, v016
	.byte	W03
	.byte	As5, v008
	.byte	W03
	.byte	VOL, 1
	.byte	W24
	.byte	FINE

mus_rg_photo_3: @ 0x088FCEA3
	.byte	KEYSH, 0
	.byte	VOICE, 4
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 96
	.byte	VOL, 59
	.byte	N03, Ds3, v068
	.byte	W03
	.byte	Dn3, v032
	.byte	W03
	.byte	Fn3, v068
	.byte	W03
	.byte	Ds3, v032
	.byte	W03
	.byte	Gn3, v068
	.byte	W03
	.byte	Fn3, v032
	.byte	W03
	.byte	As3, v068
	.byte	W03
	.byte	Gn3, v032
	.byte	W03
	.byte	Ds4, v068
	.byte	W03
	.byte	As3, v032
	.byte	W03
	.byte	Fn4, v068
	.byte	W03
	.byte	Dn4, v032
	.byte	W03
	.byte	Gn4, v068
	.byte	W03
	.byte	Ds4, v032
	.byte	W03
	.byte	As4, v068
	.byte	W03
	.byte	Gn4, v032
	.byte	W03
	.byte	Ds5, v068
	.byte	W03
	.byte	As4, v056
	.byte	W03
	.byte	Ds5, v048
	.byte	W03
	.byte	As4, v040
	.byte	W03
	.byte	Ds5, v028
	.byte	W03
	.byte	As4, v024
	.byte	W03
	.byte	Ds5, v016
	.byte	W03
	.byte	As4, v008
	.byte	W03
	.byte	VOL, 1
	.byte	W24
	.byte	0
	.byte	FINE

mus_rg_photo_4: @ 0x088FCEFE
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	PAN, 64
	.byte	VOL, 63
	.byte	BEND, 64
	.byte	N01, Cn5, v112
	.byte	W02
	.byte	An5
	.byte	W14
	.byte	N03, Gs5, v120
	.byte	W08
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

mus_rg_photo_5: @ 0x088FCF16
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	PAN, 64
	.byte	VOL, 100
	.byte	N02, Cs3, v127
	.byte	W10
	.byte	N01, Bn3, v116
	.byte	W06
	.byte	N02, En4, v127
	.byte	W08
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl mus_rg_photo
mus_rg_photo: @ 0x088FCF30
	.byte 0x05, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_photo  @ tone
	.4byte mus_rg_photo_1, mus_rg_photo_2, mus_rg_photo_3, mus_rg_photo_4, mus_rg_photo_5  @ parts
