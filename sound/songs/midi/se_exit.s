.include "sound/MPlayDef.s"

	.section .rodata

se_exit_1: @ 0x08868520
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 126
	.byte	VOL, 120
	.byte	N02, An2, v068
	.byte	W02
	.byte	Cn3, v127
	.byte	W01
	.byte	W01
	.byte	En4, v068
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	An2
	.byte	W02
	.byte	Cn3, v100
	.byte	W01
	.byte	W01
	.byte	En4, v068
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	An2, v032
	.byte	W02
	.byte	Cn3, v052
	.byte	W01
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_exit
se_exit: @ 0x08868548
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_exit_1  @ parts
