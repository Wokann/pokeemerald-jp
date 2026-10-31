.include "sound/MPlayDef.s"

	.section .rodata

mus_weather_groudon_1: @ 0x088B1778
	.byte	KEYSH, 0
mus_weather_groudon_1_B1:
	.byte	TEMPO, 39
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 0
	.byte	VOL, 39
	.byte	BEND, 66
	.byte	N03, Ds6, v112
	.byte	W12
	.byte	Fs5, v064
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Ds6
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
mus_weather_groudon_1_000:
	.byte	N03, Ds6, v096
	.byte	W12
	.byte	Fs5, v064
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Ds6
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	PEND
mus_weather_groudon_1_001:
	.byte	N03, Fn6, v096
	.byte	W12
	.byte	Gs5, v064
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	Fn6
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_1_001
	.byte	PATT
	.4byte	mus_weather_groudon_1_000
	.byte	PATT
	.4byte	mus_weather_groudon_1_000
	.byte	PATT
	.4byte	mus_weather_groudon_1_001
	.byte	PATT
	.4byte	mus_weather_groudon_1_001
mus_weather_groudon_1_002:
	.byte	N03, Ds6, v096
	.byte	W09
	.byte	Ds6, v064
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	An5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Ds6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	An5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_1_002
mus_weather_groudon_1_003:
	.byte	N03, Fn6, v096
	.byte	W09
	.byte	Fn6, v064
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fn6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_1_003
	.byte	PATT
	.4byte	mus_weather_groudon_1_002
	.byte	PATT
	.4byte	mus_weather_groudon_1_002
	.byte	PATT
	.4byte	mus_weather_groudon_1_003
	.byte	PATT
	.4byte	mus_weather_groudon_1_003
	.byte	GOTO
	.4byte	mus_weather_groudon_1_B1
	.byte	FINE

mus_weather_groudon_2: @ 0x088B184D
	.byte	KEYSH, 0
mus_weather_groudon_2_B1:
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 39
	.byte	N03, Ds6, v112
	.byte	W12
	.byte	Fs5, v064
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Ds6
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
mus_weather_groudon_2_000:
	.byte	N03, Ds6, v096
	.byte	W12
	.byte	Fs5, v064
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Ds6
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	PEND
mus_weather_groudon_2_001:
	.byte	N03, Fn6, v096
	.byte	W12
	.byte	Gs5, v064
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	Fn6
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_2_001
	.byte	BEND, 62
	.byte	N03, Ds6, v096
	.byte	W12
	.byte	Fs5, v064
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Ds6
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	PATT
	.4byte	mus_weather_groudon_2_000
	.byte	PATT
	.4byte	mus_weather_groudon_2_001
	.byte	PATT
	.4byte	mus_weather_groudon_2_001
mus_weather_groudon_2_002:
	.byte	N03, Ds6, v096
	.byte	W09
	.byte	Ds6, v064
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	An5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Ds6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	An5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_2_002
mus_weather_groudon_2_003:
	.byte	N03, Fn6, v096
	.byte	W09
	.byte	Fn6, v064
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fn6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_2_003
mus_weather_groudon_2_004:
	.byte	W02
	.byte	N03, Ds6, v096
	.byte	W09
	.byte	Ds6, v064
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	An5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Ds6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	An5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fs5
	.byte	W09
	.byte	N03
	.byte	W01
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_2_004
	.byte	W02
	.byte	N03, Fn6, v096
	.byte	W09
	.byte	Fn6, v064
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fn6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W01
	.byte	W02
	.byte	Fn6, v096
	.byte	W09
	.byte	Fn6, v064
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Fn6
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Bn5
	.byte	W09
	.byte	N03
	.byte	W03
	.byte	Gs5
	.byte	W10
	.byte	GOTO
	.4byte	mus_weather_groudon_2_B1
	.byte	FINE

mus_weather_groudon_3: @ 0x088B1989
	.byte	KEYSH, 0
mus_weather_groudon_3_B1:
	.byte	VOICE, 82
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 50
	.byte	N92, Dn1, v064
	.byte	W48
	.byte	MOD, 6
	.byte	W24
	.byte	6
	.byte	W20
	.byte	N02, Cn1
	.byte	W02
	.byte	Cs1
	.byte	W02
mus_weather_groudon_3_000:
	.byte	MOD, 0
	.byte	N92, Dn1, v064
	.byte	W48
	.byte	MOD, 6
	.byte	W24
	.byte	6
	.byte	W20
	.byte	0
	.byte	N04, Ds1
	.byte	W04
	.byte	PEND
mus_weather_groudon_3_001:
	.byte	MOD, 0
	.byte	N92, En1, v064
	.byte	W48
	.byte	MOD, 6
	.byte	W24
	.byte	6
	.byte	W20
	.byte	0
	.byte	N02, Fs1
	.byte	W02
	.byte	Fn1
	.byte	W02
	.byte	PEND
mus_weather_groudon_3_002:
	.byte	MOD, 0
	.byte	N44, En1, v064
	.byte	W24
	.byte	MOD, 6
	.byte	W20
	.byte	0
	.byte	N02, Dn1
	.byte	W02
	.byte	Ds1
	.byte	W02
	.byte	MOD, 0
	.byte	N48, En1
	.byte	W24
	.byte	MOD, 6
	.byte	W24
	.byte	PEND
mus_weather_groudon_3_003:
	.byte	MOD, 0
	.byte	N92, Dn1, v064
	.byte	W48
	.byte	MOD, 6
	.byte	W24
	.byte	6
	.byte	W20
	.byte	N02, Cn1
	.byte	W02
	.byte	Cs1
	.byte	W02
	.byte	PEND
	.byte	PATT
	.4byte	mus_weather_groudon_3_000
	.byte	PATT
	.4byte	mus_weather_groudon_3_001
	.byte	PATT
	.4byte	mus_weather_groudon_3_002
	.byte	PATT
	.4byte	mus_weather_groudon_3_003
	.byte	PATT
	.4byte	mus_weather_groudon_3_000
	.byte	PATT
	.4byte	mus_weather_groudon_3_001
	.byte	PATT
	.4byte	mus_weather_groudon_3_002
	.byte	PATT
	.4byte	mus_weather_groudon_3_003
	.byte	PATT
	.4byte	mus_weather_groudon_3_000
	.byte	PATT
	.4byte	mus_weather_groudon_3_001
	.byte	PATT
	.4byte	mus_weather_groudon_3_002
	.byte	GOTO
	.4byte	mus_weather_groudon_3_B1
	.byte	MOD, 0
	.byte	FINE

	.align 2, 0
	.globl mus_weather_groudon
mus_weather_groudon: @ 0x088B1A34
	.byte 0x03, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_weather_groudon  @ tone
	.4byte 0x088B1778, 0x088B184D, 0x088B1989  @ parts
