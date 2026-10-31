.include "sound/MPlayDef.s"

	.section .rodata

se_rg_help_error_1: @ 0x0886F7A8
	.byte	KEYSH, 0
	.byte	TEMPO, 210
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 96
	.byte	N04, Dn4, v120
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn4, v032
	.byte	W06
	.byte	PAN, 63
	.byte	N04, Fs4, v096
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Fs4, v032
	.byte	W06
	.byte	VOICE, 92
	.byte	PAN, 64
	.byte	VOL, 125
	.byte	N04, An1, v112
	.byte	W10
	.byte	MOD, 8
	.byte	W02
	.byte	N06, An1, v088
	.byte	W06
	.byte	An1, v024
	.byte	W06
	.byte	MOD, 0
	.byte	FINE

	.align 2, 0
	.globl se_rg_help_error
se_rg_help_error: @ 0x0886F7E4
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte se_rg_help_error_1  @ parts
