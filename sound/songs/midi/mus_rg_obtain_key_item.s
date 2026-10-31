.include "sound/MPlayDef.s"

	.section .rodata

mus_rg_obtain_key_item_1: @ 0x088FC874
	.byte	KEYSH, 0
	.byte	TEMPO, 22
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 51
	.byte	PAN, 64
	.byte	W06
	.byte	TEMPO, 36
	.byte	0
	.byte	N10, As3, v080
	.byte	W06
	.byte	W03
	.byte	PAN, 127
	.byte	W01
	.byte	N03, Cn4
	.byte	W02
	.byte	W03
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	PAN, 0
	.byte	W01
	.byte	N10, Ds4
	.byte	W04
	.byte	W06
	.byte	PAN, 127
	.byte	N03, Fn4
	.byte	W05
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	MOD, 7
	.byte	N01
	.byte	W02
	.byte	PAN, 0
	.byte	W01
	.byte	N16, As4
	.byte	W02
	.byte	MOD, 5
	.byte	W02
	.byte	VOL, 46
	.byte	W01
	.byte	43
	.byte	W01
	.byte	37
	.byte	MOD, 3
	.byte	W02
	.byte	VOL, 34
	.byte	W01
	.byte	30
	.byte	W01
	.byte	24
	.byte	W01
	.byte	19
	.byte	MOD, 0
	.byte	W01
	.byte	VOL, 12
	.byte	W02
	.byte	8
	.byte	W01
	.byte	4
	.byte	W01
	.byte	0
	.byte	W04
	.byte	W06
	.byte	MOD, 0
	.byte	FINE

mus_rg_obtain_key_item_2: @ 0x088FC8D4
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 76
	.byte	W06
	.byte	N03, Gn4, v072
	.byte	W05
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W03
	.byte	N10, Ds4
	.byte	W02
	.byte	W06
	.byte	W02
	.byte	N03, Gs4
	.byte	W04
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W03
	.byte	N03, As4
	.byte	W05
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W03
	.byte	VOL, 64
	.byte	N16, Ds5
	.byte	W02
	.byte	VOL, 55
	.byte	W01
	.byte	53
	.byte	W01
	.byte	48
	.byte	W01
	.byte	44
	.byte	W01
	.byte	40
	.byte	W02
	.byte	33
	.byte	W01
	.byte	30
	.byte	W01
	.byte	24
	.byte	W01
	.byte	22
	.byte	W01
	.byte	16
	.byte	W02
	.byte	15
	.byte	W01
	.byte	11
	.byte	W01
	.byte	8
	.byte	W01
	.byte	0
	.byte	W03
	.byte	W06
	.byte	MOD, 0
	.byte	FINE

mus_rg_obtain_key_item_3: @ 0x088FC925
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 77
	.byte	PAN, 48
	.byte	W06
	.byte	N10, Ds2, v088
	.byte	W06
	.byte	W04
	.byte	Gs2
	.byte	W02
	.byte	W06
	.byte	W02
	.byte	PAN, 80
	.byte	N10, Gn2
	.byte	W04
	.byte	W06
	.byte	Fn2
	.byte	W06
	.byte	W01
	.byte	MOD, 7
	.byte	W01
	.byte	VOL, 69
	.byte	W01
	.byte	60
	.byte	W01
	.byte	51
	.byte	PAN, 48
	.byte	N13, Ds2, v100
	.byte	W02
	.byte	VOL, 46
	.byte	MOD, 5
	.byte	W01
	.byte	VOL, 38
	.byte	W01
	.byte	33
	.byte	W01
	.byte	31
	.byte	W01
	.byte	28
	.byte	MOD, 4
	.byte	W02
	.byte	VOL, 24
	.byte	W01
	.byte	22
	.byte	W01
	.byte	18
	.byte	W01
	.byte	12
	.byte	MOD, 2
	.byte	W01
	.byte	VOL, 8
	.byte	W02
	.byte	0
	.byte	W02
	.byte	MOD, 0
	.byte	W04
	.byte	W06
	.byte	0
	.byte	FINE

mus_rg_obtain_key_item_4: @ 0x088FC979
	.byte	KEYSH, 0
	.byte	VOICE, 13
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 32
	.byte	VOL, 62
	.byte	W06
	.byte	N03, Gn3, v127
	.byte	W03
	.byte	PAN, 96
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W03
	.byte	N10, Ds3
	.byte	W02
	.byte	W01
	.byte	PAN, 32
	.byte	W05
	.byte	W02
	.byte	N03, Gs3
	.byte	W04
	.byte	PAN, 32
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W03
	.byte	N03, As3
	.byte	W03
	.byte	PAN, 96
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W03
	.byte	N13, Ds4
	.byte	W02
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	W06
	.byte	FINE

mus_rg_obtain_key_item_5: @ 0x088FC9B7
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 70
	.byte	BEND, 65
	.byte	W06
	.byte	PAN, 32
	.byte	N03, Gn4, v127
	.byte	W05
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	PAN, 88
	.byte	W01
	.byte	N10, Ds4
	.byte	W02
	.byte	MOD, 4
	.byte	W06
	.byte	W02
	.byte	0
	.byte	PAN, 32
	.byte	N03, Gs4
	.byte	W04
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W03
	.byte	PAN, 86
	.byte	N03, As4
	.byte	W05
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	PAN, 96
	.byte	W01
	.byte	N13
	.byte	W02
	.byte	W03
	.byte	VOL, 57
	.byte	W01
	.byte	44
	.byte	W02
	.byte	36
	.byte	W01
	.byte	25
	.byte	W01
	.byte	12
	.byte	W01
	.byte	4
	.byte	W01
	.byte	1
	.byte	W02
	.byte	W06
	.byte	W06
	.byte	FINE

mus_rg_obtain_key_item_6: @ 0x088FCA08
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 16
	.byte	VOL, 56
	.byte	W06
	.byte	N03, Fs2, v096
	.byte	W03
	.byte	PAN, 112
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W03
	.byte	N10, Bn4, v052
	.byte	W02
	.byte	W01
	.byte	PAN, 16
	.byte	W05
	.byte	W02
	.byte	N03, Fs2, v092
	.byte	W04
	.byte	PAN, 114
	.byte	W01
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	PAN, 16
	.byte	W02
	.byte	N01, Fs2, v096
	.byte	W01
	.byte	W01
	.byte	N01
	.byte	W03
	.byte	N14, Bn4, v056
	.byte	W02
	.byte	W06
	.byte	W01
	.byte	VOL, 44
	.byte	W01
	.byte	35
	.byte	W01
	.byte	28
	.byte	W01
	.byte	8
	.byte	W02
	.byte	0
	.byte	W06
	.byte	W06
	.byte	FINE

	.align 2, 0
	.globl mus_rg_obtain_key_item
mus_rg_obtain_key_item: @ 0x088FCA50
	.byte 0x06, 0x00, 0x05, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rg_obtain_key_item  @ tone
	.4byte mus_rg_obtain_key_item_1, mus_rg_obtain_key_item_2, mus_rg_obtain_key_item_3, mus_rg_obtain_key_item_4, mus_rg_obtain_key_item_5, mus_rg_obtain_key_item_6  @ parts
