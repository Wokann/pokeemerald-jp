.include "sound/MPlayDef.s"

	.section .rodata

se_switch_1: @ 0x08868ACC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 122
	.byte	VOL, 100
	.byte	N01, Ds3, v127
	.byte	W02
	.byte	VOICE, 126
	.byte	N01, Gs4
	.byte	W01
	.byte	W03
	.byte	W01
	.byte	Gs4, v088
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_switch
se_switch: @ 0x08868AE4
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_switch_1  @ parts
