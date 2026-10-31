.include "sound/MPlayDef.s"

	.section .rodata

se_itemfinder_1: @ 0x088693C4
	.byte	KEYSH, 0
	.byte	TEMPO, 64
	.byte	VOICE, 89
	.byte	BENDR, 12
	.byte	VOL, 90
	.byte	BEND, 63
	.byte	N03, Fs2, v127
	.byte	W03
	.byte	N01, Ds3
	.byte	W03
	.byte	VOICE, 6
	.byte	N03, Gs3, v100
	.byte	W03
	.byte	W01
	.byte	N18, Fn5, v072
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

se_itemfinder_2: @ 0x088693E9
	.byte	KEYSH, 0
	.byte	VOICE, 14
	.byte	VOL, 90
	.byte	BEND, 56
	.byte	N03, Gs3, v100
	.byte	W03
	.byte	W03
	.byte	Gs3, v060
	.byte	W03
	.byte	W01
	.byte	N18, Fn5
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_itemfinder
se_itemfinder: @ 0x08869404
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x088693C4, 0x088693E9  @ parts
