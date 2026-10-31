.include "sound/MPlayDef.s"

	.section .rodata

se_note_c_1: @ 0x088691B0
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 48
	.byte	VOL, 110
	.byte	BEND, 57
	.byte	N12, Cn5, v112
	.byte	W06
	.byte	W06
	.byte	N06, Cn5, v040
	.byte	W06
	.byte	FINE

se_note_c_2: @ 0x088691C4
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 110
	.byte	BEND, 57
	.byte	N12, Gn5, v060
	.byte	W06
	.byte	W06
	.byte	N06, Gn5, v032
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_note_c
se_note_c: @ 0x088691D8
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x088691B0, 0x088691C4  @ parts
