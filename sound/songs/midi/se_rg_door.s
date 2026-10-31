.include "sound/MPlayDef.s"

	.section .rodata

se_rg_door_1: @ 0x0886F3E4
	.byte	KEYSH, 0
	.byte	TEMPO, 55
	.byte	VOICE, 127
	.byte	VOL, 100
	.byte	N03, Fn2, v100
	.byte	N03, As2, v127
	.byte	W06
	.byte	N08, Fs3, v096
	.byte	W06
	.byte	VOL, 88
	.byte	W03
	.byte	54
	.byte	W03
	.byte	68
	.byte	W06
	.byte	FINE

se_rg_door_2: @ 0x0886F3FF
	.byte	KEYSH, 0
	.byte	VOICE, 92
	.byte	BENDR, 12
	.byte	VOL, 43
	.byte	BEND, 64
	.byte	W04
	.byte	14
	.byte	N10, Bn5, v052
	.byte	W02
	.byte	BEND, 19
	.byte	W01
	.byte	41
	.byte	W01
	.byte	62
	.byte	W01
	.byte	86
	.byte	W01
	.byte	92
	.byte	W01
	.byte	105
	.byte	W01
	.byte	VOL, 29
	.byte	BEND, 117
	.byte	W01
	.byte	124
	.byte	W02
	.byte	VOL, 18
	.byte	BEND, 127
	.byte	W09
	.byte	FINE

	.align 2, 0
	.globl se_rg_door
se_rg_door: @ 0x0886F42C
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886F3E4, 0x0886F3FF  @ parts
