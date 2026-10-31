.include "sound/MPlayDef.s"

	.section .rodata

se_note_e_1: @ 0x08869220
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 48
	.byte	VOL, 110
	.byte	BEND, 57
	.byte	N12, En5, v112
	.byte	W06
	.byte	W06
	.byte	N06, En5, v040
	.byte	W06
	.byte	FINE

se_note_e_2: @ 0x08869234
	.byte	KEYSH, 0
	.byte	VOICE, 17
	.byte	VOL, 110
	.byte	BEND, 57
	.byte	N12, Bn5, v060
	.byte	W06
	.byte	W06
	.byte	N06, Bn5, v032
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_note_e
se_note_e: @ 0x08869248
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x08869220, 0x08869234  @ parts
