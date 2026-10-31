.include "sound/MPlayDef.s"

	.section .rodata

se_balloon_red_1: @ 0x08869474
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 2
	.byte	BENDR, 12
	.byte	VOL, 105
	.byte	BEND, 64
	.byte	N06, Cn4, v127
	.byte	W06
	.byte	VOICE, 23
	.byte	N02, Cn3, v112
	.byte	W07
	.byte	N01, Cn4
	.byte	W05
	.byte	Cn3, v100
	.byte	W02
	.byte	Gn3, v092
	.byte	W02
	.byte	Cn3, v072
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_balloon_red
se_balloon_red: @ 0x08869498
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_balloon_red_1  @ parts
