.include "sound/MPlayDef.s"

	.section .rodata

se_pokenav_hang_up_1: @ 0x0886FA68
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 10
	.byte	VOL, 110
	.byte	BEND, 56
	.byte	W01
	.byte	N01, Ds3, v112
	.byte	W04
	.byte	Gs1
	.byte	W01
	.byte	Bn1, v056
	.byte	W04
	.byte	Bn1, v024
	.byte	W02
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	FINE

se_pokenav_hang_up_2: @ 0x0886FA83
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	VOL, 110
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BEND, 64
	.byte	N01, Cs3, v064
	.byte	W01
	.byte	Fs4, v032
	.byte	W01
	.byte	BEND, 64
	.byte	N01, Gs5, v028
	.byte	W01
	.byte	BEND, 127
	.byte	W01
	.byte	1
	.byte	N01, Cs3, v036
	.byte	W01
	.byte	BEND, 127
	.byte	W01
	.byte	1
	.byte	N01, Bn4, v052
	.byte	W02
	.byte	BEND, 64
	.byte	W02
	.byte	N01, Cs1
	.byte	W02
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_pokenav_hang_up
se_pokenav_hang_up: @ 0x0886FAB8
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886FA68, 0x0886FA83  @ parts
