.include "sound/MPlayDef.s"

	.section .rodata

se_applause_1: @ 0x08869DDC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 60
	.byte	BENDR, 12
	.byte	VOL, 25
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	TIE, Bn2, v127
	.byte	W01
	.byte	PAN, 66
	.byte	W01
	.byte	69
	.byte	W01
	.byte	VOL, 34
	.byte	W01
	.byte	PAN, 66
	.byte	W02
	.byte	64
	.byte	W01
	.byte	VOL, 46
	.byte	PAN, 62
	.byte	W01
	.byte	60
	.byte	W02
	.byte	VOL, 56
	.byte	PAN, 62
	.byte	W02
	.byte	64
	.byte	W01
	.byte	66
	.byte	W01
	.byte	69
	.byte	W01
	.byte	VOL, 70
	.byte	W01
	.byte	PAN, 66
	.byte	W02
	.byte	64
	.byte	W01
	.byte	VOL, 80
	.byte	PAN, 62
	.byte	W01
	.byte	60
	.byte	W02
	.byte	VOL, 88
	.byte	PAN, 62
	.byte	W02
	.byte	64
	.byte	W01
	.byte	66
	.byte	W01
	.byte	VOL, 96
	.byte	PAN, 69
	.byte	W02
	.byte	66
	.byte	W02
	.byte	VOL, 100
	.byte	PAN, 64
	.byte	W01
	.byte	62
	.byte	W01
	.byte	60
	.byte	W02
	.byte	62
	.byte	W02
se_applause_1_000:
	.byte	PAN, 64
	.byte	W01
	.byte	66
	.byte	W01
	.byte	69
	.byte	W02
	.byte	66
	.byte	W02
	.byte	64
	.byte	W01
	.byte	62
	.byte	W01
	.byte	60
	.byte	W02
	.byte	62
	.byte	W02
	.byte	PEND
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	PATT
	.4byte	se_applause_1_000
	.byte	VOL, 96
	.byte	PAN, 64
	.byte	W01
	.byte	66
	.byte	W01
	.byte	69
	.byte	W01
	.byte	VOL, 92
	.byte	W01
	.byte	PAN, 66
	.byte	W02
	.byte	64
	.byte	W01
	.byte	VOL, 84
	.byte	PAN, 62
	.byte	W01
	.byte	60
	.byte	W02
	.byte	VOL, 72
	.byte	PAN, 62
	.byte	W02
	.byte	64
	.byte	W01
	.byte	66
	.byte	W01
	.byte	VOL, 63
	.byte	PAN, 69
	.byte	W02
	.byte	VOL, 52
	.byte	PAN, 66
	.byte	W02
	.byte	64
	.byte	W01
	.byte	VOL, 37
	.byte	PAN, 62
	.byte	W01
	.byte	60
	.byte	W01
	.byte	VOL, 22
	.byte	W01
	.byte	12
	.byte	PAN, 62
	.byte	W02
	.byte	EOT, Bn2
	.byte	FINE

	.align 2, 0
	.globl se_applause
se_applause: @ 0x08869EE4
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_applause_1  @ parts
