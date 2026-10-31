.include "sound/MPlayDef.s"

	.section .rodata

mus_contest_results_1: @ 0x088B2B38
	.byte	KEYSH, 0
	.byte	TEMPO, 64
	.byte	VOICE, 127
	.byte	LFOS, 44
	.byte	PAN, 68
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 46
	.byte	W24
mus_contest_results_1_B1:
	.byte	N02, Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	PEND
mus_contest_results_1_000:
	.byte	N02, Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W04
	.byte	Gn5, v060
	.byte	W04
	.byte	Gn5, v064
	.byte	W08
	.byte	Gn5, v112
	.byte	W08
	.byte	Gn5, v064
	.byte	W08
	.byte	N02
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_contest_results_1_B1
	.byte	PATT
	.4byte	mus_contest_results_1_000
	.byte	PATT
	.4byte	mus_contest_results_1_B1
	.byte	PATT
	.4byte	mus_contest_results_1_000
	.byte	PATT
	.4byte	mus_contest_results_1_B1
	.byte	PATT
	.4byte	mus_contest_results_1_000
	.byte	GOTO
	.4byte	mus_contest_results_1_B1
	.byte	FINE

mus_contest_results_2: @ 0x088B2BB5
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 57
	.byte	W24
mus_contest_results_2_B1:
	.byte	N20, Bn3, v112
	.byte	W24
	.byte	N04, As3
	.byte	W16
	.byte	Bn3
	.byte	W08
	.byte	N08, Cs4
	.byte	W16
	.byte	N04, En4
	.byte	W08
	.byte	N08, Bn3
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	Gs3
	.byte	W16
	.byte	N04, Ds4
	.byte	W08
	.byte	N08, Fs3
	.byte	W08
	.byte	N04, Gs3
	.byte	W08
	.byte	Fs3
	.byte	W08
	.byte	N08, En3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	Fs3
	.byte	W24
	.byte	En3
	.byte	W24
	.byte	N24, Fs3
	.byte	W24
	.byte	N08, Fn3
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	Gs3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	N12, Bn3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	As3
	.byte	W08
	.byte	Bn3
	.byte	W08
	.byte	N08, Cs4
	.byte	W24
	.byte	Bn3
	.byte	W16
	.byte	N04, As3
	.byte	W08
	.byte	N08, Fs3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	Bn3
	.byte	W24
	.byte	Cs4
	.byte	W24
	.byte	En3
	.byte	N24, En4
	.byte	W24
	.byte	N08, En3
	.byte	N08, Ds4
	.byte	W16
	.byte	Bn3
	.byte	W08
	.byte	Fs3
	.byte	N08, Cn4
	.byte	W24
	.byte	En3
	.byte	N08, Cs4
	.byte	W24
	.byte	N24, Fs3
	.byte	W24
	.byte	N08, Fn3
	.byte	W16
	.byte	Fs3
	.byte	W08
	.byte	Bn3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	GOTO
	.4byte	mus_contest_results_2_B1
	.byte	FINE

mus_contest_results_3: @ 0x088B2C3B
	.byte	KEYSH, 0
	.byte	VOICE, 38
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	PAN, 64
	.byte	VOL, 80
	.byte	BEND, 16
	.byte	N24, Bn0, v112
	.byte	W04
	.byte	BEND, 32
	.byte	W04
	.byte	46
	.byte	W04
	.byte	64
	.byte	W12
mus_contest_results_3_B1:
	.byte	BEND, 64
	.byte	N32, En1, v112
	.byte	W32
	.byte	N08, Ds1
	.byte	W08
	.byte	N04, En1
	.byte	W08
	.byte	N36
	.byte	W40
	.byte	N04
	.byte	W08
mus_contest_results_3_000:
	.byte	N32, Ds1, v112
	.byte	W32
	.byte	N08, Dn1
	.byte	W08
	.byte	N04, Cs1
	.byte	W08
	.byte	N16, Bn0
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, As0
	.byte	W08
	.byte	N04, Bn0
	.byte	W08
	.byte	PEND
mus_contest_results_3_001:
	.byte	N32, Cs1, v112
	.byte	W32
	.byte	N04, Cn1
	.byte	W08
	.byte	Cs1
	.byte	W08
	.byte	N16, Fs1
	.byte	W24
	.byte	N08
	.byte	W08
	.byte	N04, En1
	.byte	W08
	.byte	Ds1
	.byte	W08
	.byte	PEND
mus_contest_results_3_002:
	.byte	N24, Bn0, v112
	.byte	W24
	.byte	N08, As0
	.byte	W16
	.byte	N04, Bn0
	.byte	W08
	.byte	N08
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	PEND
	.byte	N12, En1
	.byte	W16
	.byte	N04
	.byte	W16
	.byte	N08, Ds1
	.byte	W08
	.byte	N04, En1
	.byte	W08
	.byte	N36
	.byte	W40
	.byte	N04
	.byte	W08
	.byte	PATT
	.4byte	mus_contest_results_3_000
	.byte	PATT
	.4byte	mus_contest_results_3_001
	.byte	PATT
	.4byte	mus_contest_results_3_002
	.byte	GOTO
	.4byte	mus_contest_results_3_B1
	.byte	FINE

mus_contest_results_4: @ 0x088B2CC9
	.byte	KEYSH, 0
	.byte	VOICE, 24
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	PAN, 66
	.byte	VOL, 50
	.byte	N24, Fs3, v112
	.byte	W24
mus_contest_results_4_B1:
	.byte	W16
	.byte	N08, Gs4, v112
	.byte	W08
	.byte	N04, As4
	.byte	W04
	.byte	N08, As4, v032
	.byte	W12
	.byte	N04, Bn4, v112
	.byte	W08
	.byte	N16, As4
	.byte	W16
	.byte	N08, As4, v032
	.byte	W08
	.byte	N24, Gs4, v112
	.byte	W24
	.byte	N48, Fs4
	.byte	W24
	.byte	VOL, 48
	.byte	MOD, 6
	.byte	W01
	.byte	VOL, 45
	.byte	W03
	.byte	43
	.byte	W01
	.byte	37
	.byte	W03
	.byte	36
	.byte	W01
	.byte	35
	.byte	W03
	.byte	28
	.byte	W01
	.byte	25
	.byte	W03
	.byte	20
	.byte	W01
	.byte	18
	.byte	W03
	.byte	16
	.byte	W01
	.byte	15
	.byte	W03
	.byte	49
	.byte	MOD, 0
	.byte	N08, Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W40
	.byte	W16
	.byte	En4, v112
	.byte	W08
	.byte	N04, Fs4
	.byte	W04
	.byte	N08, Fs4, v032
	.byte	W12
	.byte	N04, Gs4, v112
	.byte	W08
	.byte	N08, Fs4
	.byte	W16
	.byte	N32, En4
	.byte	W32
	.byte	N48, Ds4
	.byte	W24
	.byte	MOD, 7
	.byte	VOL, 48
	.byte	W01
	.byte	45
	.byte	W03
	.byte	43
	.byte	W01
	.byte	37
	.byte	W03
	.byte	36
	.byte	W01
	.byte	35
	.byte	W03
	.byte	28
	.byte	W01
	.byte	25
	.byte	W03
	.byte	20
	.byte	W01
	.byte	18
	.byte	W03
	.byte	16
	.byte	W01
	.byte	15
	.byte	W03
	.byte	MOD, 0
	.byte	VOL, 49
	.byte	N08, Fs4
	.byte	W08
	.byte	Fs4, v032
	.byte	W40
	.byte	W16
	.byte	N04, Gs4, v112
	.byte	W08
	.byte	N08, As4
	.byte	W16
	.byte	N04, Bn4
	.byte	W08
	.byte	Cs5
	.byte	W16
	.byte	N08, Bn4
	.byte	W08
	.byte	As4
	.byte	W08
	.byte	As4, v032
	.byte	W08
	.byte	N04, Bn4, v112
	.byte	W08
	.byte	W16
	.byte	As4
	.byte	W08
	.byte	N08, Bn4
	.byte	W08
	.byte	Bn4, v032
	.byte	W08
	.byte	N04, Cs5, v112
	.byte	W08
	.byte	N08, Ds5, v100
	.byte	W08
	.byte	Ds5, v032
	.byte	W08
	.byte	N04, Bn4, v096
	.byte	W04
	.byte	N08, Bn4, v032
	.byte	W28
	.byte	W16
	.byte	En5, v100
	.byte	W08
	.byte	N04, Ds5
	.byte	W04
	.byte	N08, Ds5, v032
	.byte	W12
	.byte	N04, Bn4, v112
	.byte	W08
	.byte	Cn5
	.byte	W04
	.byte	N08, Cn5, v032
	.byte	W20
	.byte	N04, Cs5, v112
	.byte	W04
	.byte	N08, Cs5, v032
	.byte	W20
	.byte	Bn4, v112
	.byte	W08
	.byte	Bn4, v032
	.byte	W88
	.byte	GOTO
	.4byte	mus_contest_results_4_B1
	.byte	FINE

mus_contest_results_5: @ 0x088B2DB7
	.byte	KEYSH, 0
	.byte	VOICE, 80
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 2
	.byte	VOL, 46
	.byte	W24
mus_contest_results_5_B1:
	.byte	N20, En3, v112
	.byte	W24
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08
	.byte	W24
	.byte	N08
	.byte	W24
mus_contest_results_5_000:
	.byte	N08, As2, v112
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PEND
mus_contest_results_5_001:
	.byte	N08, Gs2, v112
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	As2
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PEND
mus_contest_results_5_002:
	.byte	N24, An2, v112
	.byte	W24
	.byte	N08, Gs2
	.byte	W16
	.byte	An2
	.byte	W08
	.byte	Bn2
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PEND
	.byte	N12, En3
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PATT
	.4byte	mus_contest_results_5_000
	.byte	PATT
	.4byte	mus_contest_results_5_001
	.byte	PATT
	.4byte	mus_contest_results_5_002
	.byte	GOTO
	.4byte	mus_contest_results_5_B1
	.byte	FINE

mus_contest_results_6: @ 0x088B2E1B
	.byte	KEYSH, 0
	.byte	VOICE, 81
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 127
	.byte	VOL, 45
	.byte	W24
mus_contest_results_6_B1:
	.byte	N20, Gs3, v112
	.byte	W24
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08, As3
	.byte	W24
	.byte	Gs3
	.byte	W24
mus_contest_results_6_000:
	.byte	N08, Cs3, v112
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	Ds3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PEND
mus_contest_results_6_001:
	.byte	N08, Bn2, v112
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	Cs3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PEND
mus_contest_results_6_002:
	.byte	N24, Cs3, v112
	.byte	W24
	.byte	N08
	.byte	W16
	.byte	N08
	.byte	W08
	.byte	Ds3
	.byte	W24
	.byte	N08
	.byte	W24
	.byte	PEND
	.byte	W16
	.byte	N04, Gs3
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	N08, As3
	.byte	W24
	.byte	Gs3
	.byte	W24
	.byte	PATT
	.4byte	mus_contest_results_6_000
	.byte	PATT
	.4byte	mus_contest_results_6_001
	.byte	PATT
	.4byte	mus_contest_results_6_002
	.byte	GOTO
	.4byte	mus_contest_results_6_B1
	.byte	FINE

mus_contest_results_7: @ 0x088B2E7F
	.byte	KEYSH, 0
	.byte	VOICE, 0
	.byte	VOL, 70
	.byte	PAN, 64
	.byte	N04, Dn1, v112
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	Cn1
	.byte	W08
mus_contest_results_7_B1:
	.byte	N04, Cn1, v112
	.byte	W24
	.byte	Dn1
	.byte	W16
	.byte	Cn1, v084
	.byte	W08
	.byte	Cn1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Dn1
	.byte	W24
	.byte	PEND
mus_contest_results_7_000:
	.byte	N04, Cn1, v112
	.byte	W24
	.byte	Dn1
	.byte	W16
	.byte	Cn1, v084
	.byte	W08
	.byte	Cn1, v112
	.byte	W08
	.byte	Dn1, v088
	.byte	W08
	.byte	Cn1, v112
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	Dn1
	.byte	W08
	.byte	PEND
	.byte	PATT
	.4byte	mus_contest_results_7_B1
	.byte	N04, Cn1, v112
	.byte	W24
	.byte	Dn1
	.byte	W16
	.byte	Cn1, v084
	.byte	W08
	.byte	Cn1, v112
	.byte	W08
	.byte	Dn1
	.byte	W08
	.byte	Cn1
	.byte	W08
	.byte	N04
	.byte	W16
	.byte	Dn1
	.byte	W08
	.byte	PATT
	.4byte	mus_contest_results_7_B1
	.byte	PATT
	.4byte	mus_contest_results_7_000
	.byte	PATT
	.4byte	mus_contest_results_7_B1
	.byte	N04, Cn1, v112
	.byte	W24
	.byte	Dn1
	.byte	W16
	.byte	Cn1, v084
	.byte	W08
	.byte	Cn1, v112
	.byte	W16
	.byte	N04
	.byte	W08
	.byte	Dn1
	.byte	W08
	.byte	Cn1, v088
	.byte	W08
	.byte	N04
	.byte	W08
	.byte	GOTO
	.4byte	mus_contest_results_7_B1
	.byte	FINE

mus_contest_results_8: @ 0x088B2EFA
	.byte	KEYSH, 0
	.byte	VOICE, 82
	.byte	LFOS, 44
	.byte	XCMD, xIECV, 18
	.byte	xIECV, 16
	.byte	BENDR, 12
	.byte	PAN, 64
	.byte	VOL, 34
	.byte	W24
mus_contest_results_8_B1:
	.byte	W16
	.byte	N08, Gs4, v112
	.byte	W08
	.byte	N04, As4
	.byte	W16
	.byte	Bn4
	.byte	W08
	.byte	N16, As4
	.byte	W24
	.byte	N24, Gs4
	.byte	W24
	.byte	N48, Fs4
	.byte	W48
	.byte	N08, Bn4
	.byte	W48
	.byte	W16
	.byte	En4
	.byte	W08
	.byte	N04, Fs4
	.byte	W16
	.byte	Gs4
	.byte	W08
	.byte	N08, Fs4
	.byte	W16
	.byte	N32, En4
	.byte	W32
	.byte	N48, Ds4
	.byte	W48
	.byte	N08, Fs4
	.byte	W16
	.byte	BEND, 65
	.byte	W32
	.byte	W16
	.byte	N04, Gs4
	.byte	W08
	.byte	N08, As4
	.byte	W16
	.byte	N04, Bn4
	.byte	W08
	.byte	Cs5
	.byte	W16
	.byte	N08, Bn4
	.byte	W08
	.byte	As4
	.byte	W16
	.byte	N04, Bn4
	.byte	W08
	.byte	W16
	.byte	As4
	.byte	W08
	.byte	N08, Bn4
	.byte	W16
	.byte	N04, Cs5
	.byte	W08
	.byte	N08, Ds5
	.byte	W16
	.byte	N04, Bn4
	.byte	W32
	.byte	W16
	.byte	N08, En5
	.byte	W08
	.byte	N04, Ds5
	.byte	W16
	.byte	Bn4
	.byte	W08
	.byte	Cn5
	.byte	W24
	.byte	Cs5
	.byte	W24
	.byte	N08, Bn4
	.byte	W96
	.byte	GOTO
	.4byte	mus_contest_results_8_B1
	.byte	FINE

	.align 2, 0
	.globl mus_contest_results
mus_contest_results: @ 0x088B2F74
	.byte 0x08, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_contest_results  @ tone
	.4byte 0x088B2B38, 0x088B2BB5, 0x088B2C3B, 0x088B2CC9, 0x088B2DB7, 0x088B2E1B, 0x088B2E7F, 0x088B2EFA  @ parts
