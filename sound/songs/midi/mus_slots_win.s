.include "sound/MPlayDef.s"

	.section .rodata

mus_slots_win_1: @ 0x08881A64
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	W09
	.byte	VOICE, 56
	.byte	VOL, 90
	.byte	PAN, 70
	.byte	N03, Cs3, v084
	.byte	W03
	.byte	Fn3
	.byte	W03
	.byte	Fs3
	.byte	W03
	.byte	Gs3
	.byte	W03
	.byte	An3
	.byte	W03
	.byte	N06, As3, v112
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Fs3
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Cs4
	.byte	W03
	.byte	MOD, 6
	.byte	W09
	.byte	0
	.byte	N06, En4
	.byte	W06
	.byte	Fn4
	.byte	W06
	.byte	N12, Fs4
	.byte	W24
	.byte	W24
	.byte	FINE

mus_slots_win_2: @ 0x08881A9B
	.byte	KEYSH, 0
	.byte	W24
	.byte	VOICE, 60
	.byte	VOL, 90
	.byte	PAN, 48
	.byte	N24, Fs2, v080
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12, Fs3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	As3
	.byte	W24
	.byte	W24
	.byte	FINE

mus_slots_win_3: @ 0x08881AB7
	.byte	KEYSH, 0
	.byte	W24
	.byte	VOICE, 47
	.byte	VOL, 90
	.byte	PAN, 60
	.byte	W48
	.byte	N03, Ds2, v120
	.byte	W03
	.byte	Ds2, v092
	.byte	W03
	.byte	Ds2, v096
	.byte	W03
	.byte	Ds2, v100
	.byte	W03
	.byte	N06, Ds2, v108
	.byte	W06
	.byte	Ds2, v116
	.byte	W06
	.byte	N24, Fs2, v120
	.byte	W24
	.byte	W24
	.byte	FINE

mus_slots_win_4: @ 0x08881ADB
	.byte	KEYSH, 0
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	W24
	.byte	VOICE, 90
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	N03, Fs5, v040
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	Fs5
	.byte	W12
	.byte	Cs5
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W12
	.byte	En5
	.byte	W06
	.byte	Fn5
	.byte	W06
	.byte	Fs5
	.byte	W24
	.byte	W24
	.byte	FINE

mus_slots_win_5: @ 0x08881B01
	.byte	KEYSH, 0
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	BEND, 64
	.byte	W24
	.byte	VOICE, 83
	.byte	VOL, 90
	.byte	PAN, 112
	.byte	N06, Fs3, v052
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N06, Cs3
	.byte	W12
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12, Fs4
	.byte	W03
	.byte	MOD, 6
	.byte	W09
	.byte	0
	.byte	N06, Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	N12, As4
	.byte	W24
	.byte	W24
	.byte	FINE

mus_slots_win_6: @ 0x08881B31
	.byte	KEYSH, 0
	.byte	W24
	.byte	VOICE, 88
	.byte	VOL, 90
	.byte	N12, Fs1, v080
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	N06, En1
	.byte	W06
	.byte	Fn1
	.byte	W06
	.byte	N12, Fs1
	.byte	W24
	.byte	W24
	.byte	FINE

mus_slots_win_7: @ 0x08881B4A
	.byte	KEYSH, 0
	.byte	W24
	.byte	VOICE, 0
	.byte	VOL, 90
	.byte	N06, En1, v100
	.byte	N72, Bn2, v092
	.byte	W24
	.byte	N06, En1, v100
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N03, En1, v112
	.byte	W03
	.byte	En1, v080
	.byte	W03
	.byte	En1, v084
	.byte	W03
	.byte	En1, v092
	.byte	W03
	.byte	N06, En1, v096
	.byte	W06
	.byte	En1, v108
	.byte	W06
	.byte	N09, En1, v100
	.byte	N24, Bn2, v092
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl mus_slots_win
mus_slots_win: @ 0x08881B80
	.byte 0x07, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x08881A64, 0x08881A9B, 0x08881AB7, 0x08881ADB, 0x08881B01, 0x08881B31, 0x08881B4A  @ parts
