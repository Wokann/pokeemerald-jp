.include "sound/MPlayDef.s"

	.section .rodata

se_m_brick_break_1: @ 0x0886CBA8
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 41
	.byte	VOL, 110
	.byte	PAN, 64
	.byte	N01, Cn4, v127
	.byte	W01
	.byte	N03, Cn5
	.byte	W01
	.byte	PAN, 69
	.byte	W01
	.byte	58
	.byte	W01
	.byte	VOICE, 3
	.byte	PAN, 64
	.byte	N01, Gs4, v112
	.byte	W02
	.byte	W03
	.byte	PAN, 71
	.byte	N01, Dn5, v096
	.byte	W03
	.byte	W02
	.byte	PAN, 64
	.byte	N01, Gs4, v084
	.byte	W04
	.byte	W01
	.byte	PAN, 56
	.byte	N01, Dn5, v068
	.byte	W05
	.byte	PAN, 71
	.byte	N01, Gs4, v052
	.byte	W04
	.byte	PAN, 56
	.byte	N01, Dn5, v032
	.byte	W02
	.byte	W06
	.byte	FINE

se_m_brick_break_2: @ 0x0886CBE9
	.byte	KEYSH, 0
	.byte	VOICE, 4
	.byte	VOL, 110
	.byte	PAN, 64
	.byte	N01, Cn3, v064
	.byte	W01
	.byte	N03, Gn3
	.byte	W05
	.byte	W01
	.byte	N02, En4, v040
	.byte	W05
	.byte	Gn3
	.byte	W04
	.byte	En4, v032
	.byte	W02
	.byte	W03
	.byte	Gn3
	.byte	W03
	.byte	W02
	.byte	En4, v020
	.byte	W04
	.byte	W01
	.byte	Gn3
	.byte	W05
	.byte	FINE

	.align 2, 0
	.globl se_m_brick_break
se_m_brick_break: @ 0x0886CC10
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886CBA8, 0x0886CBE9  @ parts
