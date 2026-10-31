.include "sound/MPlayDef.s"

	.section .rodata

se_pokenav_off_1: @ 0x0886A0F0
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	VOICE, 4
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 100
	.byte	BEND, 58
	.byte	N02, Gn4, v060
	.byte	W02
	.byte	N01, Gn4, v032
	.byte	W01
	.byte	N02, Dn4, v060
	.byte	W03
	.byte	N01, Dn4, v032
	.byte	W01
	.byte	N02, Gn4, v060
	.byte	W02
	.byte	Gn4, v032
	.byte	W03
	.byte	Gn3, v060
	.byte	W02
	.byte	Gn3, v032
	.byte	W04
	.byte	FINE

se_pokenav_off_2: @ 0x0886A11D
	.byte	KEYSH, 0
	.byte	VOICE, 14
	.byte	VOL, 50
	.byte	BEND, 62
	.byte	W01
	.byte	N02, Gn4, v060
	.byte	W02
	.byte	N01, Gn4, v032
	.byte	W01
	.byte	N02, Dn4, v060
	.byte	W02
	.byte	W01
	.byte	N01, Dn4, v032
	.byte	W01
	.byte	N02, Gn4, v060
	.byte	W02
	.byte	Gn4, v032
	.byte	W02
	.byte	W01
	.byte	Gn3, v060
	.byte	W02
	.byte	Gn3, v032
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_pokenav_off
se_pokenav_off: @ 0x0886A148
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte 0x0886A0F0, 0x0886A11D  @ parts
