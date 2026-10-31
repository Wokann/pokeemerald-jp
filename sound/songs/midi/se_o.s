.include "sound/MPlayDef.s"

	.section .rodata

se_o_1: @ 0x08868984
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 126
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
	.globl se_o
se_o: @ 0x08868998
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_o_1  @ parts
