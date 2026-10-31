.include "sound/MPlayDef.s"

	.section .rodata

se_rg_shop_1: @ 0x0886F5EC
	.byte	KEYSH, 0
	.byte	TEMPO, 62
	.byte	VOICE, 8
	.byte	VOL, 80
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N30, Cn3, v120
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_rg_shop
se_rg_shop: @ 0x0886F604
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte se_rg_shop_1  @ parts
