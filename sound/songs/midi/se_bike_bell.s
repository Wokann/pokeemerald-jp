.include "sound/MPlayDef.s"

	.section .rodata

se_bike_bell_1: @ 0x08868578
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 0
	.byte	VOL, 90
	.byte	N96, Cn3, v127
	.byte	W96
	.byte	FINE

	.align 2, 0
	.globl se_bike_bell
se_bike_bell: @ 0x08868588
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_bike_bell_1  @ parts
