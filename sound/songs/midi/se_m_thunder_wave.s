.include "sound/MPlayDef.s"

	.section .rodata

se_m_thunder_wave_1: @ 0x0886AC78
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 18
	.byte	VOL, 110
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 96
	.byte	N06, Gn3, v127
	.byte	W02
	.byte	PAN, 56
	.byte	W01
	.byte	BEND, 64
	.byte	W03
	.byte	PAN, 64
	.byte	BEND, 96
	.byte	N04, Cn3
	.byte	W02
	.byte	PAN, 73
	.byte	W01
	.byte	BEND, 52
	.byte	W03
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N01, Gn3
	.byte	W02
	.byte	Bn2
	.byte	W02
	.byte	N13, Gn3
	.byte	W02
	.byte	VOL, 96
	.byte	W01
	.byte	85
	.byte	W01
	.byte	BEND, 41
	.byte	W01
	.byte	VOL, 66
	.byte	W01
	.byte	BEND, 24
	.byte	W01
	.byte	VOL, 36
	.byte	W01
	.byte	BEND, 10
	.byte	W02
	.byte	VOL, 12
	.byte	W01
	.byte	BEND, 0
	.byte	W21
	.byte	FINE

se_m_thunder_wave_2: @ 0x0886ACC4
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	VOL, 110
	.byte	PAN, 57
	.byte	N02, En3, v052
	.byte	W04
	.byte	PAN, 74
	.byte	N02, En3, v044
	.byte	W04
	.byte	PAN, 57
	.byte	N02, En3, v036
	.byte	W04
	.byte	PAN, 74
	.byte	N02, En3, v028
	.byte	W04
	.byte	PAN, 57
	.byte	N02, En3, v020
	.byte	W08
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_m_thunder_wave
se_m_thunder_wave: @ 0x0886ACEC
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886AC78, 0x0886ACC4  @ parts
