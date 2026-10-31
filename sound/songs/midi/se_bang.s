.include "sound/MPlayDef.s"

	.section .rodata

se_bang_1: @ 0x088687F0
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 2
	.byte	BENDR, 12
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, En2, v127
	.byte	W03
	.byte	Dn2
	.byte	W03
	.byte	N06, Gn1
	.byte	W06
	.byte	N60, An2
	.byte	W12
	.byte	W24
	.byte	VOL, 94
	.byte	BEND, 59
	.byte	W03
	.byte	VOL, 81
	.byte	W03
	.byte	71
	.byte	BEND, 52
	.byte	W03
	.byte	VOL, 47
	.byte	W03
	.byte	32
	.byte	BEND, 45
	.byte	W03
	.byte	VOL, 20
	.byte	W03
	.byte	7
	.byte	BEND, 36
	.byte	W03
	.byte	VOL, 0
	.byte	BEND, 27
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_bang
se_bang: @ 0x0886882C
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_bang_1  @ parts
