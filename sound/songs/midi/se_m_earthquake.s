.include "sound/MPlayDef.s"

	.section .rodata

se_m_earthquake_1: @ 0x0886E6BC
	.byte	KEYSH, 0
	.byte	TEMPO, 75
	.byte	VOICE, 26
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	BEND, 64
	.byte	N03, Cs2, v127
	.byte	W03
	.byte	PAN, 70
	.byte	N03, Cn2, v120
	.byte	W03
	.byte	W01
	.byte	PAN, 58
	.byte	N03, Bn1, v116
	.byte	W03
	.byte	PAN, 75
	.byte	N03, Cn2, v112
	.byte	W02
se_m_earthquake_1_000:
	.byte	W02
	.byte	PAN, 53
	.byte	N03, Cs2, v108
	.byte	W04
	.byte	PEND
se_m_earthquake_1_001:
	.byte	PAN, 64
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	PAN, 70
	.byte	N03, Cs2, v116
	.byte	W03
	.byte	PEND
se_m_earthquake_1_002:
	.byte	W01
	.byte	PAN, 58
	.byte	N03, Cn2, v112
	.byte	W03
	.byte	PAN, 75
	.byte	N03, Cs2, v108
	.byte	W02
	.byte	PEND
se_m_earthquake_1_003:
	.byte	W02
	.byte	PAN, 53
	.byte	N03, Cn2, v100
	.byte	W04
	.byte	PEND
se_m_earthquake_1_004:
	.byte	PAN, 64
	.byte	N03, Cs2, v116
	.byte	W03
	.byte	PAN, 70
	.byte	N03, Cn2, v112
	.byte	W03
	.byte	PEND
se_m_earthquake_1_005:
	.byte	W01
	.byte	PAN, 58
	.byte	N03, Cs2, v108
	.byte	W03
	.byte	PAN, 75
	.byte	N03, Cn2, v100
	.byte	W02
	.byte	PEND
se_m_earthquake_1_006:
	.byte	W02
	.byte	PAN, 53
	.byte	N03, Cs2, v116
	.byte	W04
	.byte	PEND
	.byte	PAN, 64
	.byte	N03, Cn2, v112
	.byte	W03
	.byte	PAN, 70
	.byte	N03, Cs2, v108
	.byte	W03
	.byte	W01
	.byte	PAN, 58
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	PAN, 75
	.byte	N03, Cs2, v116
	.byte	W02
	.byte	W02
	.byte	PAN, 53
	.byte	N03, Cn2, v112
	.byte	W04
se_m_earthquake_1_007:
	.byte	PAN, 64
	.byte	N03, Cs2, v108
	.byte	W03
	.byte	PAN, 70
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	PEND
se_m_earthquake_1_008:
	.byte	W01
	.byte	PAN, 58
	.byte	N03, Cs2, v116
	.byte	W03
	.byte	PAN, 75
	.byte	N03, Cn2, v112
	.byte	W02
	.byte	PEND
	.byte	PATT
	.4byte	se_m_earthquake_1_000
	.byte	PATT
	.4byte	se_m_earthquake_1_001
	.byte	PATT
	.4byte	se_m_earthquake_1_002
	.byte	PATT
	.4byte	se_m_earthquake_1_003
	.byte	PATT
	.4byte	se_m_earthquake_1_007
	.byte	PATT
	.4byte	se_m_earthquake_1_008
	.byte	PATT
	.4byte	se_m_earthquake_1_000
	.byte	PATT
	.4byte	se_m_earthquake_1_001
	.byte	PATT
	.4byte	se_m_earthquake_1_002
	.byte	PATT
	.4byte	se_m_earthquake_1_003
	.byte	PATT
	.4byte	se_m_earthquake_1_004
	.byte	PATT
	.4byte	se_m_earthquake_1_005
	.byte	PATT
	.4byte	se_m_earthquake_1_006
	.byte	VOL, 106
	.byte	PAN, 64
	.byte	N03, Cn2, v112
	.byte	W03
	.byte	VOL, 103
	.byte	PAN, 70
	.byte	N03, Cs2, v108
	.byte	W03
	.byte	W01
	.byte	VOL, 97
	.byte	PAN, 58
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	VOL, 89
	.byte	PAN, 75
	.byte	N03, Cs2, v116
	.byte	W02
	.byte	W02
	.byte	VOL, 85
	.byte	PAN, 53
	.byte	N03, Cn2, v112
	.byte	W04
	.byte	VOL, 78
	.byte	PAN, 64
	.byte	N03, Cs2, v108
	.byte	W03
	.byte	VOL, 72
	.byte	PAN, 70
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	W01
	.byte	VOL, 66
	.byte	PAN, 58
	.byte	N03, Cs2, v116
	.byte	W03
	.byte	VOL, 58
	.byte	PAN, 75
	.byte	N03, Cn2, v112
	.byte	W02
	.byte	W02
	.byte	VOL, 46
	.byte	PAN, 53
	.byte	N03, Cs2, v108
	.byte	W04
	.byte	VOL, 30
	.byte	PAN, 64
	.byte	N03, Cn2, v100
	.byte	W03
	.byte	VOL, 12
	.byte	PAN, 70
	.byte	W03
	.byte	FINE

se_m_earthquake_2: @ 0x0886E80D
	.byte	KEYSH, 0
	.byte	VOICE, 5
	.byte	PAN, 64
	.byte	VOL, 110
	.byte	N02, Fn2, v072
	.byte	W02
	.byte	N01
	.byte	W01
	.byte	N02, Gn2
	.byte	W03
	.byte	N01, Gs2, v060
	.byte	W06
	.byte	VOICE, 27
	.byte	N06, Bn1, v080
	.byte	W06
se_m_earthquake_2_000:
	.byte	PAN, 64
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	PEND
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PATT
	.4byte	se_m_earthquake_2_000
	.byte	N06, Bn1, v080
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	VOL, 106
	.byte	PAN, 64
	.byte	N06
	.byte	W03
	.byte	VOL, 103
	.byte	W03
	.byte	N06
	.byte	W01
	.byte	VOL, 97
	.byte	W03
	.byte	89
	.byte	W02
	.byte	N06
	.byte	W02
	.byte	VOL, 85
	.byte	W04
	.byte	78
	.byte	PAN, 64
	.byte	N06
	.byte	W03
	.byte	VOL, 72
	.byte	W03
	.byte	N06
	.byte	W01
	.byte	VOL, 66
	.byte	W03
	.byte	58
	.byte	W02
	.byte	N06
	.byte	W02
	.byte	VOL, 46
	.byte	W04
	.byte	30
	.byte	PAN, 64
	.byte	N06
	.byte	W03
	.byte	VOL, 12
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_m_earthquake
se_m_earthquake: @ 0x0886E8B4
	.byte 0x02, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_2  @ tone
	.4byte 0x0886E6BC, 0x0886E80D  @ parts
