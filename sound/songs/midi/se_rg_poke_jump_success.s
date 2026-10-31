.include "sound/MPlayDef.s"

	.section .rodata

se_rg_poke_jump_success_1: @ 0x0886F8D8
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 46
	.byte	VOL, 110
	.byte	BENDR, 2
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	W01
	.byte	N02, Dn6, v112
	.byte	W02
	.byte	Cs6
	.byte	W03
	.byte	PAN, 72
	.byte	N02, An5
	.byte	W02
	.byte	Fs5
	.byte	W01
	.byte	W01
	.byte	Dn5
	.byte	W02
	.byte	PAN, 57
	.byte	W01
	.byte	N02, Dn5, v104
	.byte	W02
	.byte	Cs5, v100
	.byte	W03
	.byte	PAN, 64
	.byte	N02, An4, v096
	.byte	W02
	.byte	Fs4, v092
	.byte	W01
	.byte	W01
	.byte	Dn4, v088
	.byte	W02
	.byte	PAN, 79
	.byte	W01
	.byte	N02, Dn6
	.byte	W02
	.byte	Cs6, v084
	.byte	W03
	.byte	An5, v080
	.byte	W02
	.byte	Fs5, v076
	.byte	W01
	.byte	W01
	.byte	Dn5, v072
	.byte	W02
	.byte	PAN, 48
	.byte	W01
	.byte	N02, Dn6, v068
	.byte	W02
	.byte	Cs6, v064
	.byte	W03
	.byte	An5, v060
	.byte	W02
	.byte	Fs5, v056
	.byte	W01
	.byte	W01
	.byte	Dn5, v052
	.byte	W02
	.byte	W03
	.byte	FINE

se_rg_poke_jump_success_2: @ 0x0886F937
	.byte	KEYSH, 0
	.byte	VOICE, 53
	.byte	BENDR, 2
	.byte	VOL, 43
	.byte	BEND, 79
	.byte	N02, An6, v112
	.byte	W02
	.byte	Fs6
	.byte	W01
	.byte	W01
	.byte	Dn6
	.byte	W02
	.byte	W01
	.byte	Cs6
	.byte	W02
	.byte	An5
	.byte	W03
	.byte	N02
	.byte	W02
	.byte	Fs5, v104
	.byte	W01
	.byte	W01
	.byte	Dn5, v100
	.byte	W02
	.byte	W01
	.byte	Cs5, v096
	.byte	W02
	.byte	An4, v092
	.byte	W03
	.byte	An6, v088
	.byte	W02
	.byte	Fs6, v084
	.byte	W01
	.byte	W01
	.byte	Dn6, v080
	.byte	W02
	.byte	W01
	.byte	Cs6, v076
	.byte	W02
	.byte	An5, v072
	.byte	W03
	.byte	An6, v068
	.byte	W02
	.byte	Fs6, v064
	.byte	W01
	.byte	W01
	.byte	Dn6, v060
	.byte	W02
	.byte	W01
	.byte	Cs6, v056
	.byte	W02
	.byte	An5, v052
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_rg_poke_jump_success
se_rg_poke_jump_success: @ 0x0886F984
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886F8D8, 0x0886F937  @ parts
