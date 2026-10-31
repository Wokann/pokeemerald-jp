.include "sound/MPlayDef.s"

	.section .rodata

se_ball_trade_1: @ 0x0886911C
	.byte	KEYSH, 0
	.byte	VOICE, 13
	.byte	BENDR, 12
	.byte	VOL, 12
	.byte	BEND, 113
	.byte	N06, Gn4, v080
	.byte	W01
	.byte	VOL, 44
	.byte	BEND, 86
	.byte	W01
	.byte	VOL, 75
	.byte	BEND, 84
	.byte	W01
	.byte	VOL, 87
	.byte	BEND, 97
	.byte	W01
	.byte	VOL, 100
	.byte	BEND, 118
	.byte	W01
	.byte	127
	.byte	W01
	.byte	W03
	.byte	N03, Gn4, v040
	.byte	W03
	.byte	FINE

se_ball_trade_2: @ 0x08869146
	.byte	KEYSH, 0
	.byte	VOICE, 123
	.byte	VOL, 59
	.byte	N06, Gs4, v052
	.byte	W01
	.byte	VOL, 72
	.byte	W01
	.byte	90
	.byte	W01
	.byte	100
	.byte	W03
	.byte	W03
	.byte	N03, Gs4, v024
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_ball_trade
se_ball_trade: @ 0x08869160
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x0886911C, 0x08869146  @ parts
