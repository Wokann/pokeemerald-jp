.include "sound/MPlayDef.s"

	.section .rodata

se_super_effective_1: @ 0x08868610
	.byte	KEYSH, 0
	.byte	TEMPO, 45
	.byte	VOICE, 125
	.byte	VOL, 110
	.byte	N03, Cn3, v100
	.byte	W03
	.byte	An2
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	N06, Gn3, v072
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v052
	.byte	W03
	.byte	N06, Gn3, v048
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v028
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	N03, Cn3
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v012
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	FINE

se_super_effective_2: @ 0x08868646
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 110
	.byte	N03, Cn4, v127
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	Cn4
	.byte	W03
	.byte	N06, Gn3, v088
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v064
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v044
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v028
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	N03, Cn3, v012
	.byte	W03
	.byte	N06, Gn3
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_super_effective
se_super_effective: @ 0x0886867C
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x08868610, 0x08868646  @ parts
