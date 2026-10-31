.include "sound/MPlayDef.s"

	.section .rodata

se_low_health_1: @ 0x0886987C
	.byte	KEYSH, 0
se_low_health_1_B1:
	.byte	TEMPO, 75
	.byte	VOICE, 15
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 100
	.byte	BEND, 81
	.byte	N12, Dn4, v080
	.byte	W12
	.byte	BEND, 95
	.byte	N12, An3
	.byte	W12
	.byte	W12
	.byte	GOTO
	.4byte	se_low_health_1_B1
	.byte	FINE

	.align 2, 0
	.globl se_low_health
se_low_health: @ 0x0886989C
	.byte 0x01, 0x00, 0x03, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_low_health_1  @ parts
