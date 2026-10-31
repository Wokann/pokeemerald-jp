.include "sound/MPlayDef.s"

	.section .rodata

se_thunderstorm_1: @ 0x08869610
	.byte	KEYSH, 0
	.byte	TEMPO, 110
	.byte	VOICE, 36
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 15
	.byte	BEND, 64
	.byte	N24, Gn3, v060
	.byte	W03
	.byte	VOL, 27
	.byte	W03
	.byte	39
	.byte	W03
	.byte	44
	.byte	W03
	.byte	52
	.byte	W03
	.byte	59
	.byte	W03
	.byte	68
	.byte	W03
	.byte	80
	.byte	W03
se_thunderstorm_1_B1:
	.byte	N60, Gn3, v060
	.byte	W24
	.byte	W24
	.byte	W12
	.byte	GOTO
	.4byte	se_thunderstorm_1_B1
	.byte	W12
	.byte	FINE

	.align 2, 0
	.globl se_thunderstorm
se_thunderstorm: @ 0x08869640
	.byte 0x01, 0x00, 0x02, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_thunderstorm_1  @ parts
