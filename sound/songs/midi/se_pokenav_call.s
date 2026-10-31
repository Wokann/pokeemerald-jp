.include "sound/MPlayDef.s"

	.section .rodata

se_pokenav_call_1: @ 0x0886F9C4
	.byte	KEYSH, 0
	.byte	TEMPO, 68
	.byte	VOICE, 13
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 120
	.byte	PAN, 48
	.byte	N01, An5, v064
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	An5
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	Fs6
	.byte	W02
	.byte	An5
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	An5
	.byte	W01
	.byte	Fs6
	.byte	W01
	.byte	An5
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	An5
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	Fs6
	.byte	W02
	.byte	An5
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	An5
	.byte	W01
	.byte	Fs6
	.byte	W01
	.byte	An5
	.byte	W02
	.byte	FINE

se_pokenav_call_2: @ 0x0886F9FD
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	VOL, 45
	.byte	MOD, 2
	.byte	PAN, 127
	.byte	BEND, 66
	.byte	N01, Dn5, v064
	.byte	W01
	.byte	Fs5
	.byte	W01
	.byte	PAN, 2
	.byte	N01, Dn5
	.byte	W01
	.byte	Fs5
	.byte	W01
	.byte	PAN, 127
	.byte	N01, An5
	.byte	W02
	.byte	Dn5
	.byte	W01
	.byte	PAN, 3
	.byte	N01, Fs5
	.byte	W01
	.byte	Dn5
	.byte	W01
	.byte	PAN, 127
	.byte	N01, An5
	.byte	W01
	.byte	Dn5
	.byte	W02
	.byte	PAN, 3
	.byte	N01
	.byte	W01
	.byte	Fs5
	.byte	W01
	.byte	PAN, 127
	.byte	N01, Dn5
	.byte	W01
	.byte	Fs5
	.byte	W01
	.byte	PAN, 3
	.byte	N01, An5
	.byte	W02
	.byte	Dn5
	.byte	W01
	.byte	PAN, 127
	.byte	N01, Fs5
	.byte	W01
	.byte	Dn5
	.byte	W01
	.byte	PAN, 3
	.byte	N01, An5
	.byte	W01
	.byte	Dn5
	.byte	W02
	.byte	FINE

	.align 2, 0
	.globl se_pokenav_call
se_pokenav_call: @ 0x0886FA58
	.byte 0x02, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_frlg_sfx  @ tone
	.4byte 0x0886F9C4, 0x0886F9FD  @ parts
