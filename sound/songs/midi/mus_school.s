.include "sound/MPlayDef.s"

	.section .rodata

mus_school_1: @ 0x088ABF0C
	.byte	KEYSH, 0
mus_school_1_B1:
	.byte	TEMPO, 58
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	VOL, 87
	.byte	PAN, 68
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	VOL, 96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W96
	.byte	W84
	.byte	N06, En3, v064
	.byte	W12
	.byte	W60
	.byte	Gn3
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	W12
	.byte	An3
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N18, En3
	.byte	W24
	.byte	GOTO
	.4byte	mus_school_1_B1
	.byte	FINE

mus_school_2: @ 0x088ABF47
	.byte	VOL, 100
	.byte	KEYSH, 0
mus_school_2_B1:
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	W96
	.byte	W84
	.byte	N06, Fs4, v064
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	An4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	N24, An4
	.byte	W24
	.byte	N06, Dn5
	.byte	W12
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	N24, Gn4
	.byte	W24
	.byte	N06, Cs5
	.byte	W12
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Gn4
	.byte	W24
	.byte	Bn3
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cs4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	An4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	Bn4
	.byte	W03
	.byte	N06, An4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W06
	.byte	N24, An4
	.byte	W24
	.byte	N06, Dn5
	.byte	W12
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	Gn4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	An4
	.byte	W03
	.byte	N06, Gn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W06
	.byte	N24, Gn4
	.byte	W24
	.byte	N06, Cs5
	.byte	W12
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W12
	.byte	N06
	.byte	W12
	.byte	N03
	.byte	W03
	.byte	Gn4
	.byte	W03
	.byte	N06, Fs4
	.byte	W06
	.byte	Dn4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	Fs4
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	N03, Cs5
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	N06, Bn4
	.byte	W06
	.byte	Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	En5
	.byte	W24
	.byte	W12
	.byte	N12, Bn4
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	An4
	.byte	W24
	.byte	Bn4
	.byte	W12
	.byte	En4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	N48, Cs5
	.byte	W36
	.byte	N06, En3
	.byte	W12
	.byte	W12
	.byte	N12, Bn4
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	Gn3
	.byte	N06, Bn4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	Gn3
	.byte	N06, Dn5
	.byte	W12
	.byte	Cs5
	.byte	W24
	.byte	Bn4
	.byte	W12
	.byte	N03, Cs5
	.byte	W03
	.byte	Dn5
	.byte	W03
	.byte	N06, Bn4
	.byte	W06
	.byte	N48, An4
	.byte	W48
	.byte	W12
	.byte	N12, Bn4
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	N03, Bn4
	.byte	W03
	.byte	Cs5
	.byte	W03
	.byte	N06, Bn4
	.byte	W06
	.byte	An4
	.byte	W12
	.byte	Gs4
	.byte	W12
	.byte	An4
	.byte	W06
	.byte	En4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	N48, En5
	.byte	W48
	.byte	W12
	.byte	N12, Bn4
	.byte	W12
	.byte	N06, Cs5
	.byte	W12
	.byte	Dn5
	.byte	W12
	.byte	En5
	.byte	W12
	.byte	N03, Dn5
	.byte	W03
	.byte	En5
	.byte	W03
	.byte	N06, Dn5
	.byte	W06
	.byte	Cs5
	.byte	W12
	.byte	Bn4
	.byte	W12
	.byte	Cs5
	.byte	W12
	.byte	An4
	.byte	W12
	.byte	N06
	.byte	W06
	.byte	Gs4
	.byte	W06
	.byte	An4
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Bn4
	.byte	W06
	.byte	Cs5
	.byte	W06
	.byte	Dn5
	.byte	W06
	.byte	N18, En5
	.byte	W24
	.byte	GOTO
	.4byte	mus_school_2_B1
	.byte	FINE

mus_school_3: @ 0x088AC0A9
	.byte	VOL, 100
	.byte	KEYSH, 0
mus_school_3_B1:
	.byte	VOICE, 1
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	LFOS, 44
	.byte	N06, Dn2, v064
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An2
	.byte	W12
mus_school_3_000:
	.byte	N06, Dn2, v064
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_school_3_000
mus_school_3_001:
	.byte	N06, En2, v064
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PEND
mus_school_3_002:
	.byte	N06, Bn1, v064
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	As1
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gs1
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	PEND
mus_school_3_003:
	.byte	N06, Gn1, v064
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Bn2
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Cs3
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_school_3_000
	.byte	PATT
	.4byte	mus_school_3_001
	.byte	PATT
	.4byte	mus_school_3_002
	.byte	PATT
	.4byte	mus_school_3_003
mus_school_3_004:
	.byte	N06, Gn2, v064
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	PEND
mus_school_3_005:
	.byte	N06, An2, v064
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	PEND
mus_school_3_006:
	.byte	N06, Gn2, v064
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Fs2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Gs2
	.byte	W12
	.byte	PEND
	.byte	An2
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	PATT
	.4byte	mus_school_3_004
	.byte	PATT
	.4byte	mus_school_3_005
	.byte	PATT
	.4byte	mus_school_3_006
	.byte	N06, An2, v064
	.byte	W24
	.byte	En2
	.byte	W24
	.byte	An2
	.byte	W24
	.byte	N12, An1
	.byte	W12
	.byte	Cs2
	.byte	W12
	.byte	GOTO
	.4byte	mus_school_3_B1
	.byte	FINE

mus_school_4: @ 0x088AC199
	.byte	VOL, 100
	.byte	KEYSH, 0
mus_school_4_B1:
	.byte	VOICE, 1
	.byte	LFOS, 44
	.byte	BENDR, 12
	.byte	W12
	.byte	N06, Fs3, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
mus_school_4_000:
	.byte	W12
	.byte	N06, Fs3, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_school_4_000
mus_school_4_001:
	.byte	W12
	.byte	N06, Gn3, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_school_4_000
mus_school_4_002:
	.byte	W12
	.byte	N06, Gn3, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	An3
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_school_4_000
	.byte	PATT
	.4byte	mus_school_4_001
	.byte	PATT
	.4byte	mus_school_4_000
	.byte	PATT
	.4byte	mus_school_4_002
mus_school_4_003:
	.byte	W12
	.byte	N06, Dn4, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
mus_school_4_004:
	.byte	W12
	.byte	N06, Cs4, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
mus_school_4_005:
	.byte	W12
	.byte	N06, Bn3, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_school_4_004
	.byte	PATT
	.4byte	mus_school_4_003
	.byte	PATT
	.4byte	mus_school_4_004
	.byte	PATT
	.4byte	mus_school_4_005
	.byte	W12
	.byte	N06, Cs4, v064
	.byte	W24
	.byte	N06
	.byte	W24
	.byte	N06
	.byte	W12
	.byte	N18, An3
	.byte	W24
	.byte	GOTO
	.4byte	mus_school_4_B1
	.byte	FINE

	.align 2, 0
	.globl mus_school
mus_school: @ 0x088AC23C
	.byte 0x04, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_school  @ tone
	.4byte 0x088ABF0C, 0x088ABF47, 0x088AC0A9, 0x088AC199  @ parts
