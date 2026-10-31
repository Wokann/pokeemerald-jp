.include "sound/MPlayDef.s"

	.section .rodata

mus_heal_1: @ 0x08879EB8
	.byte	KEYSH, 0
	.byte	TEMPO, 66
	.byte	VOICE, 46
	.byte	VOL, 90
	.byte	PAN, 64
	.byte	N12, Bn4, v112
	.byte	W12
	.byte	N06, Bn4, v052
	.byte	W12
	.byte	N12, Bn4, v112
	.byte	W12
	.byte	N06, Bn4, v052
	.byte	W12
	.byte	N12, Bn4, v112
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	N06, En5, v052
	.byte	W12
	.byte	W24
	.byte	FINE

mus_heal_2: @ 0x08879EE0
	.byte	KEYSH, 0
	.byte	VOICE, 46
	.byte	VOL, 90
	.byte	PAN, 112
	.byte	N06, En4, v080
	.byte	W12
	.byte	En4, v020
	.byte	W12
	.byte	En4, v080
	.byte	W12
	.byte	En4, v020
	.byte	W12
	.byte	En4, v080
	.byte	W12
	.byte	En4, v020
	.byte	W12
	.byte	Bn4, v080
	.byte	W12
	.byte	Bn4, v020
	.byte	W12
	.byte	W24
	.byte	FINE

mus_heal_3: @ 0x08879F03
	.byte	KEYSH, 0
	.byte	VOICE, 46
	.byte	VOL, 90
	.byte	PAN, 17
	.byte	W12
	.byte	N06, Gs3, v080
	.byte	W12
	.byte	Gs3, v024
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	Gs3, v024
	.byte	W12
	.byte	Gs3, v080
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	En3, v024
	.byte	W12
	.byte	W24
	.byte	FINE

mus_heal_4: @ 0x08879F23
	.byte	VOL, 90
	.byte	KEYSH, 0
	.byte	VOICE, 100
	.byte	PAN, 64
	.byte	W12
	.byte	N03, En5, v080
	.byte	W06
	.byte	PAN, 16
	.byte	N03, En5, v024
	.byte	W06
	.byte	PAN, 64
	.byte	N03, En5, v080
	.byte	W06
	.byte	PAN, 112
	.byte	N03, En5, v024
	.byte	W06
	.byte	VOICE, 101
	.byte	PAN, 64
	.byte	N03, En4, v080
	.byte	W06
	.byte	PAN, 16
	.byte	N03, En4, v024
	.byte	W30
	.byte	VOICE, 100
	.byte	PAN, 64
	.byte	N03, En5, v080
	.byte	W06
	.byte	PAN, 112
	.byte	N03, En5, v024
	.byte	W18
	.byte	PAN, 64
	.byte	N03, En5, v072
	.byte	W06
	.byte	En5, v028
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl mus_heal
mus_heal: @ 0x08879F68
	.byte 0x04, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_fanfare  @ tone
	.4byte 0x08879EB8, 0x08879EE0, 0x08879F03, 0x08879F23  @ parts
