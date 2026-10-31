.include "sound/MPlayDef.s"

	.section .rodata

se_shop_1: @ 0x08869A04
	.byte	KEYSH, 0
	.byte	TEMPO, 64
	.byte	VOICE, 6
	.byte	BENDR, 12
	.byte	VOL, 90
	.byte	BEND, 63
	.byte	N01, Ds3, v127
	.byte	W02
	.byte	N03, Gs3, v100
	.byte	W05
	.byte	N16, Fn5, v072
	.byte	W05
	.byte	W12
	.byte	FINE

se_shop_2: @ 0x08869A1E
	.byte	KEYSH, 0
	.byte	VOICE, 14
	.byte	VOL, 90
	.byte	BEND, 56
	.byte	W02
	.byte	N03, Gs3, v060
	.byte	W05
	.byte	N16, Fn5
	.byte	W05
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_shop
se_shop: @ 0x08869A30
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x08869A04, 0x08869A1E  @ parts
