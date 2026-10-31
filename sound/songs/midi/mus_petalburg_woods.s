.include "sound/MPlayDef.s"

	.section .rodata

mus_petalburg_woods_1: @ 0x088794A8
	.byte	KEYSH, 0
	.byte	TEMPO, 65
	.byte	VOICE, 45
	.byte	VOL, 80
	.byte	PAN, 55
	.byte	N06, Dn4, v080
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Fs4
	.byte	W12
mus_petalburg_woods_1_000:
	.byte	N06, Dn5, v080
	.byte	W60
	.byte	Cs5
	.byte	W12
	.byte	PEND
	.byte	As4
	.byte	W72
mus_petalburg_woods_1_B1:
	.byte	N06, Dn3, v080
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	As4
	.byte	W36
	.byte	PEND
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_B1
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_B1
	.byte	W72
mus_petalburg_woods_1_001:
	.byte	N06, Ds3, v080
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Ds4
	.byte	W12
	.byte	Bn4
	.byte	W36
	.byte	PEND
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_001
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_001
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_001
	.byte	W72
mus_petalburg_woods_1_002:
	.byte	N06, Dn3, v080
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	As4
	.byte	W36
	.byte	PEND
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_002
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_002
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_1_002
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W36
	.byte	N06, Dn4, v080
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PATT
	.4byte	mus_petalburg_woods_1_000
	.byte	N06, As4, v080
	.byte	W72
	.byte	GOTO
	.4byte	mus_petalburg_woods_1_B1
	.byte	FINE

mus_petalburg_woods_2: @ 0x08879532
	.byte	KEYSH, 0
	.byte	W36
	.byte	VOICE, 1
	.byte	W72
mus_petalburg_woods_2_000:
	.byte	VOL, 80
	.byte	W12
	.byte	N06, Dn2, v056
	.byte	W12
	.byte	Dn2, v064
	.byte	W12
	.byte	Dn2, v072
	.byte	W12
	.byte	Dn2, v088
	.byte	W12
	.byte	Dn2, v096
	.byte	W12
	.byte	PEND
mus_petalburg_woods_2_B1:
	.byte	N36, Dn2, v116
	.byte	W36
	.byte	N06, Dn2, v112
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	TIE, Dn1, v120
	.byte	W72
	.byte	W48
	.byte	EOT
	.byte	W12
	.byte	N06, Dn1, v112
	.byte	W06
	.byte	N06
	.byte	W06
	.byte	TIE, Dn1, v120
	.byte	W72
	.byte	W48
	.byte	EOT
	.byte	W24
	.byte	N36, As1
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	TIE, Ds1, v112
	.byte	W72
	.byte	W36
	.byte	EOT
	.byte	N06, Ds2, v088
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	N44, Ds3, v088, gtp1
	.byte	W60
	.byte	N06, Dn3
	.byte	W06
	.byte	N03, Cs3
	.byte	W03
	.byte	Cn3
	.byte	W03
	.byte	TIE, Bn2
	.byte	W72
	.byte	W68
	.byte	W01
	.byte	EOT
	.byte	W03
	.byte	W60
	.byte	N06, Ds2, v112
	.byte	W12
	.byte	TIE, Ds1, v124
	.byte	W72
	.byte	W72
	.byte	EOT
mus_petalburg_woods_2_001:
	.byte	W12
	.byte	N06, Dn2, v112
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_2_001
	.byte	TIE, Dn1, v124
	.byte	W72
	.byte	W72
	.byte	EOT
	.byte	W60
	.byte	N06, Dn5, v064
	.byte	W12
	.byte	TIE
	.byte	W72
	.byte	W72
	.byte	EOT
	.byte	W72
	.byte	VOICE, 48
	.byte	VOL, 36
	.byte	MOD, 9
	.byte	TIE, Fs1, v096
	.byte	W05
	.byte	VOL, 40
	.byte	W07
	.byte	42
	.byte	W05
	.byte	46
	.byte	W07
	.byte	48
	.byte	W05
	.byte	53
	.byte	W07
	.byte	57
	.byte	W05
	.byte	60
	.byte	W07
	.byte	64
	.byte	W05
	.byte	68
	.byte	W07
	.byte	74
	.byte	W05
	.byte	77
	.byte	W07
	.byte	78
	.byte	W36
	.byte	80
	.byte	W24
	.byte	77
	.byte	W05
	.byte	76
	.byte	W07
	.byte	75
	.byte	W05
	.byte	69
	.byte	W07
	.byte	66
	.byte	W05
	.byte	61
	.byte	W07
	.byte	57
	.byte	W05
	.byte	53
	.byte	W07
	.byte	46
	.byte	W05
	.byte	38
	.byte	W07
	.byte	32
	.byte	W05
	.byte	21
	.byte	W07
	.byte	10
	.byte	W05
	.byte	1
	.byte	W07
	.byte	EOT
	.byte	VOICE, 1
	.byte	MOD, 0
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_2_000
	.byte	GOTO
	.4byte	mus_petalburg_woods_2_B1
	.byte	FINE

mus_petalburg_woods_3: @ 0x08879611
	.byte	KEYSH, 0
	.byte	VOICE, 73
	.byte	VOL, 80
	.byte	PAN, 73
	.byte	N06, Dn4, v100
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Fs4
	.byte	W12
mus_petalburg_woods_3_000:
	.byte	N44, Dn5, v100, gtp1
	.byte	W15
	.byte	MOD, 8
	.byte	W03
	.byte	VOL, 70
	.byte	W06
	.byte	54
	.byte	W06
	.byte	40
	.byte	W06
	.byte	27
	.byte	W09
	.byte	MOD, 0
	.byte	W03
	.byte	VOL, 78
	.byte	W12
	.byte	N06, Cs5
	.byte	W06
	.byte	N03, Cn5
	.byte	W03
	.byte	Bn4
	.byte	W03
	.byte	PEND
mus_petalburg_woods_3_001:
	.byte	N68, As4, v100, gtp1
	.byte	W24
	.byte	VOL, 80
	.byte	MOD, 8
	.byte	W05
	.byte	VOL, 65
	.byte	W07
	.byte	61
	.byte	W05
	.byte	51
	.byte	W07
	.byte	44
	.byte	W05
	.byte	34
	.byte	W07
	.byte	23
	.byte	W05
	.byte	3
	.byte	W04
	.byte	MOD, 0
	.byte	W03
	.byte	PEND
mus_petalburg_woods_3_B1:
	.byte	VOICE, 48
	.byte	VOL, 35
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 41
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 42
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 47
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 49
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 55
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 58
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 63
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 68
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 74
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 78
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 80
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	PEND
mus_petalburg_woods_3_002:
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 80
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 71
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 69
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 66
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 64
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 61
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 59
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	PEND
mus_petalburg_woods_3_003:
	.byte	VOL, 56
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 54
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 48
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 45
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 40
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 38
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 35
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 32
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 30
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 26
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 24
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 20
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	PEND
mus_petalburg_woods_3_004:
	.byte	VOL, 16
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 12
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 7
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W02
	.byte	VOL, 3
	.byte	W01
	.byte	N03, Dn6, v048
	.byte	W03
	.byte	As5, v040
	.byte	W03
	.byte	VOL, 1
	.byte	W48
	.byte	PEND
	.byte	W72
	.byte	W72
	.byte	35
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 41
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 42
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 47
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 49
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 55
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 58
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 63
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 68
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 74
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 78
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 80
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 80
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 71
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 69
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 66
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 64
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 61
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 59
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 56
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 54
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 48
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 45
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 40
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 38
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 35
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 32
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 30
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 26
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 24
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 20
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 16
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 12
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 7
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W02
	.byte	VOL, 3
	.byte	W01
	.byte	N03, Ds6, v048
	.byte	W03
	.byte	Gn5, v040
	.byte	W03
	.byte	VOL, 1
	.byte	W48
	.byte	VOICE, 73
	.byte	VOL, 80
	.byte	N06, Dn6, v056
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	Dn6
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	Dn6
	.byte	W36
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	Cs6
	.byte	W06
	.byte	Dn6
	.byte	W06
	.byte	Cs6
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Dn6
	.byte	W06
	.byte	Cs6
	.byte	W24
	.byte	Dn6
	.byte	W06
	.byte	Ds6
	.byte	W06
	.byte	As5
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_3_B1
	.byte	PATT
	.4byte	mus_petalburg_woods_3_002
	.byte	PATT
	.4byte	mus_petalburg_woods_3_003
	.byte	PATT
	.4byte	mus_petalburg_woods_3_004
	.byte	W36
	.byte	VOICE, 73
	.byte	VOL, 80
	.byte	N06, Dn4, v100
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Fs4
	.byte	W12
	.byte	PATT
	.4byte	mus_petalburg_woods_3_000
	.byte	PATT
	.4byte	mus_petalburg_woods_3_001
	.byte	GOTO
	.4byte	mus_petalburg_woods_3_B1
	.byte	FINE

mus_petalburg_woods_4: @ 0x0887999D
	.byte	KEYSH, 0
	.byte	W36
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	PAN, 17
	.byte	VOL, 80
	.byte	W72
	.byte	W72
mus_petalburg_woods_4_B1:
	.byte	VOICE, 80
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	4
	.byte	N72, Dn4, v060
	.byte	W06
	.byte	VOL, 65
	.byte	W06
	.byte	51
	.byte	W05
	.byte	56
	.byte	W07
	.byte	58
	.byte	MOD, 12
	.byte	W05
	.byte	VOL, 62
	.byte	W07
	.byte	65
	.byte	W05
	.byte	70
	.byte	W07
	.byte	76
	.byte	W05
	.byte	80
	.byte	W19
	.byte	MOD, 0
	.byte	TIE, Ds4, v056
	.byte	W40
	.byte	W01
	.byte	VOL, 76
	.byte	W07
	.byte	75
	.byte	MOD, 12
	.byte	W05
	.byte	VOL, 70
	.byte	W07
	.byte	69
	.byte	W05
	.byte	66
	.byte	W07
	.byte	61
	.byte	W05
	.byte	58
	.byte	W07
	.byte	54
	.byte	W05
	.byte	49
	.byte	W07
	.byte	47
	.byte	W05
	.byte	42
	.byte	W07
	.byte	37
	.byte	W05
	.byte	32
	.byte	W07
	.byte	26
	.byte	W05
	.byte	17
	.byte	W07
	.byte	8
	.byte	W05
	.byte	1
	.byte	W07
	.byte	EOT
	.byte	MOD, 0
	.byte	W72
	.byte	W72
	.byte	VOICE, 80
	.byte	VOL, 80
	.byte	W12
	.byte	N06, Bn4
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	W72
	.byte	W12
	.byte	Bn3
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
mus_petalburg_woods_4_000:
	.byte	W12
	.byte	N06, As3, v056
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_4_000
	.byte	N06, As3, v056
	.byte	W72
mus_petalburg_woods_4_001:
	.byte	W36
	.byte	N06, Dn3, v060
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	PEND
mus_petalburg_woods_4_002:
	.byte	N06, As4, v060
	.byte	W12
	.byte	Dn4, v040
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Dn4, v020
	.byte	W12
	.byte	As4
	.byte	W24
	.byte	PEND
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_4_001
	.byte	PATT
	.4byte	mus_petalburg_woods_4_002
	.byte	W72
	.byte	W36
	.byte	VOICE, 4
	.byte	N06, Dn2, v068
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Dn3, v048
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Dn3, v020
	.byte	W12
	.byte	As3
	.byte	W24
	.byte	W72
	.byte	W72
	.byte	GOTO
	.4byte	mus_petalburg_woods_4_B1
	.byte	FINE

mus_petalburg_woods_5: @ 0x08879A6E
	.byte	KEYSH, 0
	.byte	W36
	.byte	XCMD, xIECV, 10
	.byte	xIECL, 8
	.byte	PAN, 112
	.byte	VOL, 80
	.byte	W72
	.byte	W72
mus_petalburg_woods_5_B1:
	.byte	VOICE, 82
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	5
	.byte	N12, As3, v060
	.byte	W06
	.byte	VOL, 65
	.byte	W06
	.byte	VOICE, 6
	.byte	VOL, 51
	.byte	N12
	.byte	W05
	.byte	VOL, 56
	.byte	W07
	.byte	58
	.byte	MOD, 12
	.byte	N12
	.byte	W05
	.byte	VOL, 62
	.byte	W07
	.byte	65
	.byte	N12
	.byte	W05
	.byte	VOL, 70
	.byte	W07
	.byte	76
	.byte	N12
	.byte	W05
	.byte	VOL, 80
	.byte	W07
	.byte	N12
	.byte	W12
	.byte	VOICE, 5
	.byte	MOD, 0
	.byte	N12, Bn3, v056
	.byte	W12
	.byte	VOICE, 6
	.byte	N12, Bn3, v060
	.byte	W12
	.byte	N12
	.byte	W12
	.byte	N12
	.byte	W05
	.byte	VOL, 76
	.byte	W07
	.byte	75
	.byte	MOD, 12
	.byte	N12
	.byte	W05
	.byte	VOL, 70
	.byte	W07
	.byte	69
	.byte	N12
	.byte	W05
	.byte	VOL, 66
	.byte	W07
	.byte	61
	.byte	N12
	.byte	W05
	.byte	VOL, 58
	.byte	W07
	.byte	54
	.byte	N12
	.byte	W05
	.byte	VOL, 49
	.byte	W07
	.byte	47
	.byte	N12
	.byte	W05
	.byte	VOL, 42
	.byte	W07
	.byte	37
	.byte	N12
	.byte	W05
	.byte	VOL, 32
	.byte	W07
	.byte	26
	.byte	N12
	.byte	W05
	.byte	VOL, 17
	.byte	W07
	.byte	8
	.byte	N12
	.byte	W05
	.byte	VOL, 1
	.byte	W07
	.byte	MOD, 0
	.byte	W72
	.byte	W72
	.byte	VOICE, 82
	.byte	VOL, 80
	.byte	W12
	.byte	N06, Gn4, v056
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	W72
	.byte	W12
	.byte	Gn3
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
mus_petalburg_woods_5_000:
	.byte	W12
	.byte	N06, Fs3, v056
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_5_000
	.byte	N06, Fs3, v056
	.byte	W72
mus_petalburg_woods_5_001:
	.byte	W42
	.byte	N06, Dn3, v060
	.byte	W12
	.byte	Fs3
	.byte	W12
	.byte	Dn4
	.byte	W06
	.byte	PEND
mus_petalburg_woods_5_002:
	.byte	W06
	.byte	N06, As4, v060
	.byte	W12
	.byte	Dn4, v040
	.byte	W12
	.byte	As4
	.byte	W12
	.byte	Dn4, v020
	.byte	W12
	.byte	As4
	.byte	W18
	.byte	PEND
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_5_001
	.byte	PATT
	.4byte	mus_petalburg_woods_5_002
	.byte	W72
	.byte	W36
	.byte	VOICE, 5
	.byte	W06
	.byte	N06, Dn2, v068
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Dn3
	.byte	W06
	.byte	W06
	.byte	As3
	.byte	W12
	.byte	Dn3, v048
	.byte	W12
	.byte	As3
	.byte	W12
	.byte	Dn3, v020
	.byte	W12
	.byte	As3
	.byte	W18
	.byte	W72
	.byte	W72
	.byte	GOTO
	.4byte	mus_petalburg_woods_5_B1
	.byte	FINE

mus_petalburg_woods_6: @ 0x08879B68
	.byte	VOL, 80
	.byte	KEYSH, 0
	.byte	W36
	.byte	VOICE, 81
	.byte	PAN, 64
	.byte	W12
	.byte	N06, Dn2, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
mus_petalburg_woods_6_B1:
	.byte	W12
	.byte	N06, Dn3, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
mus_petalburg_woods_6_000:
	.byte	W12
	.byte	N06, Dn2, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_000
	.byte	N06, Dn2, v064
	.byte	W72
mus_petalburg_woods_6_001:
	.byte	W12
	.byte	N06, Ds2, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_001
	.byte	N06, Ds2, v064
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_001
	.byte	N06, Ds2, v064
	.byte	W72
	.byte	W12
	.byte	Ds3
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_B1
	.byte	N06, Dn3, v064
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_B1
	.byte	N06, Dn3, v064
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_000
	.byte	N06, Dn2, v064
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_000
	.byte	N06, Dn2, v064
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_000
	.byte	N06, Dn2, v064
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_6_000
	.byte	N06, Dn2, v064
	.byte	W72
	.byte	VOICE, 81
	.byte	W12
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	GOTO
	.4byte	mus_petalburg_woods_6_B1
	.byte	FINE

mus_petalburg_woods_7: @ 0x08879C0B
	.byte	KEYSH, 0
	.byte	W36
	.byte	PAN, 74
	.byte	VOL, 80
	.byte	W72
mus_petalburg_woods_7_000:
	.byte	W12
	.byte	N06, As2, v036
	.byte	W12
	.byte	As2, v040
	.byte	W12
	.byte	As2, v048
	.byte	W12
	.byte	As2, v056
	.byte	W12
	.byte	As2, v060
	.byte	W12
	.byte	PEND
mus_petalburg_woods_7_B1:
	.byte	N36, As2, v064
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N36, As1
	.byte	W36
	.byte	VOICE, 48
	.byte	PAN, 96
	.byte	N06, Dn2, v088
	.byte	W12
	.byte	As2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	N44, Dn3, v088, gtp1
	.byte	W60
	.byte	N06, Cs3
	.byte	W06
	.byte	N03, Cn3
	.byte	W03
	.byte	Bn2
	.byte	W03
	.byte	TIE, As2
	.byte	W42
	.byte	VOL, 80
	.byte	W06
	.byte	77
	.byte	W05
	.byte	74
	.byte	W07
	.byte	70
	.byte	W05
	.byte	66
	.byte	W07
	.byte	62
	.byte	W05
	.byte	55
	.byte	W07
	.byte	50
	.byte	W05
	.byte	44
	.byte	W07
	.byte	38
	.byte	W05
	.byte	30
	.byte	W07
	.byte	23
	.byte	W05
	.byte	12
	.byte	W07
	.byte	5
	.byte	W05
	.byte	1
	.byte	W16
	.byte	EOT
	.byte	W03
	.byte	VOICE, 1
	.byte	PAN, 74
	.byte	N36, Dn2, v120
	.byte	W36
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	VOL, 80
	.byte	TIE, Gn1
	.byte	W72
	.byte	W36
	.byte	EOT
	.byte	N06, Bn1, v084
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Ds2
	.byte	W12
	.byte	N44, Bn2, v084, gtp1
	.byte	W60
	.byte	N06, Bn2, v080
	.byte	W12
	.byte	TIE, Gn2, v084
	.byte	W72
	.byte	W68
	.byte	W01
	.byte	EOT
	.byte	W03
	.byte	W72
	.byte	W72
	.byte	W72
mus_petalburg_woods_7_001:
	.byte	W12
	.byte	N06, As2, v112
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	N06
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_7_001
	.byte	TIE, As1, v120
	.byte	W72
	.byte	W72
	.byte	EOT
	.byte	W60
	.byte	N06, Fs5, v064
	.byte	W12
	.byte	TIE
	.byte	W72
	.byte	W72
	.byte	EOT
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_7_000
	.byte	GOTO
	.4byte	mus_petalburg_woods_7_B1
	.byte	FINE

mus_petalburg_woods_8: @ 0x08879CCC
	.byte	KEYSH, 0
	.byte	W36
	.byte	VOICE, 127
	.byte	VOL, 75
	.byte	PAN, 64
	.byte	N11, Gs4, v040
	.byte	W60
	.byte	N11
	.byte	W12
	.byte	N11
	.byte	W72
mus_petalburg_woods_8_B1:
	.byte	N11, Gs4, v040
	.byte	W60
	.byte	N11
	.byte	W12
	.byte	PEND
	.byte	N11
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	PATT
	.4byte	mus_petalburg_woods_8_B1
	.byte	N11, Gs4, v040
	.byte	W72
	.byte	GOTO
	.4byte	mus_petalburg_woods_8_B1
	.byte	FINE

mus_petalburg_woods_9: @ 0x08879D61
	.byte	VOL, 80
	.byte	KEYSH, 0
	.byte	W36
	.byte	VOICE, 0
	.byte	W72
	.byte	W72
mus_petalburg_woods_9_B1:
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W72
	.byte	W60
	.byte	N06, Cn1, v112
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W60
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W72
	.byte	W72
	.byte	GOTO
	.4byte	mus_petalburg_woods_9_B1
	.byte	FINE

	.align 2, 0
	.globl mus_petalburg_woods
mus_petalburg_woods: @ 0x08879DA8
	.byte 0x09, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_petalburg_woods  @ tone
	.4byte 0x088794A8, 0x08879532, 0x08879611, 0x0887999D, 0x08879A6E, 0x08879B68, 0x08879C0B, 0x08879CCC, 0x08879D61  @ parts
