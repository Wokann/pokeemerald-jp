.include "sound/MPlayDef.s"

	.section .rodata

se_u_1: @ 0x08868944
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 124
	.byte	BENDR, 12
	.byte	VOL, 127
	.byte	BEND, 64
	.byte	N72, Cn3, v127
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_u
se_u: @ 0x08868958
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_u_1  @ parts
