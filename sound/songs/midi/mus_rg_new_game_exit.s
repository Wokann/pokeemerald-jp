.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_new_game_exit_1: @ 0x088FDEE8
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 56
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 92
	.byte	VOL, 67
	.byte	W24
	.byte	N06, Gn3, v120
	.byte	W24
	.byte	W48
	.byte	FINE

mus_rg_new_game_exit_2: @ 0x088FDEFD
	.byte	KEYSH, 0
	.byte	VOICE, 60
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 81
	.byte	W24
	.byte	N06, Bn3, v120
	.byte	W24
	.byte	W48
	.byte	FINE

mus_rg_new_game_exit_3: @ 0x088FDF10
	.byte	KEYSH, 0
	.byte	VOICE, 58
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	VOL, 88
	.byte	PAN, 64
	.byte	N24, Fs1, v120
	.byte	W48
	.byte	W48
	.byte	FINE

mus_rg_new_game_exit_4: @ 0x088FDF22
	.byte	KEYSH, 0
	.byte	VOICE, 48
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 40
	.byte	VOL, 67
	.byte	W24
	.byte	N06, Bn2, v120
	.byte	W24
	.byte	W48
	.byte	FINE

mus_rg_new_game_exit_5: @ 0x088FDF35
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 86
	.byte	PAN, 66
	.byte	W24
	.byte	N15, Gn2, v120
	.byte	W24
	.byte	W48
	.byte	FINE

mus_rg_new_game_exit_6: @ 0x088FDF48
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 50
	.byte	PAN, 64
	.byte	N24, Fs1, v120
	.byte	W24
	.byte	N06, Gn1
	.byte	W24
	.byte	W48
	.byte	FINE

mus_rg_new_game_exit_7: @ 0x088FDF62
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 86
	.byte	N03, En1, v120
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
	.byte	N48, An2, v096
	.byte	W24
	.byte	W48
	.byte	FINE

	.align 2, 0
	.globl mus_rg_new_game_exit
mus_rg_new_game_exit: @ 0x088FDF84
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_new_game  @ tone
	.4byte mus_rg_new_game_exit_1, mus_rg_new_game_exit_2, mus_rg_new_game_exit_3, mus_rg_new_game_exit_4, mus_rg_new_game_exit_5, mus_rg_new_game_exit_6, mus_rg_new_game_exit_7  @ parts
