.include "sound/MPlayDef.s"

	.section .rodata

se_effective_1: @ 0x088685C4
	.byte	KEYSH, 0
	.byte	TEMPO, 45
	.byte	VOICE, 125
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, As2, v100
	.byte	W03
	.byte	BEND, 31
	.byte	N36, Ds3
	.byte	W03
	.byte	BEND, 64
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

se_effective_2: @ 0x088685E6
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 110
	.byte	N03, Cn3, v127
	.byte	W03
	.byte	N18
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_effective
se_effective: @ 0x08868600
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x088685C4, 0x088685E6  @ parts
