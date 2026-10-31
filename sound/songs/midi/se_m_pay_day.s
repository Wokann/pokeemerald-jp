.include "sound/MPlayDef.s"

	.section .rodata

se_m_pay_day_1: @ 0x0886BFA0
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 39
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 95
	.byte	BEND, 64
	.byte	N01, An5, v100
	.byte	W01
	.byte	Fn5, v064
	.byte	W01
	.byte	N06, Gn5, v100
	.byte	W01
	.byte	VOL, 85
	.byte	PAN, 51
	.byte	W01
	.byte	VOL, 59
	.byte	PAN, 75
	.byte	W02
	.byte	VOL, 33
	.byte	PAN, 50
	.byte	W01
	.byte	VOL, 5
	.byte	PAN, 75
	.byte	W03
	.byte	VOL, 95
	.byte	PAN, 65
	.byte	N01, An5
	.byte	W02
	.byte	Fn5, v064
	.byte	W01
	.byte	N19, Gn5, v100
	.byte	W01
	.byte	PAN, 51
	.byte	W01
	.byte	75
	.byte	W01
	.byte	50
	.byte	W02
	.byte	75
	.byte	W01
	.byte	51
	.byte	W01
	.byte	75
	.byte	VOL, 85
	.byte	W01
	.byte	PAN, 50
	.byte	VOL, 77
	.byte	W01
	.byte	PAN, 75
	.byte	VOL, 69
	.byte	W02
	.byte	PAN, 51
	.byte	VOL, 59
	.byte	W01
	.byte	PAN, 75
	.byte	VOL, 52
	.byte	W01
	.byte	PAN, 50
	.byte	VOL, 41
	.byte	W01
	.byte	33
	.byte	PAN, 75
	.byte	W01
	.byte	VOL, 23
	.byte	PAN, 50
	.byte	W02
	.byte	VOL, 14
	.byte	PAN, 75
	.byte	W01
	.byte	VOL, 5
	.byte	PAN, 51
	.byte	W05
	.byte	FINE

	.align 2, 0
	.globl se_m_pay_day
se_m_pay_day: @ 0x0886C018
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_pay_day_1  @ parts
