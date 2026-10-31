.include "sound/MPlayDef.s"

	.section .rodata

mus_register_match_call_1: @ 0x088BC8D0
	.byte	KEYSH, 0
	.byte	TEMPO, 48
	.byte	VOICE, 13
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 90
	.byte	PAN, 48
	.byte	W12
	.byte	N02, Fs5, v100
	.byte	W02
	.byte	Gn5
	.byte	W02
	.byte	Gs5
	.byte	W02
	.byte	N04, An5
	.byte	W06
	.byte	W02
	.byte	N01, Dn6
	.byte	W04
	.byte	N04, An5
	.byte	W04
	.byte	N02, Dn6
	.byte	W04
	.byte	En6
	.byte	W04
	.byte	N04, Fs6
	.byte	W04
	.byte	Fs6, v052
	.byte	W02
	.byte	W02
	.byte	Fs6, v016
	.byte	W22
	.byte	FINE

mus_register_match_call_2: @ 0x088BC901
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 45
	.byte	W12
	.byte	N02, An3, v100
	.byte	W02
	.byte	Fs3
	.byte	W02
	.byte	En3
	.byte	W02
	.byte	Dn3
	.byte	W06
	.byte	W02
	.byte	N01, An2
	.byte	W04
	.byte	N02, Fs2
	.byte	W04
	.byte	Dn2
	.byte	W02
	.byte	MOD, 8
	.byte	W02
	.byte	N02
	.byte	W04
	.byte	Dn2, v096
	.byte	W04
	.byte	Dn2, v032
	.byte	W02
	.byte	W24
	.byte	MOD, 1
	.byte	FINE

mus_register_match_call_3: @ 0x088BC934
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 51
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 34
	.byte	MOD, 4
	.byte	PAN, 2
	.byte	W12
	.byte	N02, Cs4, v100
	.byte	W02
	.byte	Dn4
	.byte	W02
	.byte	Ds4
	.byte	W02
	.byte	N04, Gn4
	.byte	W06
	.byte	W02
	.byte	N01, An4
	.byte	W04
	.byte	N04, Fs4
	.byte	W04
	.byte	N02, Dn4
	.byte	W04
	.byte	Fs4
	.byte	W04
	.byte	N04, An4, v096
	.byte	W04
	.byte	An4, v052
	.byte	W02
	.byte	W02
	.byte	An4, v016
	.byte	W22
	.byte	FINE

mus_register_match_call_4: @ 0x088BC96B
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 34
	.byte	MOD, 2
	.byte	PAN, 127
	.byte	BEND, 64
	.byte	W12
	.byte	N02, Fs4, v100
	.byte	W02
	.byte	Gn4
	.byte	W02
	.byte	Gs4
	.byte	W02
	.byte	N04, An4
	.byte	W06
	.byte	W02
	.byte	N01, Dn5
	.byte	W04
	.byte	N04, An4
	.byte	W04
	.byte	N02, Dn5
	.byte	W04
	.byte	En5
	.byte	W04
	.byte	N04, Fs5
	.byte	W04
	.byte	Fs5, v052
	.byte	W02
	.byte	W02
	.byte	Fs5, v016
	.byte	W22
	.byte	FINE

mus_register_match_call_5: @ 0x088BC9A3
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 86
	.byte	W12
	.byte	W06
	.byte	N04, En3, v100
	.byte	W06
	.byte	W02
	.byte	N02, Dn3
	.byte	W04
	.byte	N04, Bn4, v048
	.byte	W04
	.byte	Gs2, v060
	.byte	W04
	.byte	Gs2, v040
	.byte	W04
	.byte	Fs2, v068
	.byte	W04
	.byte	N02, Fs2, v044
	.byte	W02
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl mus_register_match_call
mus_register_match_call: @ 0x088BC9C8
	.byte 0x05, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_register_match_call  @ tone
	.4byte mus_register_match_call_1, mus_register_match_call_2, mus_register_match_call_3, mus_register_match_call_4, mus_register_match_call_5  @ parts
