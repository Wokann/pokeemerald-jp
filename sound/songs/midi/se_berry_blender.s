.include "sound/MPlayDef.s"

	.section .rodata

se_berry_blender_1: @ 0x08868F84
	.byte	KEYSH, 0
se_berry_blender_1_B1:
	.byte	TEMPO, 75
	.byte	VOICE, 15
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	TIE, Gn2, v100
	.byte	W96
	.byte	W96
	.byte	W48
	.byte	EOT
	.byte	GOTO
	.4byte	se_berry_blender_1_B1
	.byte	W48
	.byte	FINE

	.align 2, 0
	.globl se_berry_blender
se_berry_blender: @ 0x08868FA0
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_berry_blender_1  @ parts
