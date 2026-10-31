.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_teachy_tv_menu_1: @ 0x0890EC00
	.byte	KEYSH, 0
	.byte	TEMPO, 72
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 59
	.byte	W24
mus_rg_teachy_tv_menu_1_B1:
	.byte	N06, Cn2, v088
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_teachy_tv_menu_1_B1
	.byte	GOTO
	.4byte	mus_rg_teachy_tv_menu_1_B1
	.byte	FINE

mus_rg_teachy_tv_menu_2: @ 0x0890EC2B
	.byte	KEYSH, 0
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 45
	.byte	BEND, 64
	.byte	W24
mus_rg_teachy_tv_menu_2_B1:
	.byte	W12
	.byte	N06, En3, v088
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_teachy_tv_menu_2_B1
	.byte	GOTO
	.4byte	mus_rg_teachy_tv_menu_2_B1
	.byte	FINE

mus_rg_teachy_tv_menu_3: @ 0x0890EC4F
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 45
	.byte	BEND, 66
	.byte	W24
mus_rg_teachy_tv_menu_3_B1:
	.byte	N06, Cn2, v048
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_rg_teachy_tv_menu_3_B1
	.byte	GOTO
	.4byte	mus_rg_teachy_tv_menu_3_B1
	.byte	FINE

mus_rg_teachy_tv_menu_4: @ 0x0890EC7F
	.byte	KEYSH, 0
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 34
	.byte	BEND, 64
	.byte	N03, Cn4, v120
	.byte	W06
	.byte	PAN, 0
	.byte	N03, Cn5
	.byte	W06
	.byte	PAN, 127
	.byte	N12, Gn4
	.byte	W12
mus_rg_teachy_tv_menu_4_B1:
	.byte	PAN, 64
	.byte	TIE, Cn4, v064
	.byte	W24
	.byte	BEND, 73
	.byte	W09
	.byte	54
	.byte	W09
	.byte	64
	.byte	W54
	.byte	73
	.byte	W24
	.byte	56
	.byte	W24
	.byte	64
	.byte	W48
	.byte	EOT
	.byte	GOTO
	.4byte	mus_rg_teachy_tv_menu_4_B1
	.byte	FINE

	.align 2, 0
	.globl mus_rg_teachy_tv_menu
mus_rg_teachy_tv_menu: @ 0x0890ECBC
	.byte 0x04, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_teachy_tv_menu  @ tone
	.4byte mus_rg_teachy_tv_menu_1, mus_rg_teachy_tv_menu_2, mus_rg_teachy_tv_menu_3, mus_rg_teachy_tv_menu_4  @ parts
