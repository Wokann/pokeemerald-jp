.include "sound/MPlayDef.s"

	.section .rodata

se_rg_ball_click_1: @ 0x0886F5AC
	.byte	KEYSH, 0
	.byte	TEMPO, 155
	.byte	VOICE, 3
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	N02, Bn3, v120
	.byte	W03
	.byte	W03
	.byte	W02
	.byte	En4, v127
	.byte	W01
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

se_rg_ball_click_2: @ 0x0886F5C9
	.byte	KEYSH, 0
	.byte	VOICE, 126
	.byte	VOL, 100
	.byte	W03
	.byte	W01
	.byte	N01, Cn2, v120
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_rg_ball_click
se_rg_ball_click: @ 0x0886F5DC
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886F5AC, 0x0886F5C9  @ parts
