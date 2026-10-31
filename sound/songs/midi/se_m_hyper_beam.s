.include "sound/MPlayDef.s"

	.section .rodata

se_m_hyper_beam_1: @ 0x0886D944
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 18
	.byte	VOL, 110
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	BEND, 64
	.byte	N02, En3, v127
	.byte	W03
	.byte	N01, As3
	.byte	W03
	.byte	N02, Gn3
	.byte	W03
	.byte	N01, Cs4
	.byte	W03
	.byte	PAN, 71
	.byte	N02, En3, v072
	.byte	W03
	.byte	N01, As3
	.byte	W03
	.byte	PAN, 57
	.byte	N02, Gn3, v040
	.byte	W03
	.byte	N01, Cs4
	.byte	W03
	.byte	FINE

se_m_hyper_beam_2: @ 0x0886D972
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	VOL, 110
	.byte	N01, Cn3, v040
	.byte	W02
	.byte	N01
	.byte	W04
	.byte	N01
	.byte	W02
	.byte	N01
	.byte	W04
se_m_hyper_beam_2_000:
	.byte	N01, Cn3, v020
	.byte	W02
	.byte	N01
	.byte	W04
	.byte	PEND
	.byte	PATT
	.4byte	se_m_hyper_beam_2_000
	.byte	FINE

	.align 2, 0
	.globl se_m_hyper_beam
se_m_hyper_beam: @ 0x0886D990
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886D944, 0x0886D972  @ parts
