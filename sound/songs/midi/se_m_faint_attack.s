.include "sound/MPlayDef.s"

	.section .rodata

se_m_faint_attack_1: @ 0x0886C7CC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 45
	.byte	VOL, 100
	.byte	BENDR, 2
	.byte	PAN, 64
	.byte	BEND, 59
	.byte	N06, Cn3, v112
	.byte	W01
	.byte	BEND, 74
	.byte	W01
	.byte	101
	.byte	W01
	.byte	119
	.byte	W03
	.byte	PAN, 55
	.byte	BEND, 59
	.byte	N06, Cs3, v096
	.byte	W01
	.byte	BEND, 74
	.byte	W01
	.byte	101
	.byte	W01
	.byte	119
	.byte	W03
	.byte	PAN, 71
	.byte	BEND, 59
	.byte	N06, Dn3, v080
	.byte	W01
	.byte	BEND, 74
	.byte	W01
	.byte	101
	.byte	W01
	.byte	119
	.byte	W03
	.byte	PAN, 50
	.byte	BEND, 59
	.byte	N06, Ds3, v060
	.byte	W01
	.byte	BEND, 74
	.byte	W01
	.byte	101
	.byte	W01
	.byte	119
	.byte	W03
	.byte	PAN, 78
	.byte	BEND, 59
	.byte	N06, En3, v040
	.byte	W01
	.byte	BEND, 74
	.byte	W01
	.byte	101
	.byte	W01
	.byte	119
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_faint_attack
se_m_faint_attack: @ 0x0886C824
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_faint_attack_1  @ parts
