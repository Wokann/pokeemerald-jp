.include "sound/MPlayDef.s"

	.section .rodata

se_failure_1: @ 0x088689E4
	.byte	KEYSH, 0
	.byte	TEMPO, 120
	.byte	VOICE, 92
	.byte	BENDR, 12
	.byte	VOL, 120
	.byte	BEND, 64
	.byte	N03, Cn2, v127
	.byte	W03
	.byte	Cn2, v020
	.byte	W03
	.byte	N18, Cn2, v127
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	N09, Cn2, v020
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_failure
se_failure: @ 0x08868A08
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_failure_1  @ parts
