.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_heal_1: @ 0x088DA5B4
	.byte	VOL, 90
	.byte	KEYSH, 0
	.byte	TEMPO, 73
	.byte	VOICE, 2
	.byte	N24, Bn4, v064
	.byte	W24
	.byte	N24
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	N48, En5
	.byte	W24
	.byte	W24
	.byte	FINE

mus_rg_heal_2: @ 0x088DA5CB
	.byte	VOL, 90
	.byte	KEYSH, 0
	.byte	VOICE, 3
	.byte	N12, En2, v092
	.byte	W24
	.byte	N12
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	N36, En2
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl mus_rg_heal
mus_rg_heal: @ 0x088DA5E0
	.byte 0x02, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_heal  @ tone
	.4byte mus_rg_heal_1, mus_rg_heal_2  @ parts
