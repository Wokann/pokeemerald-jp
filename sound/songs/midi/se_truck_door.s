.include "sound/MPlayDef.s"

	.section .rodata

se_truck_door_1: @ 0x08868F4C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 8
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, Cn2, v092
	.byte	W06
	.byte	N01, Cn3
	.byte	W02
	.byte	N02, Cn4
	.byte	W04
	.byte	FINE

se_truck_door_2: @ 0x08868F61
	.byte	VOL, 110
	.byte	KEYSH, 0
	.byte	VOICE, 4
	.byte	N03, Cn2, v032
	.byte	W05
	.byte	N01, Cn4
	.byte	W01
	.byte	W02
	.byte	N02
	.byte	W04
	.byte	FINE

	.align 2, 0
	.globl se_truck_door
se_truck_door: @ 0x08868F74
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x08868F4C, 0x08868F61  @ parts
