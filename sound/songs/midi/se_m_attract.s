.include "sound/MPlayDef.s"

	.section .rodata

se_m_attract_1: @ 0x0886E208
	.byte	KEYSH, 0
	.byte	TEMPO, 105
	.byte	VOICE, 46
	.byte	VOL, 95
	.byte	BENDR, 2
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	W03
	.byte	N06, Cn6, v116
	.byte	W03
	.byte	W03
	.byte	En6, v108
	.byte	W03
	.byte	W03
	.byte	Cs5, v100
	.byte	W03
	.byte	W03
	.byte	Gs5, v088
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, Cs6, v080
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, Dn6, v072
	.byte	W03
	.byte	W03
	.byte	PAN, 68
	.byte	N06, Fs6, v060
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, Ds5, v052
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, As5, v040
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	W03
	.byte	W03
	.byte	68
	.byte	W03
	.byte	W03
	.byte	64
	.byte	FINE

se_m_attract_2: @ 0x0886E254
	.byte	KEYSH, 0
	.byte	VOICE, 53
	.byte	BENDR, 2
	.byte	VOL, 43
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	N06, Cn5, v120
	.byte	W03
	.byte	W03
	.byte	Gn5, v112
	.byte	W03
	.byte	W03
	.byte	Cn6, v104
	.byte	W03
	.byte	W03
	.byte	Cs6, v092
	.byte	W03
	.byte	W03
	.byte	Fn6, v084
	.byte	W03
	.byte	W03
	.byte	Dn5, v076
	.byte	W03
	.byte	W03
	.byte	An5, v064
	.byte	W03
	.byte	W03
	.byte	Dn6, v056
	.byte	W03
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	W03
	.byte	Gn6, v036
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_attract
se_m_attract: @ 0x0886E290
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886E208, 0x0886E254  @ parts
