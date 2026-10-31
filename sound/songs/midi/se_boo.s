.include "sound/MPlayDef.s"

	.section .rodata

se_boo_1: @ 0x08868864
	.byte	KEYSH, 0
	.byte	TEMPO, 50
	.byte	VOICE, 5
	.byte	BENDR, 12
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, Cn3, v127
	.byte	W03
	.byte	Cn2, v112
	.byte	W03
	.byte	W03
	.byte	Cn2, v024
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_boo
se_boo: @ 0x0886887C
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_boo_1  @ parts
