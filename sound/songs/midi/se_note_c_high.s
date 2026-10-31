.include "sound/MPlayDef.s"

	.section .rodata

se_note_c_high_1: @ 0x08869338
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 48
	.byte	VOL, 110
	.byte	BEND, 57
	.byte	N12, Cn6, v112
	.byte	W06
	.byte	W06
	.byte	N06, Cn6, v040
	.byte	W06
	.byte	FINE

se_note_c_high_2: @ 0x0886934C
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 110
	.byte	BEND, 57
	.byte	N12, Gn6, v060
	.byte	W06
	.byte	W06
	.byte	N06, Gn6, v032
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_note_c_high
se_note_c_high: @ 0x08869360
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x08869338, 0x0886934C  @ parts
