.include "sound/MPlayDef.s"

	.section .rodata

se_e_1: @ 0x08868964
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 125
	.byte	BENDR, 12
	.byte	VOL, 120
	.byte	BEND, 64
	.byte	N72, Cn3, v127
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_e
se_e: @ 0x08868978
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_e_1  @ parts
