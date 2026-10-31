.include "sound/MPlayDef.s"

	.section .rodata

se_pin_1: @ 0x08868838
	.byte	KEYSH, 0
	.byte	TEMPO, 50
	.byte	VOICE, 5
	.byte	BENDR, 12
	.byte	VOL, 60
	.byte	BEND, 64
	.byte	N03, Gn5, v127
	.byte	W03
	.byte	Gn6, v112
	.byte	W03
	.byte	Gn6, v024
	.byte	W03
	.byte	Gn6, v068
	.byte	W03
	.byte	Gn6, v024
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_pin
se_pin: @ 0x08868858
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_pin_1  @ parts
