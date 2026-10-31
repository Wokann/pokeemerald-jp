.include "sound/MPlayDef.s"

	.section .rodata

se_flee_1: @ 0x08868738
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 126
	.byte	VOL, 90
	.byte	N03, Fn4, v120
	.byte	W03
	.byte	Gs4, v112
	.byte	W03
	.byte	N02, Fs3
	.byte	W03
	.byte	N03, Gs4, v072
	.byte	W03
	.byte	N02, Fs3, v096
	.byte	W03
	.byte	N03, Gs4, v056
	.byte	W03
	.byte	N02, Fs3, v080
	.byte	W03
	.byte	N03, Gs4, v040
	.byte	W03
	.byte	N02, Fs3, v064
	.byte	W03
	.byte	N03, Gs4, v024
	.byte	W03
	.byte	N02, Fs3, v048
	.byte	W03
	.byte	N03, Gs4, v020
	.byte	W03
	.byte	Fs3, v028
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_flee
se_flee: @ 0x08868774
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_flee_1  @ parts
