.include "sound/MPlayDef.s"

	.section .rodata

se_arena_timeup2_1: @ 0x0886FAFC
	.byte	KEYSH, 0
	.byte	TEMPO, 46
	.byte	VOICE, 116
	.byte	VOL, 127
	.byte	PAN, 2
	.byte	N04, Fn3, v127
	.byte	W04
	.byte	VOICE, 10
	.byte	N04, Cn3
	.byte	W05
	.byte	VOICE, 116
	.byte	N32, Fn3
	.byte	W03
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	FINE

se_arena_timeup2_2: @ 0x0886FB18
	.byte	KEYSH, 0
	.byte	VOICE, 117
	.byte	VOL, 127
	.byte	PAN, 127
	.byte	BEND, 65
	.byte	N04, Gn3, v100
	.byte	W04
	.byte	Dn3
	.byte	W05
	.byte	N32, Gn3
	.byte	W03
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_arena_timeup2
se_arena_timeup2: @ 0x0886FB30
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886FAFC, 0x0886FB18  @ parts
