.include "sound/MPlayDef.s"

	.section .rodata

se_downpour_1: @ 0x0886968C
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 36
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 18
	.byte	BEND, 64
	.byte	N24, Cn3, v060
	.byte	W03
	.byte	VOL, 33
	.byte	W03
	.byte	48
	.byte	W03
	.byte	55
	.byte	W03
	.byte	65
	.byte	W03
	.byte	74
	.byte	W03
	.byte	85
	.byte	W03
	.byte	100
	.byte	W03
se_downpour_1_B1:
	.byte	N36, Cn3, v060
	.byte	W24
	.byte	W12
	.byte	GOTO
	.4byte	se_downpour_1_B1
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_downpour
se_downpour: @ 0x088696BC
	.byte 0x01, 0x00, 0x02, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_downpour_1  @ parts
