.include "sound/MPlayDef.s"

	.section .rodata

se_m_petal_dance_1: @ 0x0886CEAC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 46
	.byte	VOL, 95
	.byte	BENDR, 2
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	W03
	.byte	N06, Dn6, v112
	.byte	W03
	.byte	W03
	.byte	An5, v104
	.byte	W03
	.byte	W03
	.byte	Dn6, v100
	.byte	W03
	.byte	W03
	.byte	An5
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, Dn6, v096
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v092
	.byte	W03
	.byte	W03
	.byte	PAN, 68
	.byte	N06, Dn6, v088
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v084
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, Dn6, v080
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v076
	.byte	W03
	.byte	W03
	.byte	PAN, 68
	.byte	N06, Dn6
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v072
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, Dn6, v068
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v064
	.byte	W03
	.byte	W03
	.byte	PAN, 68
	.byte	N06, Dn6, v060
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v056
	.byte	W03
	.byte	W03
	.byte	PAN, 56
	.byte	N06, Dn6, v052
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v048
	.byte	W03
	.byte	W03
	.byte	PAN, 72
	.byte	N06, Dn6, v044
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v040
	.byte	W03
	.byte	W03
	.byte	PAN, 56
	.byte	N06, Dn6, v036
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, An5, v032
	.byte	W03
	.byte	W03
	.byte	FINE

se_m_petal_dance_2: @ 0x0886CF49
	.byte	KEYSH, 0
	.byte	VOICE, 53
	.byte	BENDR, 2
	.byte	VOL, 43
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	N06, En6, v108
	.byte	W03
	.byte	W03
	.byte	Bn5, v104
	.byte	W03
	.byte	W03
	.byte	En6, v100
	.byte	W03
	.byte	W03
	.byte	Bn5, v096
	.byte	W03
	.byte	W03
	.byte	En6, v092
	.byte	W03
	.byte	W03
	.byte	Bn5, v088
	.byte	W03
	.byte	W03
	.byte	En6
	.byte	W03
	.byte	W03
	.byte	Bn5, v084
	.byte	W03
	.byte	W03
	.byte	En6, v080
	.byte	W03
	.byte	W03
	.byte	Bn5, v076
	.byte	W03
	.byte	W03
	.byte	En6, v072
	.byte	W03
	.byte	W03
	.byte	Bn5, v068
	.byte	W03
	.byte	W03
	.byte	En6, v064
	.byte	W03
	.byte	W03
	.byte	Bn5
	.byte	W03
	.byte	W03
	.byte	En6, v060
	.byte	W03
	.byte	W03
	.byte	Bn5, v056
	.byte	W03
	.byte	W03
	.byte	En6, v052
	.byte	W03
	.byte	W03
	.byte	Bn5, v048
	.byte	W03
	.byte	W03
	.byte	En6, v044
	.byte	W03
	.byte	W03
	.byte	Bn5, v040
	.byte	W03
	.byte	W03
	.byte	En6, v036
	.byte	W03
	.byte	W03
	.byte	Bn5, v032
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_petal_dance
se_m_petal_dance: @ 0x0886CFB0
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886CEAC, 0x0886CF49  @ parts
