.include "sound/MPlayDef.s"

	.section .rodata

se_pc_off_1: @ 0x08868438
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 6
	.byte	VOL, 100
	.byte	BEND, 56
	.byte	N04, Cn3, v112
	.byte	W04
	.byte	Cn2
	.byte	W02
	.byte	W02
	.byte	Cn1
	.byte	W04
	.byte	Cn1, v024
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_pc_off
se_pc_off: @ 0x08868450
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_pc_off_1  @ parts
