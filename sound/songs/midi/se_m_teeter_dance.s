.include "sound/MPlayDef.s"

	.section .rodata

se_m_teeter_dance_1: @ 0x0886F018
	.byte	KEYSH, 0
	.byte	TEMPO, 85
	.byte	VOICE, 37
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 60
	.byte	N03, Gn4, v100
	.byte	W06
	.byte	PAN, 80
	.byte	N03, Gn4, v056
	.byte	W03
	.byte	PAN, 64
	.byte	N03, An5, v100
	.byte	W03
	.byte	W03
	.byte	PAN, 49
	.byte	N03, An5, v056
	.byte	W03
	.byte	PAN, 64
	.byte	N03, Cn6, v100
	.byte	W06
	.byte	PAN, 80
	.byte	N03, Cn6, v056
	.byte	W03
	.byte	PAN, 64
	.byte	N03, Gn4, v072
	.byte	W03
	.byte	W03
	.byte	PAN, 48
	.byte	N03, Gn4, v028
	.byte	W03
	.byte	PAN, 64
	.byte	N03, An5, v072
	.byte	W06
	.byte	PAN, 80
	.byte	N03, An5, v028
	.byte	W03
	.byte	PAN, 64
	.byte	N03, Cn6, v072
	.byte	W03
	.byte	W03
	.byte	PAN, 48
	.byte	N03, Cn6, v028
	.byte	W03
	.byte	W06
	.byte	FINE

se_m_teeter_dance_2: @ 0x0886F071
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	MOD, 20
	.byte	VOL, 44
	.byte	BEND, 62
	.byte	W03
	.byte	N03, Gn3, v112
	.byte	W03
	.byte	W03
	.byte	Gn3, v068
	.byte	W03
	.byte	An4, v112
	.byte	W06
	.byte	An4, v068
	.byte	W03
	.byte	Cn5, v112
	.byte	W03
	.byte	W03
	.byte	Cn5, v068
	.byte	W03
	.byte	Gn3, v080
	.byte	W06
	.byte	Gn3, v036
	.byte	W03
	.byte	An4, v080
	.byte	W03
	.byte	W03
	.byte	An4, v036
	.byte	W03
	.byte	Cn5, v080
	.byte	W06
	.byte	Cn5, v036
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_m_teeter_dance
se_m_teeter_dance: @ 0x0886F0AC
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886F018, 0x0886F071  @ parts
