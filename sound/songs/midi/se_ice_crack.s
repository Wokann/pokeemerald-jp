.include "sound/MPlayDef.s"

	.section .rodata

se_ice_crack_1: @ 0x08868C44
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 9
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	N01, Gn5, v088
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	Cn6, v072
	.byte	W03
	.byte	Cn6, v056
	.byte	W03
	.byte	FINE

se_ice_crack_2: @ 0x08868C5B
	.byte	KEYSH, 0
	.byte	VOICE, 122
	.byte	VOL, 100
	.byte	N01, Gn2, v112
	.byte	W02
	.byte	VOICE, 123
	.byte	W01
	.byte	N01, Gs4, v096
	.byte	W03
	.byte	Gs4, v112
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_ice_crack
se_ice_crack: @ 0x08868C70
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x08868C44, 0x08868C5B  @ parts
