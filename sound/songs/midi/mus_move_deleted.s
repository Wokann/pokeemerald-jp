.include "sound/MPlayDef.s"

	.section .rodata

mus_move_deleted_1: @ 0x0887D480
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	W12
	.byte	VOICE, 13
	.byte	VOL, 90
	.byte	N06, En3, v068
	.byte	W06
	.byte	Bn3
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	N12, Ds5, v088
	.byte	W09
	.byte	Cn5
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N06, En5
	.byte	W12
	.byte	N12
	.byte	W24
	.byte	W03
	.byte	W24
	.byte	FINE

mus_move_deleted_2: @ 0x0887D4A7
	.byte	KEYSH, 0
	.byte	W12
	.byte	VOICE, 13
	.byte	VOL, 90
	.byte	W03
	.byte	N06, Gs3, v068
	.byte	W06
	.byte	Cs4
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	Cs5
	.byte	W03
	.byte	W03
	.byte	N12, En5, v088
	.byte	W09
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N06, En5
	.byte	W12
	.byte	N12
	.byte	W24
	.byte	W24
	.byte	FINE

mus_move_deleted_3: @ 0x0887D4CD
	.byte	KEYSH, 0
	.byte	W12
	.byte	BEND, 65
	.byte	W24
	.byte	VOICE, 13
	.byte	VOL, 90
	.byte	PAN, 16
	.byte	W12
	.byte	N12, En5, v012
	.byte	W09
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N06, En5
	.byte	W12
	.byte	N12
	.byte	W15
	.byte	W24
	.byte	FINE

mus_move_deleted_4: @ 0x0887D4ED
	.byte	KEYSH, 0
	.byte	W12
	.byte	BEND, 62
	.byte	W24
	.byte	VOICE, 13
	.byte	VOL, 90
	.byte	PAN, 112
	.byte	W24
	.byte	N12, En5, v012
	.byte	W09
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N06, En5
	.byte	W12
	.byte	N12
	.byte	W03
	.byte	W24
	.byte	FINE

mus_move_deleted_5: @ 0x0887D50D
	.byte	KEYSH, 0
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	W12
	.byte	VOICE, 84
	.byte	VOL, 90
	.byte	W21
	.byte	N12, En2, v072
	.byte	W03
	.byte	W56
	.byte	W01
	.byte	En3
	.byte	W12
	.byte	En4
	.byte	W24
	.byte	W03
	.byte	W24
	.byte	FINE

mus_move_deleted_6: @ 0x0887D527
	.byte	KEYSH, 0
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	W12
	.byte	VOICE, 85
	.byte	VOL, 90
	.byte	BEND, 72
	.byte	W24
	.byte	N12, En2, v052
	.byte	W60
	.byte	En3
	.byte	W12
	.byte	En4
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl mus_move_deleted
mus_move_deleted: @ 0x0887D540
	.byte 0x06, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x0887D480, 0x0887D4A7, 0x0887D4CD, 0x0887D4ED, 0x0887D50D, 0x0887D527  @ parts
