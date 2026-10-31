.include "sound/MPlayDef.s"

	.section .rodata

se_rg_help_open_1: @ 0x0886F6CC
	.byte	KEYSH, 0
	.byte	TEMPO, 210
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 96
	.byte	PAN, 16
	.byte	N04, Dn4, v096
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn4, v032
	.byte	W06
	.byte	PAN, 32
	.byte	N04, Fs4, v096
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Fs4, v032
	.byte	W06
	.byte	PAN, 32
	.byte	N04, An4, v096
	.byte	W06
	.byte	PAN, 0
	.byte	N04, An4, v032
	.byte	W06
	.byte	PAN, 48
	.byte	N04, Cs5, v096
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Cs5, v032
	.byte	W06
	.byte	PAN, 96
	.byte	N04, Dn5, v076
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn5, v032
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Dn5, v024
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn5, v016
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Dn5, v008
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn5, v004
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl se_rg_help_open
se_rg_help_open: @ 0x0886F730
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte se_rg_help_open_1  @ parts
