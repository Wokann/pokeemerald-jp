.include "sound/MPlayDef.s"

	.section .rodata

mus_level_up_1: @ 0x08879DD4
	.byte	KEYSH, 0
	.byte	TEMPO, 87
	.byte	VOICE, 46
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	PAN, 112
	.byte	W08
	.byte	N04, Bn3, v100
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24, Gs4
	.byte	W10
	.byte	MOD, 5
	.byte	W54
	.byte	FINE

mus_level_up_2: @ 0x08879DF3
	.byte	KEYSH, 0
	.byte	VOICE, 46
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	W08
	.byte	PAN, 48
	.byte	N04, En4, v100
	.byte	W08
	.byte	PAN, 80
	.byte	N04
	.byte	W08
	.byte	PAN, 48
	.byte	N04
	.byte	W08
	.byte	PAN, 64
	.byte	N24, Bn4
	.byte	W10
	.byte	MOD, 5
	.byte	W54
	.byte	FINE

mus_level_up_3: @ 0x08879E16
	.byte	KEYSH, 0
	.byte	VOICE, 46
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	PAN, 16
	.byte	W08
	.byte	N04, Gs3, v068
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N24, En4
	.byte	W10
	.byte	MOD, 5
	.byte	W54
	.byte	FINE

mus_level_up_4: @ 0x08879E33
	.byte	KEYSH, 0
	.byte	VOICE, 84
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	W08
	.byte	N04, Bn3, v048
	.byte	W04
	.byte	Bn3, v020
	.byte	W04
	.byte	Bn3, v048
	.byte	W04
	.byte	Bn3, v020
	.byte	W04
	.byte	Bn3, v048
	.byte	W04
	.byte	Bn3, v020
	.byte	W04
	.byte	N24, Gs4, v048
	.byte	W10
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 71
	.byte	W03
	.byte	48
	.byte	W03
	.byte	25
	.byte	W03
	.byte	10
	.byte	W03
	.byte	0
	.byte	W36
	.byte	W03
	.byte	FINE

mus_level_up_5: @ 0x08879E66
	.byte	KEYSH, 0
	.byte	VOICE, 85
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 90
	.byte	W08
	.byte	N04, En4, v048
	.byte	W04
	.byte	En4, v020
	.byte	W04
	.byte	En4, v048
	.byte	W04
	.byte	En4, v020
	.byte	W04
	.byte	En4, v048
	.byte	W04
	.byte	En4, v020
	.byte	W04
	.byte	N24, Bn4, v048
	.byte	W10
	.byte	MOD, 5
	.byte	W03
	.byte	VOL, 71
	.byte	W03
	.byte	48
	.byte	W03
	.byte	25
	.byte	W03
	.byte	10
	.byte	W03
	.byte	0
	.byte	W36
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl mus_level_up
mus_level_up: @ 0x08879E9C
	.byte 0x05, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x08879DD4, 0x08879DF3, 0x08879E16, 0x08879E33, 0x08879E66  @ parts
