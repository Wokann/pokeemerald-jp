.include "sound/MPlayDef.s"

	.section .rodata

se_contest_mons_turn_1: @ 0x08869B88
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 14
	.byte	VOL, 90
	.byte	BEND, 57
	.byte	N02, Cn5, v112
	.byte	W02
	.byte	Cn6
	.byte	W04
	.byte	W01
	.byte	Cn6, v060
	.byte	W05
	.byte	W02
	.byte	Cn5, v112
	.byte	W02
	.byte	Cn6
	.byte	W02
	.byte	W03
	.byte	Cn6, v060
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_contest_mons_turn
se_contest_mons_turn: @ 0x08869BA8
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_contest_mons_turn_1  @ parts
