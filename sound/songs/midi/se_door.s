.include "sound/MPlayDef.s"

	.section .rodata

se_door_1: @ 0x08868504
	.byte	KEYSH, 0
	.byte	TEMPO, 55
	.byte	VOICE, 127
	.byte	VOL, 80
	.byte	N03, Dn3, v127
	.byte	W06
	.byte	N12, Fs3
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl se_door
se_door: @ 0x08868514
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_door_1  @ parts
