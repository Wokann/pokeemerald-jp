.include "sound/MPlayDef.s"

	.section .rodata

se_m_cosmic_power_1: @ 0x0886EEFC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 46
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 60
	.byte	N09, As5, v112
	.byte	W06
	.byte	W03
	.byte	PAN, 59
	.byte	N08, Cn5
	.byte	W03
	.byte	W06
	.byte	PAN, 55
	.byte	N10, Gn5
	.byte	W06
	.byte	W04
	.byte	PAN, 59
	.byte	N09, Fn6
	.byte	W02
	.byte	W06
	.byte	W02
	.byte	PAN, 64
	.byte	N09, An5
	.byte	W04
	.byte	W06
	.byte	PAN, 68
	.byte	N09, As5
	.byte	W06
	.byte	W03
	.byte	PAN, 73
	.byte	N08, Cn5, v108
	.byte	W03
	.byte	W06
	.byte	PAN, 68
	.byte	N10, Gn5, v104
	.byte	W06
	.byte	W04
	.byte	PAN, 64
	.byte	N09, Fn6, v096
	.byte	W02
	.byte	W06
	.byte	W02
	.byte	PAN, 59
	.byte	N09, An5, v092
	.byte	W04
	.byte	W04
	.byte	PAN, 55
	.byte	W02
	.byte	N09, As5, v084
	.byte	W06
	.byte	W03
	.byte	PAN, 59
	.byte	N08, Cn5, v080
	.byte	W03
	.byte	W06
	.byte	N10, Gn5, v072
	.byte	W01
	.byte	PAN, 64
	.byte	W05
	.byte	W04
	.byte	68
	.byte	N09, Fn6, v068
	.byte	W02
	.byte	W06
	.byte	W02
	.byte	PAN, 73
	.byte	N09, An5, v060
	.byte	W04
	.byte	W04
	.byte	PAN, 68
	.byte	W02
	.byte	N09, As5, v056
	.byte	W06
	.byte	W03
	.byte	PAN, 64
	.byte	N08, Cn5, v052
	.byte	W03
	.byte	W06
	.byte	N10, Gn5, v044
	.byte	W01
	.byte	PAN, 59
	.byte	W05
	.byte	W03
	.byte	55
	.byte	W01
	.byte	N09, Fn6, v040
	.byte	W02
	.byte	W06
	.byte	W02
	.byte	PAN, 59
	.byte	N09, An5, v032
	.byte	W04
	.byte	W06
	.byte	PAN, 64
	.byte	W06
	.byte	FINE

se_m_cosmic_power_2: @ 0x0886EF9A
	.byte	KEYSH, 0
	.byte	VOICE, 53
	.byte	XCMD, xIECV, 9
	.byte	xIECL, 8
	.byte	VOL, 43
	.byte	BEND, 62
	.byte	W04
	.byte	N08, Fn5, v112
	.byte	W02
	.byte	W06
	.byte	W01
	.byte	N10, Ds5
	.byte	W05
	.byte	W06
	.byte	N09, As6
	.byte	W06
	.byte	W03
	.byte	Cn6
	.byte	W03
	.byte	W06
	.byte	N10, Fn5
	.byte	W06
	.byte	W04
	.byte	N08
	.byte	W02
	.byte	W06
	.byte	W01
	.byte	N10, Ds5, v104
	.byte	W05
	.byte	W06
	.byte	N09, As6, v100
	.byte	W06
	.byte	W03
	.byte	Cn6, v092
	.byte	W03
	.byte	W06
	.byte	N10, Fn5, v088
	.byte	W06
	.byte	W04
	.byte	N08, Fn5, v080
	.byte	W02
	.byte	W06
	.byte	W01
	.byte	N10, Ds5, v076
	.byte	W05
	.byte	W06
	.byte	N09, As6, v072
	.byte	W06
	.byte	W03
	.byte	Cn6, v064
	.byte	W03
	.byte	W06
	.byte	N10, Fn5, v060
	.byte	W06
	.byte	W04
	.byte	N08, Fn5, v052
	.byte	W02
	.byte	W06
	.byte	W01
	.byte	N10, Ds5, v048
	.byte	W05
	.byte	W06
	.byte	N09, As6, v040
	.byte	W06
	.byte	W03
	.byte	Cn6, v036
	.byte	W03
	.byte	W06
	.byte	N12, Fn5, v032
	.byte	W06
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_m_cosmic_power
se_m_cosmic_power: @ 0x0886F008
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886EEFC, 0x0886EF9A  @ parts
