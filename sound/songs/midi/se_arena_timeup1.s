.include "sound/MPlayDef.s"

	.section .rodata

se_arena_timeup1_1: @ 0x0886FAC8
	.byte	KEYSH, 0
	.byte	TEMPO, 46
	.byte	VOICE, 116
	.byte	VOL, 127
	.byte	PAN, 2
	.byte	N32, Fn3, v127
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	FINE

se_arena_timeup1_2: @ 0x0886FAD9
	.byte	KEYSH, 0
	.byte	VOICE, 117
	.byte	VOL, 127
	.byte	PAN, 127
	.byte	BEND, 65
	.byte	N32, An3, v100
	.byte	W12
	.byte	W12
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_arena_timeup1
se_arena_timeup1: @ 0x0886FAEC
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886FAC8, 0x0886FAD9  @ parts
