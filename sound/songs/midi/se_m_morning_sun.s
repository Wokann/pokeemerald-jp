.include "sound/MPlayDef.s"

	.section .rodata

se_m_morning_sun_1: @ 0x0886E338
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 46
	.byte	VOL, 95
	.byte	BENDR, 2
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	W03
	.byte	N06, Ds6, v112
	.byte	W03
	.byte	W03
	.byte	En5, v104
	.byte	W03
	.byte	W03
	.byte	Ds6, v096
	.byte	W03
	.byte	W03
	.byte	En5, v088
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, Ds6, v080
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, En5, v072
	.byte	W03
	.byte	W03
	.byte	PAN, 68
	.byte	N06, Ds6, v064
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, En5, v056
	.byte	W03
	.byte	W03
	.byte	PAN, 60
	.byte	N06, Ds6, v044
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, En5, v036
	.byte	W03
	.byte	W03
	.byte	PAN, 68
	.byte	N06, Ds6, v028
	.byte	W03
	.byte	W03
	.byte	PAN, 64
	.byte	N06, En5, v020
	.byte	W03
	.byte	W03
	.byte	FINE

se_m_morning_sun_2: @ 0x0886E391
	.byte	KEYSH, 0
	.byte	VOICE, 53
	.byte	BENDR, 2
	.byte	VOL, 43
	.byte	PAN, 64
	.byte	BEND, 79
	.byte	N06, Gs6, v108
	.byte	W03
	.byte	W03
	.byte	Bn5
	.byte	W03
	.byte	W03
	.byte	Gs6, v100
	.byte	W03
	.byte	W03
	.byte	Bn5, v092
	.byte	W03
	.byte	W03
	.byte	Gs6, v084
	.byte	W03
	.byte	W03
	.byte	Bn5, v076
	.byte	W03
	.byte	W03
	.byte	Gs6, v068
	.byte	W03
	.byte	W03
	.byte	Bn5, v060
	.byte	W03
	.byte	W03
	.byte	Gs6, v052
	.byte	W03
	.byte	W03
	.byte	Bn5, v040
	.byte	W03
	.byte	W03
	.byte	Gs6, v032
	.byte	W03
	.byte	W03
	.byte	Bn5, v024
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_morning_sun
se_m_morning_sun: @ 0x0886E3D0
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886E338, 0x0886E391  @ parts
