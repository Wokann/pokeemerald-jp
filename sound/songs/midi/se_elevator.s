.include "sound/MPlayDef.s"

	.section .rodata

se_elevator_1: @ 0x0886983C
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 38
	.byte	BENDR, 2
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	TIE, Fs4, v080
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	EOT
	.byte	FINE

se_elevator_2: @ 0x08869856
	.byte	KEYSH, 0
	.byte	VOICE, 27
	.byte	VOL, 100
	.byte	TIE, Fn3, v032
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	W24
	.byte	EOT
	.byte	FINE

	.align 2, 0
	.globl se_elevator
se_elevator: @ 0x0886986C
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886983C, 0x08869856  @ parts
