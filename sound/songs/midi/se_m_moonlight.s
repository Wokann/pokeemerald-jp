.include "sound/MPlayDef.s"

	.section .rodata

se_m_moonlight_1: @ 0x0886D648
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 46
	.byte	VOL, 100
	.byte	BENDR, 4
	.byte	PAN, 64
	.byte	MOD, 6
	.byte	BEND, 67
	.byte	N01, Ds6, v092
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	N20, Gn6, v100
	.byte	W21
se_m_moonlight_1_000:
	.byte	N01, Ds6, v056
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	N20, Gn6, v064
	.byte	W03
	.byte	PAN, 70
	.byte	W04
	.byte	60
	.byte	W05
	.byte	70
	.byte	W05
	.byte	60
	.byte	W04
	.byte	PEND
se_m_moonlight_1_001:
	.byte	PAN, 64
	.byte	N01, Gs5, v092
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	N20, Cn6, v100
	.byte	W21
	.byte	PEND
se_m_moonlight_1_002:
	.byte	PAN, 80
	.byte	N01, Gs5, v056
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	N20, Cn6, v064
	.byte	W21
	.byte	PEND
se_m_moonlight_1_003:
	.byte	PAN, 48
	.byte	N01, Gs5, v040
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	N20, Cn6
	.byte	W21
	.byte	PEND
se_m_moonlight_1_004:
	.byte	PAN, 96
	.byte	N01, Gs5, v020
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	PAN, 32
	.byte	N20, Cn6
	.byte	W21
	.byte	PEND
	.byte	PAN, 64
	.byte	N01, Ds6, v092
	.byte	W01
	.byte	Dn6
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	N20, Gn6, v100
	.byte	W21
	.byte	PATT
	.4byte	se_m_moonlight_1_000
	.byte	PATT
	.4byte	se_m_moonlight_1_001
	.byte	PATT
	.4byte	se_m_moonlight_1_002
	.byte	PATT
	.4byte	se_m_moonlight_1_003
	.byte	PATT
	.4byte	se_m_moonlight_1_004
	.byte	FINE

se_m_moonlight_2: @ 0x0886D6DE
	.byte	KEYSH, 0
	.byte	VOICE, 55
	.byte	PAN, 64
	.byte	VOL, 39
	.byte	BEND, 60
	.byte	W10
	.byte	N01, Ds6, v112
	.byte	W02
	.byte	Dn6
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	N04, Gn6
	.byte	W05
	.byte	Gn6, v096
	.byte	W05
se_m_moonlight_2_000:
	.byte	PAN, 114
	.byte	N04, Gn6, v080
	.byte	W04
	.byte	PAN, 16
	.byte	N04, Gn6, v064
	.byte	W05
	.byte	PAN, 114
	.byte	N04, Gn6, v048
	.byte	W05
	.byte	PAN, 15
	.byte	N04, Gn6, v032
	.byte	W10
	.byte	PEND
se_m_moonlight_2_001:
	.byte	PAN, 64
	.byte	W10
	.byte	N01, Gs5, v112
	.byte	W02
	.byte	Gn5
	.byte	W01
	.byte	Cn5
	.byte	W01
	.byte	N04, Cn6
	.byte	W05
	.byte	Cn6, v096
	.byte	W05
	.byte	PEND
se_m_moonlight_2_002:
	.byte	PAN, 114
	.byte	N04, Cn6, v080
	.byte	W04
	.byte	PAN, 16
	.byte	N04, Cn6, v064
	.byte	W05
	.byte	PAN, 114
	.byte	N04, Cn6, v048
	.byte	W05
	.byte	PAN, 15
	.byte	N04, Cn6, v032
	.byte	W10
	.byte	PEND
	.byte	W24
	.byte	W24
	.byte	PAN, 64
	.byte	W10
	.byte	N01, Ds6, v112
	.byte	W02
	.byte	Dn6
	.byte	W01
	.byte	Gn5
	.byte	W01
	.byte	N04, Gn6
	.byte	W05
	.byte	Gn6, v096
	.byte	W05
	.byte	PATT
	.4byte	se_m_moonlight_2_000
	.byte	PATT
	.4byte	se_m_moonlight_2_001
	.byte	PATT
	.4byte	se_m_moonlight_2_002
	.byte	W24
	.byte	W24
	.byte	FINE

	.align 2, 0
	.globl se_m_moonlight
se_m_moonlight: @ 0x0886D760
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886D648, 0x0886D6DE  @ parts
