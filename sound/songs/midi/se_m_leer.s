.include "sound/MPlayDef.s"

	.section .rodata

se_m_leer_1: @ 0x0886C958
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 18
	.byte	VOL, 110
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N02, En3, v124
	.byte	W02
	.byte	As3
	.byte	W04
	.byte	W01
	.byte	N03, En3, v092
	.byte	W05
	.byte	W04
	.byte	PAN, 58
	.byte	N02, En3, v076
	.byte	W02
	.byte	W01
	.byte	PAN, 70
	.byte	N02, As3
	.byte	W05
	.byte	PAN, 64
	.byte	N03, En3, v052
	.byte	W06
	.byte	W03
	.byte	PAN, 52
	.byte	N02, En3, v056
	.byte	W03
	.byte	PAN, 74
	.byte	N02, As3
	.byte	W04
	.byte	PAN, 64
	.byte	N03, En3, v032
	.byte	W02
	.byte	W06
	.byte	W01
	.byte	PAN, 48
	.byte	N02, En3, v044
	.byte	W02
	.byte	PAN, 80
	.byte	N02, As3
	.byte	W03
	.byte	W02
	.byte	PAN, 64
	.byte	N03, En3, v020
	.byte	W04
	.byte	FINE

se_m_leer_2: @ 0x0886C9AB
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	VOL, 110
	.byte	N01, Cn3, v040
	.byte	W03
	.byte	En3
	.byte	W03
	.byte	W01
	.byte	Gn3
	.byte	W05
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl se_m_leer
se_m_leer: @ 0x0886C9C4
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886C958, 0x0886C9AB  @ parts
