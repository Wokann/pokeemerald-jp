.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_new_game_instruct_1: @ 0x088FDC90
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 0
	.byte	VOL, 85
	.byte	N03, En1, v048
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
mus_rg_new_game_instruct_1_B1:
	.byte	N06, En1, v120
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	En1, v084
	.byte	W06
	.byte	En1, v120
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	En1, v048
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	PEND
mus_rg_new_game_instruct_1_000:
	.byte	N06, En1, v120
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	En1, v084
	.byte	W06
	.byte	En1, v120
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	En1, v048
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_new_game_instruct_1_B1
	.byte	PATT
	.4byte	mus_rg_new_game_instruct_1_000
	.byte	GOTO
	.4byte	mus_rg_new_game_instruct_1_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_new_game_instruct
mus_rg_new_game_instruct: @ 0x088FDCF8
	.byte 0x01, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_new_game  @ tone
	.4byte mus_rg_new_game_instruct_1  @ parts
