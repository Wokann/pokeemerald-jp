.include "sound/MPlayDef.s"

	.section .rodata

se_m_bind_1: @ 0x0886BBF8
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 38
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 100
	.byte	BEND, 64
	.byte	N05, Fs2, v127
	.byte	W01
	.byte	PAN, 59
	.byte	BEND, 61
	.byte	W01
	.byte	PAN, 68
	.byte	BEND, 59
	.byte	W01
	.byte	PAN, 56
	.byte	BEND, 55
	.byte	W01
	.byte	PAN, 75
	.byte	BEND, 52
	.byte	W06
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N11
	.byte	W02
	.byte	BEND, 54
	.byte	W01
	.byte	58
	.byte	W01
	.byte	PAN, 59
	.byte	BEND, 60
	.byte	W01
	.byte	64
	.byte	W01
	.byte	PAN, 68
	.byte	BEND, 61
	.byte	W02
	.byte	67
	.byte	W01
	.byte	PAN, 56
	.byte	BEND, 55
	.byte	W01
	.byte	43
	.byte	W01
	.byte	PAN, 75
	.byte	BEND, 36
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_bind
se_m_bind: @ 0x0886BC44
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_bind_1  @ parts
