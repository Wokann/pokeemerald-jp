.include "sound/MPlayDef.s"

	.section .rodata

se_bike_hop_1: @ 0x08868AA8
	.byte	KEYSH, 0
	.byte	TEMPO, 90
	.byte	VOICE, 85
	.byte	VOL, 90
	.byte	BEND, 58
	.byte	N02, Cn3, v080
	.byte	W02
	.byte	VOICE, 86
	.byte	N03, Cn4, v127
	.byte	W01
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_bike_hop
se_bike_hop: @ 0x08868AC0
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_bike_hop_1  @ parts
