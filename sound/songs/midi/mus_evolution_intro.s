.include "sound/MPlayDef.s"

	.section .rodata

mus_evolution_intro_1: @ 0x0887CE9C
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	PAN, 56
	.byte	N24, Dn2, v127
	.byte	W48
	.byte	FINE

mus_evolution_intro_2: @ 0x0887CEAB
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	VOL, 80
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	PAN, 64
	.byte	N06, Gn4, v080
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Dn4
	.byte	W30
	.byte	FINE

mus_evolution_intro_3: @ 0x0887CEC3
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	XCMD, xIECV, 8
	.byte	xIECL, 8
	.byte	VOL, 80
	.byte	BEND, 66
	.byte	W06
	.byte	N06, Gn4, v032
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Dn4
	.byte	W24
	.byte	FINE

mus_evolution_intro_4: @ 0x0887CEDC
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 80
	.byte	PAN, 87
	.byte	N48, Bn2, v100
	.byte	W48
	.byte	FINE

	.align 2, 0
	.globl mus_evolution_intro
mus_evolution_intro: @ 0x0887CEEC
	.byte 0x04, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_evolution  @ tone
	.4byte 0x0887CE9C, 0x0887CEAB, 0x0887CEC3, 0x0887CEDC  @ parts
