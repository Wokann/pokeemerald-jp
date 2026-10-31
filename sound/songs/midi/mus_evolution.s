.include "sound/MPlayDef.s"

	.section .rodata

mus_evolution_1: @ 0x0887CF04
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 60
	.byte	VOL, 80
	.byte	N06, Gn3, v080
	.byte	W24
	.byte	Gn3, v056
	.byte	W24
	.byte	Gn3, v060
	.byte	W24
	.byte	Gn3, v064
	.byte	W24
mus_evolution_1_000:
	.byte	N06, Gn3, v068
	.byte	W24
	.byte	Gn3, v072
	.byte	W24
	.byte	Gn3, v076
	.byte	W24
	.byte	N24, An3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
mus_evolution_1_001:
	.byte	MOD, 0
	.byte	N06, Gn3, v080
	.byte	W24
	.byte	Gn3, v056
	.byte	W24
	.byte	Gn3, v060
	.byte	W24
	.byte	Gn3, v064
	.byte	W24
	.byte	PEND
mus_evolution_1_002:
	.byte	N06, Gn3, v068
	.byte	W24
	.byte	Gn3, v072
	.byte	W24
	.byte	Gn3, v076
	.byte	W24
	.byte	N24, Bn3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_1_001
	.byte	PATT
	.4byte	mus_evolution_1_000
	.byte	PATT
	.4byte	mus_evolution_1_001
	.byte	PATT
	.4byte	mus_evolution_1_002
mus_evolution_1_B1:
	.byte	MOD, 0
	.byte	N06, An3, v080
	.byte	W24
	.byte	An3, v056
	.byte	W24
	.byte	An3, v060
	.byte	W24
	.byte	An3, v064
	.byte	W24
	.byte	PEND
mus_evolution_1_003:
	.byte	N06, An3, v068
	.byte	W24
	.byte	An3, v072
	.byte	W24
	.byte	An3, v076
	.byte	W24
	.byte	N24, Bn3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_1_B1
mus_evolution_1_004:
	.byte	N06, An3, v068
	.byte	W24
	.byte	An3, v072
	.byte	W24
	.byte	An3, v076
	.byte	W24
	.byte	N24, Cs4, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_1_B1
	.byte	PATT
	.4byte	mus_evolution_1_003
	.byte	PATT
	.4byte	mus_evolution_1_B1
	.byte	PATT
	.4byte	mus_evolution_1_004
	.byte	GOTO
	.4byte	mus_evolution_1_B1
	.byte	MOD, 0
	.byte	FINE

mus_evolution_2: @ 0x0887CFB6
	.byte	KEYSH, 0
	.byte	VOICE, 60
	.byte	PAN, 80
	.byte	VOL, 80
	.byte	N06, Cn3, v080
	.byte	W24
	.byte	Dn3, v056
	.byte	W24
	.byte	Cn3, v060
	.byte	W24
	.byte	Dn3, v064
	.byte	W24
mus_evolution_2_000:
	.byte	N06, Cn3, v068
	.byte	W24
	.byte	Dn3, v072
	.byte	W24
	.byte	Cn3, v076
	.byte	W24
	.byte	N24, Dn3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
mus_evolution_2_001:
	.byte	MOD, 0
	.byte	N06, Cn3, v080
	.byte	W24
	.byte	Dn3, v056
	.byte	W24
	.byte	Cn3, v060
	.byte	W24
	.byte	Dn3, v064
	.byte	W24
	.byte	PEND
mus_evolution_2_002:
	.byte	N06, Cn3, v068
	.byte	W24
	.byte	Dn3, v072
	.byte	W24
	.byte	Cn3, v076
	.byte	W24
	.byte	N24, Fs3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_2_001
	.byte	PATT
	.4byte	mus_evolution_2_000
	.byte	PATT
	.4byte	mus_evolution_2_001
	.byte	PATT
	.4byte	mus_evolution_2_002
mus_evolution_2_B1:
	.byte	MOD, 0
	.byte	N06, Dn3, v080
	.byte	W24
	.byte	En3, v056
	.byte	W24
	.byte	Dn3, v060
	.byte	W24
	.byte	En3, v064
	.byte	W24
	.byte	PEND
mus_evolution_2_003:
	.byte	N06, Dn3, v068
	.byte	W24
	.byte	En3, v072
	.byte	W24
	.byte	Dn3, v076
	.byte	W24
	.byte	N24, En3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_2_B1
mus_evolution_2_004:
	.byte	N06, Dn3, v068
	.byte	W24
	.byte	En3, v072
	.byte	W24
	.byte	Dn3, v076
	.byte	W24
	.byte	N24, Gs3, v080
	.byte	W09
	.byte	MOD, 6
	.byte	W15
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_2_B1
	.byte	PATT
	.4byte	mus_evolution_2_003
	.byte	PATT
	.4byte	mus_evolution_2_B1
	.byte	PATT
	.4byte	mus_evolution_2_004
	.byte	GOTO
	.4byte	mus_evolution_2_B1
	.byte	MOD, 0
	.byte	FINE

mus_evolution_3: @ 0x0887D068
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	VOL, 80
	.byte	N06, Cn1, v080
	.byte	W24
	.byte	Dn1
	.byte	W24
	.byte	Cn1
	.byte	W24
	.byte	Dn1
	.byte	W24
mus_evolution_3_000:
	.byte	N06, Cn1, v080
	.byte	W24
	.byte	Dn1
	.byte	W24
	.byte	Cn1
	.byte	W24
	.byte	N24, Dn1
	.byte	W24
	.byte	PEND
	.byte	N06, Cn1
	.byte	W24
	.byte	Dn1
	.byte	W24
	.byte	Cn1
	.byte	W24
	.byte	Dn1
	.byte	W24
	.byte	PATT
	.4byte	mus_evolution_3_000
mus_evolution_3_001:
	.byte	N03, Cn2, v080
	.byte	W12
	.byte	Cn1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Dn2
	.byte	W12
	.byte	Dn1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Cn2
	.byte	W12
	.byte	Cn1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	Dn2
	.byte	W12
	.byte	Dn1
	.byte	W06
	.byte	Gn1
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_3_001
	.byte	PATT
	.4byte	mus_evolution_3_001
	.byte	PATT
	.4byte	mus_evolution_3_001
mus_evolution_3_B1:
	.byte	N03, Dn2, v080
	.byte	W12
	.byte	Dn1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	Dn2
	.byte	W12
	.byte	Dn1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	En2
	.byte	W12
	.byte	En1
	.byte	W06
	.byte	An1
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	PATT
	.4byte	mus_evolution_3_B1
	.byte	GOTO
	.4byte	mus_evolution_3_B1
	.byte	FINE

mus_evolution_4: @ 0x0887D100
	.byte	KEYSH, 0
	.byte	VOICE, 47
	.byte	VOL, 80
	.byte	PAN, 58
	.byte	N12, Cn2, v112
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N06, Dn2, v127
	.byte	W06
	.byte	Dn2, v108
	.byte	W06
	.byte	Dn2, v112
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	N12, Cn2, v112
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W24
	.byte	N06, Dn2, v127
	.byte	W06
	.byte	Dn2, v108
	.byte	W06
	.byte	Dn2, v112
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
mus_evolution_4_000:
	.byte	N12, Cn2, v112
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	Cn2
	.byte	W24
	.byte	Dn2
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PEND
mus_evolution_4_001:
	.byte	N12, Cn2, v112
	.byte	W24
	.byte	Dn2
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	N12, Cn2
	.byte	W24
	.byte	N06, Dn2, v127
	.byte	W06
	.byte	Dn2, v108
	.byte	W06
	.byte	Dn2, v112
	.byte	W06
	.byte	Dn2, v120
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_4_000
	.byte	PATT
	.4byte	mus_evolution_4_001
mus_evolution_4_B1:
	.byte	N12, Dn2, v112
	.byte	W24
	.byte	En2
	.byte	W24
	.byte	Dn2
	.byte	W24
	.byte	En2
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	PEND
mus_evolution_4_002:
	.byte	N12, Dn2, v112
	.byte	W24
	.byte	En2
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	N12, Dn2
	.byte	W24
	.byte	N06, En2, v127
	.byte	W06
	.byte	En2, v108
	.byte	W06
	.byte	En2, v112
	.byte	W06
	.byte	En2, v120
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_4_B1
mus_evolution_4_003:
	.byte	N15, Dn2, v112
	.byte	W24
	.byte	N12, En2
	.byte	W18
	.byte	N06
	.byte	W06
	.byte	N12, Dn2
	.byte	W24
	.byte	N06, En2, v127
	.byte	W06
	.byte	En2, v108
	.byte	W06
	.byte	En2, v112
	.byte	W06
	.byte	En2, v120
	.byte	W06
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_4_B1
	.byte	PATT
	.4byte	mus_evolution_4_003
	.byte	PATT
	.4byte	mus_evolution_4_B1
	.byte	PATT
	.4byte	mus_evolution_4_002
	.byte	GOTO
	.4byte	mus_evolution_4_B1
	.byte	FINE

mus_evolution_5: @ 0x0887D1D3
	.byte	KEYSH, 0
	.byte	VOICE, 83
	.byte	PAN, 17
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	VOL, 80
	.byte	N06, Cn3, v056
	.byte	W24
	.byte	Dn3, v032
	.byte	W24
	.byte	Cn3, v036
	.byte	W24
	.byte	Dn3, v040
	.byte	W24
mus_evolution_5_000:
	.byte	N06, Cn3, v044
	.byte	W24
	.byte	Dn3, v048
	.byte	W24
	.byte	Cn3, v052
	.byte	W24
	.byte	N24, Dn3, v056
	.byte	W24
	.byte	PEND
mus_evolution_5_001:
	.byte	N06, Cn3, v056
	.byte	W24
	.byte	Dn3, v032
	.byte	W24
	.byte	Cn3, v036
	.byte	W24
	.byte	Dn3, v040
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_5_000
	.byte	PATT
	.4byte	mus_evolution_5_001
	.byte	PATT
	.4byte	mus_evolution_5_000
	.byte	PATT
	.4byte	mus_evolution_5_001
	.byte	PATT
	.4byte	mus_evolution_5_000
mus_evolution_5_B1:
	.byte	N06, Dn3, v056
	.byte	W24
	.byte	En3, v032
	.byte	W24
	.byte	Dn3, v036
	.byte	W24
	.byte	En3, v040
	.byte	W24
	.byte	PEND
mus_evolution_5_002:
	.byte	N06, Dn3, v044
	.byte	W24
	.byte	En3, v048
	.byte	W24
	.byte	Dn3, v052
	.byte	W24
	.byte	N24, En3, v056
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_5_B1
	.byte	PATT
	.4byte	mus_evolution_5_002
	.byte	PATT
	.4byte	mus_evolution_5_B1
	.byte	PATT
	.4byte	mus_evolution_5_002
	.byte	PATT
	.4byte	mus_evolution_5_B1
	.byte	PATT
	.4byte	mus_evolution_5_002
	.byte	GOTO
	.4byte	mus_evolution_5_B1
	.byte	FINE

mus_evolution_6: @ 0x0887D264
	.byte	KEYSH, 0
	.byte	VOICE, 84
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	PAN, 112
	.byte	VOL, 80
	.byte	BEND, 64
	.byte	N06, An2, v056
	.byte	W24
	.byte	Bn2, v032
	.byte	W24
	.byte	An2, v036
	.byte	W24
	.byte	Bn2, v040
	.byte	W24
mus_evolution_6_000:
	.byte	N06, An2, v044
	.byte	W24
	.byte	Bn2, v048
	.byte	W24
	.byte	An2, v052
	.byte	W24
	.byte	N24, Bn2, v056
	.byte	W24
	.byte	PEND
mus_evolution_6_001:
	.byte	N06, An2, v056
	.byte	W24
	.byte	Bn2, v032
	.byte	W24
	.byte	An2, v036
	.byte	W24
	.byte	Bn2, v040
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_6_000
	.byte	PATT
	.4byte	mus_evolution_6_001
	.byte	PATT
	.4byte	mus_evolution_6_000
	.byte	PATT
	.4byte	mus_evolution_6_001
	.byte	PATT
	.4byte	mus_evolution_6_000
mus_evolution_6_B1:
	.byte	N06, Bn2, v056
	.byte	W24
	.byte	Cs3, v032
	.byte	W24
	.byte	Bn2, v036
	.byte	W24
	.byte	Cs3, v040
	.byte	W24
	.byte	PEND
mus_evolution_6_002:
	.byte	N06, Bn2, v044
	.byte	W24
	.byte	Cs3, v048
	.byte	W24
	.byte	Bn2, v052
	.byte	W24
	.byte	N24, Cs3, v056
	.byte	W24
	.byte	PEND
	.byte	PATT
	.4byte	mus_evolution_6_B1
	.byte	PATT
	.4byte	mus_evolution_6_002
	.byte	PATT
	.4byte	mus_evolution_6_B1
	.byte	PATT
	.4byte	mus_evolution_6_002
	.byte	PATT
	.4byte	mus_evolution_6_B1
	.byte	PATT
	.4byte	mus_evolution_6_002
	.byte	GOTO
	.4byte	mus_evolution_6_B1
	.byte	FINE

mus_evolution_7: @ 0x0887D2F7
	.byte	VOL, 80
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	PAN, 64
	.byte	N06, En1, v112
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N03
	.byte	W03
	.byte	En1, v068
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	En1, v064
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	En1, v068
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	En1, v064
	.byte	W03
	.byte	En1, v112
	.byte	W03
	.byte	En1, v072
	.byte	W03
	.byte	En1, v076
	.byte	W03
	.byte	En1, v088
	.byte	W03
	.byte	N03
	.byte	W03
	.byte	En1, v096
	.byte	W03
	.byte	En1, v100
	.byte	W03
	.byte	En1, v112
	.byte	W03
	.byte	N06
	.byte	W12
	.byte	En1, v080
	.byte	W12
	.byte	En1, v112
	.byte	W12
	.byte	En1, v080
	.byte	W12
	.byte	En1, v112
	.byte	W12
	.byte	En1, v080
	.byte	W12
	.byte	En1, v112
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	En1, v080
	.byte	W12
	.byte	En1, v112
	.byte	W12
	.byte	En1, v080
	.byte	W12
	.byte	En1, v112
	.byte	W12
	.byte	En1, v080
	.byte	W12
	.byte	N03, En1, v127
	.byte	W03
	.byte	En1, v088
	.byte	W03
	.byte	En1, v096
	.byte	W03
	.byte	En1, v104
	.byte	W03
	.byte	En1, v108
	.byte	W03
	.byte	En1, v112
	.byte	W03
	.byte	En1, v116
	.byte	W03
	.byte	En1, v120
	.byte	W03
	.byte	N06, En1, v127
	.byte	W12
	.byte	En1, v100
	.byte	W12
	.byte	En1, v127
	.byte	W12
	.byte	En1, v096
	.byte	W12
	.byte	En1, v127
	.byte	W12
	.byte	En1, v096
	.byte	W12
	.byte	En1, v127
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	N06
	.byte	W12
	.byte	En1, v100
	.byte	W12
	.byte	En1, v127
	.byte	W12
	.byte	En1, v096
	.byte	W12
	.byte	En1, v127
	.byte	W12
	.byte	En1, v096
	.byte	W12
	.byte	N03, En1, v127
	.byte	W03
	.byte	En1, v088
	.byte	W03
	.byte	En1, v096
	.byte	W03
	.byte	En1, v104
	.byte	W03
	.byte	En1, v108
	.byte	W03
	.byte	En1, v112
	.byte	W03
	.byte	En1, v116
	.byte	W03
	.byte	En1, v120
	.byte	W03
mus_evolution_7_000:
	.byte	N06, En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v100
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v096
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v096
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	PEND
mus_evolution_7_001:
	.byte	N06, En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v100
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v096
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	En1, v036
	.byte	W06
	.byte	En1, v096
	.byte	W06
	.byte	En1, v127
	.byte	W06
	.byte	N03
	.byte	W03
	.byte	En1, v088
	.byte	W03
	.byte	En1, v096
	.byte	W03
	.byte	En1, v104
	.byte	W03
	.byte	En1, v108
	.byte	W03
	.byte	En1, v112
	.byte	W03
	.byte	En1, v116
	.byte	W03
	.byte	En1, v120
	.byte	W03
	.byte	PEND
mus_evolution_7_B1:
	.byte	PATT
	.4byte	mus_evolution_7_000
	.byte	PATT
	.4byte	mus_evolution_7_001
	.byte	PATT
	.4byte	mus_evolution_7_000
	.byte	PATT
	.4byte	mus_evolution_7_001
	.byte	PATT
	.4byte	mus_evolution_7_000
	.byte	PATT
	.4byte	mus_evolution_7_001
	.byte	PATT
	.4byte	mus_evolution_7_000
	.byte	PATT
	.4byte	mus_evolution_7_001
	.byte	GOTO
	.4byte	mus_evolution_7_B1
	.byte	FINE

	.align 2, 0
	.globl mus_evolution
mus_evolution: @ 0x0887D45C
	.byte 0x07, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_evolution  @ tone
	.4byte 0x0887CF04, 0x0887CFB6, 0x0887D068, 0x0887D100, 0x0887D1D3, 0x0887D264, 0x0887D2F7  @ parts
