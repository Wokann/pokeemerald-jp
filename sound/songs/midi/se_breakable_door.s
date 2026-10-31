.include "sound/MPlayDef.s"

	.section .rodata

se_breakable_door_1: @ 0x0886950C
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 41
	.byte	BENDR, 12
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, Fs4, v127
	.byte	W01
	.byte	BEND, 56
	.byte	W01
	.byte	41
	.byte	W01
	.byte	W01
	.byte	64
	.byte	N10, Cn4
	.byte	W02
	.byte	W03
	.byte	W01
	.byte	VOL, 96
	.byte	W02
	.byte	82
	.byte	W01
	.byte	45
	.byte	W01
	.byte	20
	.byte	W01
	.byte	W03
	.byte	W01
	.byte	110
	.byte	N10, Cn4, v040
	.byte	W02
	.byte	W03
	.byte	W01
	.byte	VOL, 96
	.byte	W01
	.byte	82
	.byte	W01
	.byte	45
	.byte	W01
	.byte	20
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_breakable_door
se_breakable_door: @ 0x08869544
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_breakable_door_1  @ parts
