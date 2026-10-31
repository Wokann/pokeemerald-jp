.include "sound/MPlayDef.s"

	.section .rodata

se_ding_dong_1: @ 0x08869414
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 15
	.byte	BENDR, 2
	.byte	VOL, 90
	.byte	BEND, 65
	.byte	N24, Ds4, v092
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	BEND, 79
	.byte	N36, Bn3
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

se_ding_dong_2: @ 0x0886943D
	.byte	KEYSH, 0
	.byte	VOICE, 14
	.byte	VOL, 90
	.byte	BEND, 65
	.byte	N24, Ds4, v072
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	BEND, 79
	.byte	N36, Bn3
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_ding_dong
se_ding_dong: @ 0x08869464
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x08869414, 0x0886943D  @ parts
