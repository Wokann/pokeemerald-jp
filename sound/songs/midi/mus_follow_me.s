.include "sound/MPlayDef.s"

	.section .rodata

mus_follow_me_1: @ 0x0889E4D0
	.byte	KEYSH, 0
	.byte	TEMPO, 64
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 35
	.byte	PAN, 64
	.byte	N04, Cn5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Cn5, v096
	.byte	W08
	.byte	Cn5, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cn5, v112
	.byte	W16
	.byte	Cn5, v084
	.byte	W08
	.byte	Cn5, v112
	.byte	W16
	.byte	Cn5, v060
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	Cn5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Cn5, v096
	.byte	W08
	.byte	Cn5, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cn5, v112
	.byte	W08
	.byte	Cn5, v060
	.byte	W08
	.byte	Cn5, v084
	.byte	W08
	.byte	Cn5, v112
	.byte	W16
	.byte	Cn5, v060
	.byte	W04
	.byte	N04
	.byte	W04
mus_follow_me_1_B1:
	.byte	N04, Cn5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Cn5, v096
	.byte	W08
	.byte	Cn5, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cn5, v112
	.byte	W16
	.byte	Cn5, v084
	.byte	W08
	.byte	Cn5, v112
	.byte	W16
	.byte	Cn5, v060
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_follow_me_1_B1
	.byte	PATT
	.4byte	mus_follow_me_1_B1
	.byte	PATT
	.4byte	mus_follow_me_1_B1
mus_follow_me_1_000:
	.byte	N04, Cn5, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Cn5, v096
	.byte	W04
	.byte	Cn5, v048
	.byte	W04
	.byte	Cn5, v060
	.byte	W04
	.byte	Cn5, v044
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Cn5, v040
	.byte	W04
	.byte	Cn5, v112
	.byte	W16
	.byte	Cn5, v084
	.byte	W08
	.byte	Cn5, v096
	.byte	W04
	.byte	Cn5, v048
	.byte	W04
	.byte	Cn5, v060
	.byte	W04
	.byte	Cn5, v044
	.byte	W04
	.byte	Cn5, v052
	.byte	W04
	.byte	Cn5, v040
	.byte	W04
	.byte	PEND
mus_follow_me_1_001:
	.byte	N04, Cn5, v112
	.byte	W12
	.byte	N04
	.byte	W12
	.byte	N04
	.byte	W04
	.byte	Cn5, v084
	.byte	W12
	.byte	Cn5, v112
	.byte	W08
	.byte	N04
	.byte	W24
	.byte	N04
	.byte	W04
	.byte	Cn5, v048
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_follow_me_1_B1
	.byte	PATT
	.4byte	mus_follow_me_1_B1
	.byte	PATT
	.4byte	mus_follow_me_1_B1
	.byte	PATT
	.4byte	mus_follow_me_1_B1
	.byte	PATT
	.4byte	mus_follow_me_1_000
	.byte	PATT
	.4byte	mus_follow_me_1_001
	.byte	GOTO
	.4byte	mus_follow_me_1_B1
	.byte	FINE

mus_follow_me_2: @ 0x0889E5B7
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 54
	.byte	N16, En5, v112
	.byte	W16
	.byte	N04, Dn5
	.byte	W08
	.byte	Cs5
	.byte	W16
	.byte	Dn5
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	Cn5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	En4
	.byte	W24
	.byte	N04
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	En5
	.byte	W48
mus_follow_me_2_B1:
	.byte	N04, An3, v112
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N16, En4
	.byte	W24
	.byte	N04, Dn4
	.byte	W16
	.byte	Fs4
	.byte	W08
	.byte	N16, An4
	.byte	W24
	.byte	N04, An3
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N16, En4
	.byte	W24
	.byte	N04, Dn4
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N16, Bn3
	.byte	W24
	.byte	N04, En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N12, En4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Dn4
	.byte	W16
	.byte	Fs4
	.byte	W08
	.byte	An4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Gs4
	.byte	W16
	.byte	En4
	.byte	W08
	.byte	N12, Fs4
	.byte	W16
	.byte	N04, Gs4
	.byte	W08
	.byte	An4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	N04, Cs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	N04, Fs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	N04, Cs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	N04, Bn4
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16, Gs4
	.byte	W24
	.byte	N04, Cs5
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	N04, En4
	.byte	W08
	.byte	Fs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	En5
	.byte	W08
	.byte	Dn5
	.byte	W16
	.byte	Bn4
	.byte	W08
	.byte	N12, An4
	.byte	W16
	.byte	N04, Gs4
	.byte	W08
	.byte	An4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_follow_me_2_B1
	.byte	FINE

mus_follow_me_3: @ 0x0889E674
	.byte	KEYSH, 0
	.byte	VOICE, 35
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 67
	.byte	VOL, 74
	.byte	N04, Gs1, v127
	.byte	W08
	.byte	Bn1
	.byte	W08
	.byte	Dn2
	.byte	W08
	.byte	En2
	.byte	W16
	.byte	Gs2
	.byte	W08
	.byte	Dn2
	.byte	W08
	.byte	En2
	.byte	W08
	.byte	Gs2
	.byte	W08
	.byte	Bn2
	.byte	W16
	.byte	Dn3
	.byte	W08
	.byte	BEND, 64
	.byte	N04, En2
	.byte	W24
	.byte	Bn1
	.byte	W24
	.byte	En2
	.byte	W24
	.byte	BEND, 64
	.byte	N24, Gs1
	.byte	W04
	.byte	BEND, 56
	.byte	W04
	.byte	41
	.byte	W04
	.byte	22
	.byte	W04
	.byte	12
	.byte	W04
	.byte	2
	.byte	W04
mus_follow_me_3_B1:
	.byte	BEND, 64
	.byte	N04, An1, v127
	.byte	W24
	.byte	N16, En1
	.byte	W16
	.byte	N04, An1
	.byte	W08
	.byte	Bn1
	.byte	W24
	.byte	N16, Dn2
	.byte	W16
	.byte	N04, Gs1
	.byte	W08
mus_follow_me_3_000:
	.byte	N04, An1, v127
	.byte	W24
	.byte	N16, En1
	.byte	W16
	.byte	N04, An1
	.byte	W08
	.byte	Bn1
	.byte	W24
	.byte	N16, Dn2
	.byte	W16
	.byte	N04, Gs1
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_follow_me_3_000
mus_follow_me_3_001:
	.byte	N04, Gs1, v127
	.byte	W24
	.byte	N16, En1
	.byte	W16
	.byte	N04, Gs1
	.byte	W08
	.byte	An1
	.byte	W16
	.byte	Cs2
	.byte	W08
	.byte	N16, An1
	.byte	W24
	.byte	PEND
	.byte	W96
	.byte	W96
	.byte	PATT
	.4byte	mus_follow_me_3_000
	.byte	PATT
	.4byte	mus_follow_me_3_000
	.byte	PATT
	.4byte	mus_follow_me_3_000
	.byte	PATT
	.4byte	mus_follow_me_3_001
	.byte	N04, En1, v127
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W24
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N24
	.byte	W24
	.byte	N04
	.byte	W12
	.byte	N04
	.byte	W12
	.byte	Gs1
	.byte	W04
	.byte	En1
	.byte	W12
	.byte	Gs1
	.byte	W08
	.byte	N16, Bn1
	.byte	W48
	.byte	GOTO
	.4byte	mus_follow_me_3_B1
	.byte	FINE

mus_follow_me_4: @ 0x0889E728
	.byte	KEYSH, 0
	.byte	VOICE, 45
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 46
	.byte	PAN, 47
	.byte	N16, Bn4, v112
	.byte	W16
	.byte	N04, An4
	.byte	W08
	.byte	Gs4
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Gn4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Dn4
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	Bn3
	.byte	W24
	.byte	Gs3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	En4
	.byte	W08
	.byte	Gs4
	.byte	W48
mus_follow_me_4_B1:
	.byte	N04, En3, v112
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	N16, Cs4
	.byte	W24
	.byte	N04, Bn3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	N16, Fs4
	.byte	W24
	.byte	PEND
mus_follow_me_4_000:
	.byte	N04, En3, v112
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	N16, Cs4
	.byte	W24
	.byte	N04, Bn3
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	N16, Gs3
	.byte	W24
	.byte	PEND
	.byte	N04, An2
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N12, Cs4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Bn3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	Fs4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Dn4
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	N12, Cs4
	.byte	W16
	.byte	N04, Dn4
	.byte	W08
	.byte	En4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	PATT
	.4byte	mus_follow_me_4_B1
	.byte	PATT
	.4byte	mus_follow_me_4_000
	.byte	N04, An2, v112
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	N12, Cs4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Bn3
	.byte	W16
	.byte	Dn4
	.byte	W08
	.byte	Fs4
	.byte	W16
	.byte	Bn4
	.byte	W08
	.byte	An4
	.byte	W16
	.byte	Fs4
	.byte	W08
	.byte	N12, En4
	.byte	W16
	.byte	N04, Dn4
	.byte	W08
	.byte	En4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_follow_me_4_B1
	.byte	FINE

mus_follow_me_5: @ 0x0889E7D6
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 37
	.byte	PAN, 2
	.byte	N16, En3, v112
	.byte	W16
	.byte	N04, Dn3
	.byte	W08
	.byte	Cs3
	.byte	W16
	.byte	Dn3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	Cn3
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	An2
	.byte	W08
	.byte	Gs2
	.byte	W08
	.byte	Fs2
	.byte	W08
	.byte	En2
	.byte	W24
	.byte	N04
	.byte	W08
	.byte	Gs2
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	En3
	.byte	W48
mus_follow_me_5_B1:
	.byte	W16
	.byte	N04, An2, v112
	.byte	W04
	.byte	Gs2
	.byte	W04
	.byte	N12, An2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Gs2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16, Fs2
	.byte	W16
	.byte	N04, Gs2
	.byte	W08
	.byte	PEND
mus_follow_me_5_000:
	.byte	W16
	.byte	N04, An2, v112
	.byte	W04
	.byte	Gs2
	.byte	W04
	.byte	N12, An2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Bn2
	.byte	W16
	.byte	An2
	.byte	W08
	.byte	N16, Gs2
	.byte	W16
	.byte	N04, Bn2
	.byte	W08
	.byte	PEND
mus_follow_me_5_001:
	.byte	W16
	.byte	N04, An2, v112
	.byte	W04
	.byte	Gs2
	.byte	W04
	.byte	N12, An2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Gs2
	.byte	W16
	.byte	Bn2
	.byte	W08
	.byte	N16, Dn3
	.byte	W16
	.byte	N04, Bn2
	.byte	W08
	.byte	PEND
mus_follow_me_5_002:
	.byte	W16
	.byte	N04, Bn2, v112
	.byte	W04
	.byte	Cs3
	.byte	W04
	.byte	N12, Dn3
	.byte	W16
	.byte	N04, Bn2
	.byte	W08
	.byte	Cs3
	.byte	W16
	.byte	Bn2
	.byte	W08
	.byte	N16, An2
	.byte	W16
	.byte	N04, En2
	.byte	W08
	.byte	PEND
	.byte	W96
	.byte	W96
	.byte	PATT
	.4byte	mus_follow_me_5_B1
	.byte	PATT
	.4byte	mus_follow_me_5_000
	.byte	PATT
	.4byte	mus_follow_me_5_001
	.byte	PATT
	.4byte	mus_follow_me_5_002
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_follow_me_5_B1
	.byte	FINE

mus_follow_me_6: @ 0x0889E883
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 37
	.byte	N16, Bn3, v112
	.byte	W16
	.byte	N04, An3
	.byte	W08
	.byte	Gs3
	.byte	W16
	.byte	An3
	.byte	W08
	.byte	Gs3
	.byte	W08
	.byte	Gn3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Dn3
	.byte	W08
	.byte	Cs3
	.byte	W08
	.byte	Bn2
	.byte	W24
	.byte	Gs2
	.byte	W08
	.byte	Bn2
	.byte	W08
	.byte	En3
	.byte	W08
	.byte	Gs3
	.byte	W48
mus_follow_me_6_B1:
	.byte	W16
	.byte	N04, Cs3, v112
	.byte	W04
	.byte	Cn3
	.byte	W04
	.byte	N12, Cs3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Bn2
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16, An2
	.byte	W16
	.byte	N04, Bn2
	.byte	W08
	.byte	PEND
mus_follow_me_6_000:
	.byte	W16
	.byte	N04, Cs3, v112
	.byte	W04
	.byte	Cn3
	.byte	W04
	.byte	N12, Cs3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Dn3
	.byte	W16
	.byte	Cs3
	.byte	W08
	.byte	N16, Bn2
	.byte	W16
	.byte	N04, En3
	.byte	W08
	.byte	PEND
mus_follow_me_6_001:
	.byte	W16
	.byte	N04, Cs3, v112
	.byte	W04
	.byte	Cn3
	.byte	W04
	.byte	N12, Cs3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Bn2
	.byte	W16
	.byte	Dn3
	.byte	W08
	.byte	N16, Fs3
	.byte	W16
	.byte	N04, Dn3
	.byte	W08
	.byte	PEND
mus_follow_me_6_002:
	.byte	W16
	.byte	N04, Dn3, v112
	.byte	W04
	.byte	En3
	.byte	W04
	.byte	N12, Fs3
	.byte	W16
	.byte	N04, Dn3
	.byte	W08
	.byte	En3
	.byte	W16
	.byte	Dn3
	.byte	W08
	.byte	N16, Cs3
	.byte	W16
	.byte	N04, An2
	.byte	W08
	.byte	PEND
	.byte	W96
	.byte	W96
	.byte	PATT
	.4byte	mus_follow_me_6_B1
	.byte	PATT
	.4byte	mus_follow_me_6_000
	.byte	PATT
	.4byte	mus_follow_me_6_001
	.byte	PATT
	.4byte	mus_follow_me_6_002
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_follow_me_6_B1
	.byte	FINE

mus_follow_me_7: @ 0x0889E930
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	VOL, 55
	.byte	N04, En1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v096
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v060
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	En1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v096
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W08
	.byte	En1, v060
	.byte	W08
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v060
	.byte	W04
	.byte	N04
	.byte	W04
mus_follow_me_7_B1:
	.byte	N04, En1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v096
	.byte	W08
	.byte	En1, v064
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v084
	.byte	W08
	.byte	En1, v112
	.byte	W16
	.byte	En1, v060
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_follow_me_7_B1
	.byte	PATT
	.4byte	mus_follow_me_7_B1
	.byte	PATT
	.4byte	mus_follow_me_7_B1
mus_follow_me_7_000:
	.byte	N04, En1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	En1, v096
	.byte	W04
	.byte	En1, v048
	.byte	W04
	.byte	En1, v060
	.byte	W04
	.byte	En1, v044
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	En1, v040
	.byte	W04
	.byte	En1, v112
	.byte	W16
	.byte	En1, v084
	.byte	W08
	.byte	En1, v096
	.byte	W04
	.byte	En1, v048
	.byte	W04
	.byte	En1, v060
	.byte	W04
	.byte	En1, v044
	.byte	W04
	.byte	En1, v052
	.byte	W04
	.byte	En1, v040
	.byte	W04
	.byte	PEND
mus_follow_me_7_001:
	.byte	N04, En1, v112
	.byte	W12
	.byte	N04
	.byte	W12
	.byte	N04
	.byte	W04
	.byte	En1, v084
	.byte	W12
	.byte	En1, v112
	.byte	W08
	.byte	N04
	.byte	W24
	.byte	N04
	.byte	W04
	.byte	En1, v048
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	N04
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	mus_follow_me_7_B1
	.byte	PATT
	.4byte	mus_follow_me_7_B1
	.byte	PATT
	.4byte	mus_follow_me_7_B1
	.byte	PATT
	.4byte	mus_follow_me_7_B1
	.byte	PATT
	.4byte	mus_follow_me_7_000
	.byte	PATT
	.4byte	mus_follow_me_7_001
	.byte	GOTO
	.4byte	mus_follow_me_7_B1
	.byte	FINE

mus_follow_me_8: @ 0x0889EA11
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 32
	.byte	N16, En5, v112
	.byte	W16
	.byte	N04, Dn5
	.byte	W08
	.byte	Cs5
	.byte	W16
	.byte	Dn5
	.byte	W08
	.byte	Cs5
	.byte	W08
	.byte	Cn5
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Fs4
	.byte	W08
	.byte	En4
	.byte	W24
	.byte	N04
	.byte	W08
	.byte	Gs4
	.byte	W08
	.byte	Bn4
	.byte	W08
	.byte	En5
	.byte	W48
mus_follow_me_8_B1:
	.byte	N04, An3, v112
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N16, En4
	.byte	W24
	.byte	N04, Dn4
	.byte	W16
	.byte	Fs4
	.byte	W08
	.byte	N16, An4
	.byte	W24
	.byte	N04, An3
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N16, En4
	.byte	W24
	.byte	N04, Dn4
	.byte	W16
	.byte	Cs4
	.byte	W08
	.byte	N16, Bn3
	.byte	W24
	.byte	N04, En3
	.byte	W08
	.byte	An3
	.byte	W08
	.byte	Cs4
	.byte	W08
	.byte	N12, En4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Dn4
	.byte	W16
	.byte	Fs4
	.byte	W08
	.byte	An4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Gs4
	.byte	W16
	.byte	En4
	.byte	W08
	.byte	N12, Fs4
	.byte	W16
	.byte	N04, Gs4
	.byte	W08
	.byte	An4
	.byte	W04
	.byte	VOL, 32
	.byte	PAN, 64
	.byte	W12
	.byte	N04
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	N04, Cs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	N04, Fs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	N04, Cs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	N04, Bn4
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N16, Gs4
	.byte	W24
	.byte	N04, Cs5
	.byte	W08
	.byte	An4
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	N12
	.byte	W16
	.byte	N04, En4
	.byte	W08
	.byte	Fs5
	.byte	W16
	.byte	An4
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	En5
	.byte	W08
	.byte	Dn5
	.byte	W16
	.byte	Bn4
	.byte	W08
	.byte	N12, An4
	.byte	W16
	.byte	N04, Gs4
	.byte	W08
	.byte	An4
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N16
	.byte	W24
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_follow_me_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_follow_me
mus_follow_me: @ 0x0889EAD8
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_follow_me  @ tone
	.4byte 0x0889E4D0, 0x0889E5B7, 0x0889E674, 0x0889E728, 0x0889E7D6, 0x0889E883, 0x0889E930, 0x0889EA11  @ parts
