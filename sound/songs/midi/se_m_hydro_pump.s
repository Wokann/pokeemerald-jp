.include "sound/MPlayDef.s"

	.section .rodata

se_m_hydro_pump_1: @ 0x0886B99C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 36
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 115
	.byte	BEND, 64
	.byte	TIE, Gn2, v127
	.byte	W06
	.byte	PAN, 60
	.byte	W06
	.byte	54
	.byte	W06
	.byte	59
	.byte	W06
	.byte	64
	.byte	W06
	.byte	68
	.byte	W06
	.byte	75
	.byte	W06
	.byte	68
	.byte	W06
	.byte	64
	.byte	W06
	.byte	60
	.byte	W06
	.byte	54
	.byte	W06
	.byte	59
	.byte	W06
	.byte	64
	.byte	W06
	.byte	68
	.byte	W06
	.byte	75
	.byte	W02
	.byte	VOL, 103
	.byte	W04
	.byte	PAN, 68
	.byte	W01
	.byte	VOL, 85
	.byte	W05
	.byte	PAN, 64
	.byte	W01
	.byte	VOL, 71
	.byte	W05
	.byte	52
	.byte	PAN, 60
	.byte	W04
	.byte	VOL, 32
	.byte	W02
	.byte	PAN, 54
	.byte	W03
	.byte	VOL, 11
	.byte	W03
	.byte	PAN, 59
	.byte	W01
	.byte	VOL, 6
	.byte	W05
	.byte	EOT
	.byte	FINE

se_m_hydro_pump_2: @ 0x0886B9EF
	.byte	KEYSH, 0
	.byte	VOL, 58
	.byte	N14, Gn3, v080
	.byte	W01
	.byte	VOICE, 25
	.byte	VOL, 76
	.byte	W01
	.byte	89
	.byte	W01
	.byte	100
	.byte	W01
	.byte	115
	.byte	W06
	.byte	90
	.byte	W02
	.byte	76
	.byte	W01
	.byte	58
	.byte	W11
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_m_hydro_pump
se_m_hydro_pump: @ 0x0886BA10
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886B99C, 0x0886B9EF  @ parts
