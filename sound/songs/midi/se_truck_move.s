.include "sound/MPlayDef.s"

	.section .rodata

se_truck_move_1: @ 0x08868DFC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 10
	.byte	VOL, 18
	.byte	BEND, 64
	.byte	N96, Cs3, v127
	.byte	W08
	.byte	VOL, 31
	.byte	W08
	.byte	42
	.byte	W08
	.byte	59
	.byte	W08
	.byte	74
	.byte	W08
	.byte	88
	.byte	W08
	.byte	106
	.byte	W08
	.byte	118
	.byte	W08
	.byte	127
	.byte	W32
se_truck_move_1_B1:
	.byte	TIE, Cs3, v127
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	EOT
	.byte	GOTO
	.4byte	se_truck_move_1_B1
	.byte	FINE

se_truck_move_2: @ 0x08868E28
	.byte	KEYSH, 0
	.byte	VOICE, 11
	.byte	VOL, 18
	.byte	W08
	.byte	31
	.byte	W04
	.byte	N03, Fn2, v044
	.byte	W04
	.byte	VOL, 42
	.byte	W02
	.byte	N03, An2
	.byte	W06
	.byte	VOL, 59
	.byte	W06
	.byte	N03, Cs2, v052
	.byte	W02
	.byte	VOL, 74
	.byte	W08
	.byte	88
	.byte	W08
	.byte	106
	.byte	N03, Gn2, v044
	.byte	W08
	.byte	VOL, 118
	.byte	W08
	.byte	127
	.byte	W08
	.byte	N01, Bn2, v032
	.byte	W12
	.byte	N03, Fn2, v044
	.byte	W12
se_truck_move_2_B1:
	.byte	W12
	.byte	N03, Fn2, v044
	.byte	W06
	.byte	An2, v032
	.byte	W12
	.byte	Cs2, v052
	.byte	W12
	.byte	An2, v032
	.byte	W06
	.byte	Gn2, v044
	.byte	W24
	.byte	N03
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Gn2
	.byte	W18
	.byte	Cs2, v052
	.byte	W12
	.byte	N01, Bn2, v032
	.byte	W06
	.byte	N03, Fn2, v044
	.byte	W24
	.byte	N03
	.byte	W18
	.byte	Cs2, v052
	.byte	W18
	.byte	Gn2, v044
	.byte	W18
	.byte	An2
	.byte	W12
	.byte	Cs2, v052
	.byte	W18
	.byte	Gn2, v044
	.byte	W12
	.byte	Fn2
	.byte	W18
	.byte	N01, Bn2, v032
	.byte	W06
	.byte	N03, Fn2, v044
	.byte	W12
	.byte	GOTO
	.4byte	se_truck_move_2_B1
	.byte	FINE

	.align 2, 0
	.globl se_truck_move
se_truck_move: @ 0x08868E9C
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x08868DFC, 0x08868E28  @ parts
