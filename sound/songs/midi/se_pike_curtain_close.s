.include "sound/MPlayDef.s"

	.section .rodata

se_pike_curtain_close_1: @ 0x0886FB40
	.byte	KEYSH, 0
	.byte	TEMPO, 49
	.byte	PAN, 64
	.byte	VOL, 127
	.byte	W19
	.byte	TEMPO, 56
	.byte	VOICE, 38
	.byte	MOD, 2
	.byte	N04, Gs1, v120
	.byte	W02
	.byte	MOD, 7
	.byte	W03
	.byte	1
	.byte	N04, Cn2
	.byte	W02
	.byte	MOD, 7
	.byte	W02
	.byte	1
	.byte	N04, En2
	.byte	W03
	.byte	MOD, 7
	.byte	W02
	.byte	1
	.byte	N04, Gs2
	.byte	W03
	.byte	MOD, 7
	.byte	W02
	.byte	1
	.byte	N04, Cn3
	.byte	W02
	.byte	MOD, 7
	.byte	W03
	.byte	1
	.byte	N04, Ds3
	.byte	W02
	.byte	MOD, 7
	.byte	W03
	.byte	1
	.byte	N04, En3, v096
	.byte	W02
	.byte	MOD, 7
	.byte	W02
	.byte	PAN, 2
	.byte	MOD, 1
	.byte	N04, En4, v032
	.byte	W03
	.byte	MOD, 7
	.byte	W02
	.byte	PAN, 127
	.byte	MOD, 1
	.byte	N04, En3, v048
	.byte	W03
	.byte	MOD, 7
	.byte	W02
	.byte	PAN, 2
	.byte	MOD, 1
	.byte	N04, En4, v012
	.byte	W02
	.byte	MOD, 7
	.byte	W03
	.byte	PAN, 127
	.byte	MOD, 1
	.byte	N04, En3, v032
	.byte	W02
	.byte	MOD, 7
	.byte	W03
	.byte	PAN, 2
	.byte	MOD, 1
	.byte	N04, En4, v008
	.byte	W02
	.byte	MOD, 7
	.byte	W02
	.byte	2
	.byte	W03
	.byte	FINE

se_pike_curtain_close_2: @ 0x0886FBBB
	.byte	KEYSH, 0
	.byte	PAN, 64
	.byte	VOL, 112
	.byte	W19
	.byte	VOICE, 100
	.byte	W12
	.byte	W07
	.byte	N04, Cn4, v112
	.byte	W05
	.byte	As4
	.byte	W07
	.byte	Gs5, v064
	.byte	W05
	.byte	Ds6, v048
	.byte	W07
	.byte	Gn6, v032
	.byte	W05
	.byte	W12
	.byte	FINE

se_pike_curtain_close_3: @ 0x0886FBD7
	.byte	KEYSH, 0
	.byte	VOICE, 125
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	MOD, 2
	.byte	VOL, 86
	.byte	BEND, 7
	.byte	N09, Cn5, v064
	.byte	W01
	.byte	BEND, 19
	.byte	W01
	.byte	34
	.byte	W01
	.byte	46
	.byte	W01
	.byte	53
	.byte	W02
	.byte	64
	.byte	W03
	.byte	N01, Gn5, v096
	.byte	W10
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_pike_curtain_close
se_pike_curtain_close: @ 0x0886FC04
	.byte 0x03, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886FB40, 0x0886FBBB, 0x0886FBD7  @ parts
