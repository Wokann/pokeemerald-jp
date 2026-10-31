.include "sound/MPlayDef.s"

	.section .rodata

se_warp_in_1: @ 0x08868D1C
	.byte	KEYSH, 0
	.byte	TEMPO, 55
	.byte	VOICE, 90
	.byte	VOL, 90
	.byte	N06, En4, v127
	.byte	W03
	.byte	W03
	.byte	N03, En4, v016
	.byte	W03
	.byte	N06, En4, v112
	.byte	W03
	.byte	W03
	.byte	N03, En4, v016
	.byte	W03
	.byte	N06, En4, v088
	.byte	W03
	.byte	W03
	.byte	N03, En4, v016
	.byte	W03
	.byte	N06, En4, v064
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_warp_in
se_warp_in: @ 0x08868D48
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_warp_in_1  @ parts
