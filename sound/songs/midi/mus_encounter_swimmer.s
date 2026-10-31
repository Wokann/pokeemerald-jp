.include "sound/MPlayDef.s"

	.section .rodata

mus_encounter_swimmer_1: @ 0x088805F8
	.byte	KEYSH, 0
	.byte	TEMPO, 71
	.byte	VOICE, 46
	.byte	VOL, 80
	.byte	PAN, 55
	.byte	W03
	.byte	N06, Dn5, v092
	.byte	W06
	.byte	N24, Ds5
	.byte	W24
	.byte	W03
	.byte	VOICE, 45
	.byte	N06, Fs3, v068
	.byte	W06
	.byte	An3, v076
	.byte	W06
	.byte	Bn3, v084
	.byte	W06
	.byte	Ds4, v092
	.byte	W06
	.byte	Fs4, v100
	.byte	W06
	.byte	An4, v108
	.byte	W06
	.byte	N12, Bn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cs5
	.byte	W12
mus_encounter_swimmer_1_B1:
	.byte	VOICE, 60
	.byte	VOL, 80
	.byte	PAN, 68
	.byte	N30, Ds4, v112
	.byte	W36
	.byte	N12, Cs4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Fs3
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	Cs4
	.byte	W24
mus_encounter_swimmer_1_000:
	.byte	N68, Bn3, v112
	.byte	W32
	.byte	W01
	.byte	VOL, 75
	.byte	W06
	.byte	70
	.byte	W06
	.byte	62
	.byte	W06
	.byte	53
	.byte	W06
	.byte	42
	.byte	W06
	.byte	27
	.byte	W03
	.byte	9
	.byte	W06
	.byte	PEND
	.byte	80
	.byte	N30, Ds4
	.byte	W36
	.byte	N12, En4
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cs4
	.byte	W24
	.byte	Ds4
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	PATT
	.4byte	mus_encounter_swimmer_1_000
	.byte	GOTO
	.4byte	mus_encounter_swimmer_1_B1
	.byte	FINE

mus_encounter_swimmer_2: @ 0x0888068D
	.byte	VOL, 80
	.byte	KEYSH, 0
	.byte	VOICE, 33
	.byte	N72, Bn0, v120
	.byte	W72
	.byte	VOL, 80
	.byte	N24, Fs1
	.byte	W24
	.byte	En1
	.byte	W24
	.byte	Ds1
	.byte	W24
mus_encounter_swimmer_2_B1:
	.byte	VOL, 80
	.byte	N48, En1, v120
	.byte	W48
	.byte	N12, Bn0
	.byte	W24
mus_encounter_swimmer_2_000:
	.byte	N48, En1, v120
	.byte	W48
	.byte	N12, Bn0
	.byte	W24
	.byte	PEND
mus_encounter_swimmer_2_001:
	.byte	N12, Fs1, v120
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N24, Cs1
	.byte	W24
	.byte	PEND
mus_encounter_swimmer_2_002:
	.byte	N12, Bn0, v120
	.byte	W24
	.byte	Ds1
	.byte	W24
	.byte	N24, Fs1
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_2_000
	.byte	PATT
	.4byte	mus_encounter_swimmer_2_000
	.byte	PATT
	.4byte	mus_encounter_swimmer_2_001
	.byte	PATT
	.4byte	mus_encounter_swimmer_2_002
	.byte	GOTO
	.4byte	mus_encounter_swimmer_2_B1
	.byte	FINE

mus_encounter_swimmer_3: @ 0x088806DF
	.byte	VOL, 80
	.byte	KEYSH, 0
	.byte	VOICE, 46
	.byte	PAN, 73
	.byte	N06, Cs5, v092
	.byte	W06
	.byte	N42, Bn4
	.byte	W18
	.byte	BEND, 64
	.byte	W48
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	PAN, 56
	.byte	N24, Fs2, v072
	.byte	W24
	.byte	Gs2
	.byte	W24
	.byte	An2
	.byte	W24
mus_encounter_swimmer_3_B1:
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	N30, Bn2, v072
	.byte	W36
	.byte	N12, Gs2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	Cs3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	An3
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gs3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Ds4
	.byte	W12
mus_encounter_swimmer_3_000:
	.byte	VOICE, 60
	.byte	N21, Bn2, v072
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W03
	.byte	29
	.byte	W03
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	N06, Bn2, v092
	.byte	W24
	.byte	Ds3
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_3_000
	.byte	VOICE, 60
	.byte	N21, An2, v072
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W03
	.byte	29
	.byte	W03
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	N06, An2, v092
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	VOICE, 48
	.byte	N12, Bn2, v072
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	GOTO
	.4byte	mus_encounter_swimmer_3_B1
	.byte	FINE

mus_encounter_swimmer_4: @ 0x0888077C
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	VOL, 80
	.byte	PAN, 112
	.byte	XCMD, xIECV, 13
	.byte	xIECL, 8
	.byte	N06, Bn2, v052
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	VOICE, 4
	.byte	VOL, 80
	.byte	N21, Ds3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, En3
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Fs3
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
mus_encounter_swimmer_4_B1:
	.byte	VOICE, 80
	.byte	VOL, 80
	.byte	N21, Gs3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Gs4, v052
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Gs3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Gs4, v052
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Gs3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N12, Cs4, v052
	.byte	W12
	.byte	Fs2, v060
	.byte	W12
	.byte	Fs4, v052
	.byte	W12
	.byte	Fs2, v060
	.byte	W12
	.byte	An4, v052
	.byte	W12
	.byte	Fs2, v060
	.byte	W12
	.byte	N24, An4, v052
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N12, Fs2, v060
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	Ds3
	.byte	W12
mus_encounter_swimmer_4_000:
	.byte	N21, En3, v060
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	N12, En3, v040
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	Ds5
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_4_000
	.byte	N21, Ds3, v060
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	N12, Ds3, v040
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N21, Fs4, v060
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	N21, Fs3
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	N21, Bn3
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	GOTO
	.4byte	mus_encounter_swimmer_4_B1
	.byte	FINE

mus_encounter_swimmer_5: @ 0x08880882
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	VOL, 80
	.byte	XCMD, xIECV, 13
	.byte	xIECL, 8
	.byte	PAN, 64
	.byte	N06, Fs2, v052
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	VOICE, 5
	.byte	VOL, 80
	.byte	N21, Fs3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Gs3
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, An3
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
mus_encounter_swimmer_5_B1:
	.byte	VOICE, 81
	.byte	VOL, 80
	.byte	N21, Bn3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Bn4, v052
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Bn3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Bn4, v052
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N21, Bn3, v060
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N12, Fs4, v052
	.byte	W12
	.byte	An2, v060
	.byte	W12
	.byte	An4, v052
	.byte	W12
	.byte	An2, v060
	.byte	W12
	.byte	Cs5, v052
	.byte	W12
	.byte	An2, v060
	.byte	W12
	.byte	N24, Bn4, v052
	.byte	W12
	.byte	VOL, 76
	.byte	W03
	.byte	65
	.byte	W03
	.byte	41
	.byte	W06
	.byte	80
	.byte	N12, An2, v060
	.byte	W12
	.byte	Ds3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fs3
	.byte	W12
mus_encounter_swimmer_5_000:
	.byte	N21, Gs3, v060
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	W06
	.byte	N12, Gs3, v040
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N06, Gs5
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_5_000
	.byte	N21, Fs3, v060
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	W06
	.byte	N12, Fs3, v040
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N06, Fs5
	.byte	W06
	.byte	N21, An4, v060
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	N21, An3
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	80
	.byte	N21, Ds4
	.byte	W12
	.byte	VOL, 75
	.byte	W03
	.byte	62
	.byte	W03
	.byte	47
	.byte	W06
	.byte	GOTO
	.4byte	mus_encounter_swimmer_5_B1
	.byte	FINE

mus_encounter_swimmer_6: @ 0x0888098C
	.byte	KEYSH, 0
	.byte	VOL, 80
	.byte	W72
	.byte	W72
mus_encounter_swimmer_6_B1:
	.byte	VOICE, 73
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	N12, Fs5, v048
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	Bn5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	W72
	.byte	W72
	.byte	An4
	.byte	W24
	.byte	Bn4
	.byte	W24
	.byte	An4
	.byte	W24
	.byte	Fs5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	An5
	.byte	W12
	.byte	Gs5
	.byte	W12
	.byte	Fs5
	.byte	W12
	.byte	GOTO
	.4byte	mus_encounter_swimmer_6_B1
	.byte	FINE

mus_encounter_swimmer_7: @ 0x088809BF
	.byte	KEYSH, 0
	.byte	W72
	.byte	VOICE, 126
	.byte	PAN, 16
	.byte	VOL, 75
	.byte	N12, Gs4, v040
	.byte	W24
	.byte	VOICE, 127
	.byte	N06, Gs4, v052
	.byte	W36
	.byte	VOICE, 126
	.byte	N12, Gs4, v040
	.byte	W12
mus_encounter_swimmer_7_B1:
	.byte	VOICE, 127
	.byte	N06, Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	PEND
mus_encounter_swimmer_7_000:
	.byte	N06, Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_7_000
mus_encounter_swimmer_7_001:
	.byte	N06, Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	Gs4, v040
	.byte	W12
	.byte	Gs4, v052
	.byte	W12
	.byte	VOICE, 126
	.byte	N06, Gs4, v040
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_7_B1
	.byte	PATT
	.4byte	mus_encounter_swimmer_7_000
	.byte	PATT
	.4byte	mus_encounter_swimmer_7_000
	.byte	PATT
	.4byte	mus_encounter_swimmer_7_001
	.byte	GOTO
	.4byte	mus_encounter_swimmer_7_B1
	.byte	FINE

mus_encounter_swimmer_8: @ 0x08880A38
	.byte	KEYSH, 0
	.byte	VOL, 80
	.byte	W72
	.byte	N06, Cn1, v112
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N03, En1, v052
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, En1, v088
	.byte	W12
mus_encounter_swimmer_8_B1:
	.byte	VOICE, 0
	.byte	N06, Cn1, v112
	.byte	W24
	.byte	En1, v088
	.byte	W24
	.byte	Cn1, v112
	.byte	W12
	.byte	En1, v088
	.byte	W12
mus_encounter_swimmer_8_000:
	.byte	N06, Cn1, v112
	.byte	W24
	.byte	En1, v088
	.byte	W24
	.byte	Cn1, v112
	.byte	W06
	.byte	N03, En1, v052
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N06, En1, v088
	.byte	W12
	.byte	PEND
mus_encounter_swimmer_8_001:
	.byte	N06, Cn1, v112
	.byte	W24
	.byte	En1, v088
	.byte	W12
	.byte	Cn1, v112
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	En1, v088
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_encounter_swimmer_8_000
	.byte	N06, Cn1, v112
	.byte	W24
	.byte	En1, v088
	.byte	W24
	.byte	Cn1, v112
	.byte	W12
	.byte	En1, v088
	.byte	W12
	.byte	PATT
	.4byte	mus_encounter_swimmer_8_000
	.byte	PATT
	.4byte	mus_encounter_swimmer_8_001
	.byte	PATT
	.4byte	mus_encounter_swimmer_8_000
	.byte	GOTO
	.4byte	mus_encounter_swimmer_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_encounter_swimmer
mus_encounter_swimmer: @ 0x08880AAC
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_encounter_swimmer  @ tone
	.4byte 0x088805F8, 0x0888068D, 0x088806DF, 0x0888077C, 0x08880882, 0x0888098C, 0x088809BF, 0x08880A38  @ parts
