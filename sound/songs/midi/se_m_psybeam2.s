.include "sound/MPlayDef.s"

	.section .rodata

se_m_psybeam2_1: @ 0x0886CC84
	.byte	KEYSH, 0
	.byte	TEMPO, 95
	.byte	VOICE, 45
	.byte	BENDR, 8
	.byte	VOL, 36
	.byte	PAN, 64
	.byte	BEND, 20
	.byte	N12, Gs2, v127
	.byte	W01
	.byte	VOL, 52
	.byte	PAN, 70
	.byte	BEND, 44
	.byte	W01
	.byte	VOL, 67
	.byte	PAN, 58
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 78
	.byte	PAN, 64
	.byte	BEND, 91
	.byte	W01
	.byte	VOL, 105
	.byte	PAN, 70
	.byte	BEND, 108
	.byte	W02
	.byte	PAN, 58
	.byte	BEND, 127
	.byte	W01
	.byte	PAN, 64
	.byte	BEND, 108
	.byte	W01
	.byte	VOL, 86
	.byte	PAN, 70
	.byte	BEND, 92
	.byte	W01
	.byte	VOL, 55
	.byte	PAN, 58
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 33
	.byte	BEND, 69
	.byte	W02
	.byte	VOICE, 37
	.byte	VOL, 105
	.byte	N02, Gs3, v080
	.byte	W01
	.byte	BEND, 80
	.byte	W01
	.byte	VOICE, 45
	.byte	VOL, 36
	.byte	PAN, 64
	.byte	BEND, 20
	.byte	N12, As2, v127
	.byte	W01
	.byte	VOL, 52
	.byte	PAN, 70
	.byte	BEND, 44
	.byte	W01
	.byte	VOL, 67
	.byte	PAN, 58
	.byte	BEND, 81
	.byte	W02
	.byte	VOL, 78
	.byte	PAN, 64
	.byte	BEND, 91
	.byte	W01
	.byte	VOL, 105
	.byte	PAN, 75
	.byte	BEND, 108
	.byte	W01
	.byte	PAN, 53
	.byte	BEND, 127
	.byte	W01
	.byte	PAN, 64
	.byte	BEND, 108
	.byte	W01
	.byte	VOL, 86
	.byte	PAN, 75
	.byte	BEND, 92
	.byte	W02
	.byte	VOL, 55
	.byte	PAN, 53
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 33
	.byte	BEND, 69
	.byte	W01
	.byte	VOICE, 37
	.byte	VOL, 105
	.byte	N02, As3, v056
	.byte	W01
	.byte	BEND, 80
	.byte	W01
	.byte	VOICE, 45
	.byte	VOL, 36
	.byte	BEND, 20
	.byte	N12, Gs2, v080
	.byte	W02
	.byte	VOL, 52
	.byte	PAN, 64
	.byte	BEND, 44
	.byte	W01
	.byte	VOL, 67
	.byte	PAN, 70
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 78
	.byte	PAN, 58
	.byte	BEND, 91
	.byte	W01
	.byte	VOL, 105
	.byte	PAN, 64
	.byte	BEND, 108
	.byte	W01
	.byte	PAN, 70
	.byte	BEND, 127
	.byte	W02
	.byte	PAN, 58
	.byte	BEND, 108
	.byte	W01
	.byte	VOL, 86
	.byte	PAN, 64
	.byte	BEND, 92
	.byte	W01
	.byte	VOL, 55
	.byte	PAN, 70
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 33
	.byte	PAN, 58
	.byte	BEND, 69
	.byte	W01
	.byte	VOICE, 37
	.byte	VOL, 105
	.byte	N02, Gs3, v024
	.byte	W02
	.byte	BEND, 80
	.byte	W01
	.byte	VOICE, 45
	.byte	VOL, 36
	.byte	BEND, 20
	.byte	N12, As2, v040
	.byte	W01
	.byte	VOL, 52
	.byte	PAN, 64
	.byte	BEND, 44
	.byte	W01
	.byte	VOL, 67
	.byte	PAN, 70
	.byte	BEND, 81
	.byte	W01
	.byte	VOL, 78
	.byte	PAN, 58
	.byte	BEND, 91
	.byte	W02
	.byte	VOL, 105
	.byte	PAN, 64
	.byte	BEND, 108
	.byte	W01
	.byte	PAN, 75
	.byte	BEND, 127
	.byte	W01
	.byte	PAN, 53
	.byte	BEND, 108
	.byte	W01
	.byte	VOL, 86
	.byte	PAN, 64
	.byte	BEND, 92
	.byte	W01
	.byte	VOL, 55
	.byte	PAN, 75
	.byte	BEND, 81
	.byte	W02
	.byte	VOL, 33
	.byte	BEND, 69
	.byte	W01
	.byte	VOICE, 37
	.byte	VOL, 105
	.byte	N02, As3, v016
	.byte	W01
	.byte	BEND, 80
	.byte	W04
	.byte	FINE

	.align 2, 0
	.globl se_m_psybeam2
se_m_psybeam2: @ 0x0886CDCC
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte se_m_psybeam2_1  @ parts
