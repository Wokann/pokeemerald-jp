.include "sound/MPlayDef.s"

	.section .rodata

se_m_hyper_beam2_1: @ 0x0886F360
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 45
	.byte	VOL, 110
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N03, Gn3, v092
	.byte	W01
	.byte	BEND, 75
	.byte	W01
	.byte	92
	.byte	W01
	.byte	64
	.byte	N02, Cs4
	.byte	W01
	.byte	BEND, 94
	.byte	W02
	.byte	64
	.byte	N03, As3
	.byte	W01
	.byte	BEND, 75
	.byte	W01
	.byte	92
	.byte	W01
	.byte	64
	.byte	N02, En4
	.byte	W01
	.byte	BEND, 94
	.byte	W02
	.byte	PAN, 71
	.byte	BEND, 64
	.byte	N03, Gn3, v040
	.byte	W01
	.byte	BEND, 75
	.byte	W01
	.byte	92
	.byte	W01
	.byte	64
	.byte	N02, Cs4
	.byte	W01
	.byte	BEND, 94
	.byte	W02
	.byte	PAN, 57
	.byte	BEND, 64
	.byte	N03, As3, v016
	.byte	W01
	.byte	BEND, 75
	.byte	W01
	.byte	92
	.byte	W01
	.byte	64
	.byte	N02, En4
	.byte	W01
	.byte	BEND, 94
	.byte	W02
	.byte	FINE

se_m_hyper_beam2_2: @ 0x0886F3B7
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	VOL, 110
	.byte	N01, Cn3, v032
	.byte	W02
	.byte	N01
	.byte	W04
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W04
se_m_hyper_beam2_2_000:
	.byte	N01, Cn3, v020
	.byte	W02
	.byte	N01
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	se_m_hyper_beam2_2_000
	.byte	FINE

	.align 2, 0
	.globl se_m_hyper_beam2
se_m_hyper_beam2: @ 0x0886F3D4
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886F360, 0x0886F3B7  @ parts
