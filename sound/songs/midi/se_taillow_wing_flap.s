.include "sound/MPlayDef.s"

	.section .rodata

se_taillow_wing_flap_1: @ 0x0886996C
	.byte	KEYSH, 0
se_taillow_wing_flap_1_B1:
	.byte	TEMPO, 110
	.byte	VOICE, 2
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 40
	.byte	BEND, 32
	.byte	N07, An1, v127
	.byte	W01
	.byte	VOL, 52
	.byte	PAN, 74
	.byte	BEND, 48
	.byte	W01
	.byte	VOL, 68
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	W01
	.byte	VOL, 82
	.byte	PAN, 55
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 105
	.byte	PAN, 64
	.byte	BEND, 101
	.byte	W02
	.byte	PAN, 74
	.byte	BEND, 127
	.byte	W03
	.byte	PAN, 64
	.byte	W01
	.byte	VOL, 40
	.byte	PAN, 74
	.byte	BEND, 65
	.byte	N06
	.byte	W02
	.byte	VOL, 52
	.byte	PAN, 64
	.byte	BEND, 102
	.byte	W01
	.byte	VOL, 79
	.byte	PAN, 55
	.byte	BEND, 112
	.byte	W01
	.byte	VOL, 105
	.byte	PAN, 64
	.byte	BEND, 127
	.byte	W10
	.byte	W12
	.byte	W12
	.byte	GOTO
	.4byte	se_taillow_wing_flap_1_B1
	.byte	FINE

se_taillow_wing_flap_2: @ 0x088699C7
	.byte	KEYSH, 0
se_taillow_wing_flap_2_B1:
	.byte	VOICE, 27
	.byte	PAN, 64
	.byte	VOL, 52
	.byte	N07, Gn2, v040
	.byte	W01
	.byte	VOL, 69
	.byte	W01
	.byte	83
	.byte	W01
	.byte	105
	.byte	W01
	.byte	67
	.byte	W02
	.byte	23
	.byte	W04
	.byte	VOICE, 25
	.byte	VOL, 52
	.byte	N06, Gs4
	.byte	W02
	.byte	VOL, 81
	.byte	W01
	.byte	105
	.byte	W02
	.byte	52
	.byte	W09
	.byte	W12
	.byte	W12
	.byte	GOTO
	.4byte	se_taillow_wing_flap_2_B1
	.byte	FINE

	.align 2, 0
	.globl se_taillow_wing_flap
se_taillow_wing_flap: @ 0x088699F4
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886996C, 0x088699C7  @ parts
