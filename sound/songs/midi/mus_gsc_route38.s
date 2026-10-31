.include "sound/MPlayDef.s"

	.section .rodata

mus_gsc_route38_1: @ 0x08870744
	.byte	KEYSH, 0
	.byte	TEMPO, 65
	.byte	VOICE, 56
	.byte	VOL, 80
	.byte	W96
	.byte	W96
mus_gsc_route38_1_B1:
	.byte	W12
	.byte	VOICE, 48
	.byte	N11, Fs2, v080
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	N44, Ds3
	.byte	W48
	.byte	W12
	.byte	N23, En3
	.byte	W24
	.byte	Ds3
	.byte	W24
	.byte	Cs3
	.byte	W24
	.byte	N11, Bn2
	.byte	W12
	.byte	N17, Ds3
	.byte	W18
	.byte	N05, Bn2
	.byte	W06
	.byte	N44, Fs2
	.byte	W48
	.byte	Bn2
	.byte	W24
	.byte	W24
	.byte	Bn3
	.byte	W72
	.byte	W12
	.byte	N11, Fs2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	N44, Ds3
	.byte	W48
	.byte	W12
	.byte	N23, An2
	.byte	W24
	.byte	Cs3
	.byte	W24
	.byte	En3
	.byte	W24
	.byte	N11, An3
	.byte	W12
	.byte	N17, Fs3
	.byte	W18
	.byte	N05, An3
	.byte	W06
	.byte	N32, Bn3
	.byte	W36
	.byte	N11, Bn2
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	N23, An3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	N11, En3
	.byte	W12
	.byte	N23, Ds3
	.byte	W24
	.byte	VOICE, 56
	.byte	N05, An2, v104
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Cs3
	.byte	W24
	.byte	N05, An2
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Cs3
	.byte	W24
mus_gsc_route38_1_000:
	.byte	N05, Bn2, v104
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Fs3
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_gsc_route38_1_000
	.byte	N05, An2, v104
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, En3
	.byte	W24
	.byte	N05, An2
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Gs3
	.byte	W24
	.byte	N05, Bn2
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Ds4
	.byte	W24
	.byte	N05, Bn2
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Fn3
	.byte	W24
mus_gsc_route38_1_001:
	.byte	N05, Bn2, v104
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W36
	.byte	PEND
	.byte	PATT
	.4byte	mus_gsc_route38_1_001
	.byte	GOTO
	.4byte	mus_gsc_route38_1_B1
	.byte	FINE

mus_gsc_route38_2: @ 0x0887086D
	.byte	KEYSH, 0
	.byte	VOICE, 56
	.byte	VOL, 80
	.byte	N05, Bn2, v112
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W36
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23, Fs3
	.byte	W24
mus_gsc_route38_2_B1:
	.byte	N44, Bn3, v112
	.byte	W60
	.byte	N11, Fs3
	.byte	W12
	.byte	N11
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	PEND
	.byte	N23, Cs4
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	En3
	.byte	W24
	.byte	N92, Fs3
	.byte	W96
	.byte	VOICE, 48
	.byte	N68, Ds3, v092
	.byte	W72
	.byte	VOICE, 56
	.byte	N23, Fs3, v112
	.byte	W24
	.byte	PATT
	.4byte	mus_gsc_route38_2_B1
	.byte	N23, Cs4, v112
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	En4
	.byte	W24
	.byte	TIE, Ds4
	.byte	W96
	.byte	W92
	.byte	W03
	.byte	EOT
	.byte	W01
	.byte	W24
	.byte	VOICE, 48
	.byte	N17, An3, v096
	.byte	W18
	.byte	N05, En4
	.byte	W06
	.byte	N23, An4
	.byte	W24
	.byte	Gs4
	.byte	W24
mus_gsc_route38_2_000:
	.byte	N32, Cs4, v096
	.byte	W36
	.byte	Ds4
	.byte	W36
	.byte	N23, En4
	.byte	W24
	.byte	PEND
	.byte	N17, Fs4
	.byte	W18
	.byte	N05, En4
	.byte	W06
	.byte	N68, Ds4
	.byte	W72
	.byte	N17, Bn3
	.byte	W18
	.byte	N05, Fs3
	.byte	W06
	.byte	N68, Ds4
	.byte	W72
	.byte	W24
	.byte	N17, An3
	.byte	W18
	.byte	N05, En4
	.byte	W06
	.byte	N23, An4
	.byte	W24
	.byte	Gs4
	.byte	W24
	.byte	PATT
	.4byte	mus_gsc_route38_2_000
	.byte	N17, Fs4, v096
	.byte	W18
	.byte	N05, Ds4
	.byte	W06
	.byte	N68, Bn4
	.byte	W72
	.byte	N17
	.byte	W18
	.byte	N05, Fs4
	.byte	W06
	.byte	N68, Ds5
	.byte	W72
	.byte	VOICE, 56
	.byte	N05, Fs3, v112
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W36
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N23
	.byte	W24
	.byte	GOTO
	.4byte	mus_gsc_route38_2_B1
	.byte	FINE

mus_gsc_route38_3: @ 0x08870954
	.byte	KEYSH, 0
	.byte	VOICE, 38
	.byte	VOL, 80
	.byte	N11, Fs1, v112
	.byte	W48
	.byte	N11
	.byte	W48
mus_gsc_route38_3_000:
	.byte	N11, Fs1, v112
	.byte	W48
	.byte	N11
	.byte	W48
	.byte	PEND
mus_gsc_route38_3_B1:
	.byte	N11, Fs1, v112
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	PEND
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	En1
	.byte	W12
	.byte	Ds1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Ds1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Ds1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	Ds1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	PATT
	.4byte	mus_gsc_route38_3_B1
	.byte	PATT
	.4byte	mus_gsc_route38_3_B1
	.byte	N11, An1, v112
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs1
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	PATT
	.4byte	mus_gsc_route38_3_B1
mus_gsc_route38_3_001:
	.byte	N11, Bn1, v112
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	PEND
mus_gsc_route38_3_002:
	.byte	N11, An1, v112
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	PEND
mus_gsc_route38_3_003:
	.byte	N11, An1, v112
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_gsc_route38_3_001
	.byte	N11, Bn1, v112
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	PATT
	.4byte	mus_gsc_route38_3_002
	.byte	PATT
	.4byte	mus_gsc_route38_3_003
	.byte	PATT
	.4byte	mus_gsc_route38_3_001
	.byte	PATT
	.4byte	mus_gsc_route38_3_B1
	.byte	PATT
	.4byte	mus_gsc_route38_3_000
	.byte	PATT
	.4byte	mus_gsc_route38_3_000
	.byte	GOTO
	.4byte	mus_gsc_route38_3_B1
	.byte	FINE

mus_gsc_route38_4: @ 0x08870A2F
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 80
	.byte	N05, En1, v072
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
mus_gsc_route38_4_000:
	.byte	N05, En1, v072
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	N02
	.byte	W03
	.byte	PEND
mus_gsc_route38_4_B1:
	.byte	N05, En1, v072
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W12
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	N05
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_000
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_000
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_B1
	.byte	PATT
	.4byte	mus_gsc_route38_4_000
	.byte	GOTO
	.4byte	mus_gsc_route38_4_B1
	.byte	FINE

	.align 2, 0
	.globl mus_gsc_route38
mus_gsc_route38: @ 0x08870AF0
	.byte 0x04, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_dummy  @ tone
	.4byte 0x08870744, 0x0887086D, 0x08870954, 0x08870A2F  @ parts
