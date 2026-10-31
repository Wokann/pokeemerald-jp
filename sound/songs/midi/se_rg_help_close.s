.include "sound/MPlayDef.s"

	.section .rodata

se_rg_help_close_1: @ 0x0886F73C
	.byte	KEYSH, 0
	.byte	TEMPO, 210
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 95
	.byte	PAN, 112
	.byte	N04, Dn5, v092
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn5, v032
	.byte	W06
	.byte	PAN, 96
	.byte	N04, An4, v096
	.byte	W06
	.byte	PAN, 127
	.byte	N04, An4, v032
	.byte	W06
	.byte	PAN, 96
	.byte	N04, Fs4, v092
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Fs4, v032
	.byte	W06
	.byte	PAN, 80
	.byte	N04, En4, v092
	.byte	W06
	.byte	PAN, 127
	.byte	N04, En4, v032
	.byte	W06
	.byte	PAN, 25
	.byte	N04, Dn4, v096
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Dn4, v032
	.byte	W06
	.byte	PAN, 0
	.byte	N04
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Dn4, v016
	.byte	W06
	.byte	PAN, 0
	.byte	N04, Dn4, v012
	.byte	W06
	.byte	PAN, 127
	.byte	N04, Dn4, v004
	.byte	W18
	.byte	FINE

	.align 2, 0
	.globl se_rg_help_close
se_rg_help_close: @ 0x0886F79C
	.byte 0x01, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte se_rg_help_close_1  @ parts
