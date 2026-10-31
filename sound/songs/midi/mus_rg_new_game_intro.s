.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_new_game_intro_1: @ 0x088FDD04
	.byte	KEYSH, 0
mus_rg_new_game_intro_1_B1:
	.byte	TEMPO, 60
	.byte	VOICE, 56
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 87
	.byte	VOL, 67
	.byte	W96
	.byte	W96
	.byte	N06, Gn3, v120
	.byte	W96
	.byte	W72
	.byte	N24, Fs3
	.byte	W24
	.byte	N06, Gn3
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_new_game_intro_1_B1
	.byte	FINE

mus_rg_new_game_intro_2: @ 0x088FDD26
	.byte	KEYSH, 0
mus_rg_new_game_intro_2_B1:
	.byte	VOICE, 58
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 88
	.byte	PAN, 64
	.byte	N12, Gn1, v120
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W48
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N24, Fs1
	.byte	W24
mus_rg_new_game_intro_2_000:
	.byte	N12, Gn1, v120
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W48
	.byte	PEND
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_new_game_intro_2_000
	.byte	N06, Gn1, v120
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	GOTO
	.4byte	mus_rg_new_game_intro_2_B1
	.byte	FINE

mus_rg_new_game_intro_3: @ 0x088FDD7B
	.byte	KEYSH, 0
mus_rg_new_game_intro_3_B1:
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 48
	.byte	VOL, 70
	.byte	W96
	.byte	W96
	.byte	N06, Bn2, v120
	.byte	W96
	.byte	W72
	.byte	N24, As2
	.byte	W24
	.byte	N06, Bn2
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_new_game_intro_3_B1
	.byte	FINE

mus_rg_new_game_intro_4: @ 0x088FDD9B
	.byte	KEYSH, 0
mus_rg_new_game_intro_4_B1:
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 86
	.byte	PAN, 64
	.byte	N12, Gn2, v120
	.byte	W96
	.byte	W96
	.byte	N12
	.byte	W96
	.byte	W96
	.byte	N12
	.byte	W96
	.byte	W96
	.byte	GOTO
	.4byte	mus_rg_new_game_intro_4_B1
	.byte	FINE

mus_rg_new_game_intro_5: @ 0x088FDDB8
	.byte	KEYSH, 0
mus_rg_new_game_intro_5_B1:
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 50
	.byte	PAN, 64
	.byte	N12, Gn1, v120
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W48
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N24, Fs1
	.byte	W24
mus_rg_new_game_intro_5_000:
	.byte	N12, Gn1, v120
	.byte	W36
	.byte	N03
	.byte	W06
	.byte	N03
	.byte	W06
	.byte	N12
	.byte	W48
	.byte	PEND
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	PATT
	.4byte	mus_rg_new_game_intro_5_000
	.byte	N06, Gn1, v120
	.byte	W12
	.byte	N06
	.byte	W18
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N12
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	GOTO
	.4byte	mus_rg_new_game_intro_5_B1
	.byte	FINE

mus_rg_new_game_intro_6: @ 0x088FDE12
	.byte	KEYSH, 0
mus_rg_new_game_intro_6_B1:
	.byte	VOICE, 0
	.byte	VOL, 85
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
	.byte	N06, En1, v120
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N12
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
mus_rg_new_game_intro_6_000:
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
	.byte	N06, En1, v120
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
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
	.byte	PATT
	.4byte	mus_rg_new_game_intro_6_000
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
	.byte	GOTO
	.4byte	mus_rg_new_game_intro_6_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_new_game_intro
mus_rg_new_game_intro: @ 0x088FDEC8
	.byte 0x06, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_new_game  @ tone
	.4byte mus_rg_new_game_intro_1, mus_rg_new_game_intro_2, mus_rg_new_game_intro_3, mus_rg_new_game_intro_4, mus_rg_new_game_intro_5, mus_rg_new_game_intro_6  @ parts
