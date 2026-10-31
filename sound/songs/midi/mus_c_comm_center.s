.include "sound/MPlayDef.s"

	.section .rodata

mus_c_comm_center_1: @ 0x08872F00
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 1
	.byte	VOL, 80
	.byte	N12, En3, v076
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N24, Gn3
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Bn3
	.byte	W24
mus_c_comm_center_1_B1:
	.byte	N11, En3, v076
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N12, Gn3
	.byte	W12
	.byte	N11, Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
mus_c_comm_center_1_000:
	.byte	N11, An3, v076
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PEND
	.byte	N11
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	N12, Gn3
	.byte	W12
	.byte	N11, An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	PATT
	.4byte	mus_c_comm_center_1_B1
	.byte	PATT
	.4byte	mus_c_comm_center_1_000
	.byte	N11, Gn3, v076
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	N23, Bn3
	.byte	W24
	.byte	N11, An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	N23, Cn3
	.byte	W24
	.byte	N11, Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	N12, En3
	.byte	W12
	.byte	N11, Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	N23, Dn3
	.byte	W24
	.byte	N11, Bn2
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N44, Gn3
	.byte	W48
	.byte	N11, Cn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	N23, An3
	.byte	W24
	.byte	N11, Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N23, Bn3
	.byte	W24
	.byte	N11, An3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N23, Gn3
	.byte	W24
	.byte	N11, Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	Cn3
	.byte	W12
	.byte	Dn3
	.byte	W12
	.byte	En3
	.byte	W12
	.byte	Fn3
	.byte	W12
	.byte	GOTO
	.4byte	mus_c_comm_center_1_B1
	.byte	FINE

mus_c_comm_center_2: @ 0x08873012
	.byte	KEYSH, 0
	.byte	VOICE, 32
	.byte	VOL, 80
	.byte	W60
	.byte	N12, Gn1, v112
	.byte	W12
	.byte	An1
	.byte	W12
	.byte	Bn1
	.byte	W12
mus_c_comm_center_2_B1:
	.byte	N11, Cn2, v112
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	PEND
mus_c_comm_center_2_000:
	.byte	N11, Dn2, v112
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PEND
mus_c_comm_center_2_001:
	.byte	N11, Dn2, v112
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PEND
	.byte	En2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PATT
	.4byte	mus_c_comm_center_2_B1
	.byte	PATT
	.4byte	mus_c_comm_center_2_000
	.byte	PATT
	.4byte	mus_c_comm_center_2_001
	.byte	N11, Cn2, v112
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn1
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Fn2
	.byte	W12
mus_c_comm_center_2_002:
	.byte	N11, En2, v112
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	PEND
mus_c_comm_center_2_003:
	.byte	N11, Fn2, v112
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	An2
	.byte	W12
	.byte	PEND
mus_c_comm_center_2_004:
	.byte	N11, Dn2, v112
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	Bn1
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	PEND
	.byte	PATT
	.4byte	mus_c_comm_center_2_002
	.byte	PATT
	.4byte	mus_c_comm_center_2_002
	.byte	PATT
	.4byte	mus_c_comm_center_2_003
	.byte	PATT
	.4byte	mus_c_comm_center_2_004
	.byte	N11, En2, v112
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	Cn2
	.byte	W12
	.byte	Gn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Fn2
	.byte	W12
	.byte	En2
	.byte	W12
	.byte	Dn2
	.byte	W12
	.byte	GOTO
	.4byte	mus_c_comm_center_2_B1
	.byte	FINE

mus_c_comm_center_3: @ 0x088730F0
	.byte	KEYSH, 0
	.byte	VOICE, 48
	.byte	VOL, 80
	.byte	N12, Gn3, v092
	.byte	W12
	.byte	An3
	.byte	W12
	.byte	N24, Bn3
	.byte	W24
	.byte	N12
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N24, Dn4
	.byte	W24
mus_c_comm_center_3_B1:
	.byte	N11, Cn4, v092
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Cn4
	.byte	W12
	.byte	N23, Gn4
	.byte	W24
	.byte	Fn4
	.byte	W24
	.byte	N11, En4
	.byte	W12
	.byte	PEND
mus_c_comm_center_3_000:
	.byte	N11, Dn4, v092
	.byte	W12
	.byte	N32, Bn3
	.byte	W36
	.byte	VOICE, 1
	.byte	N11, Gn5, v100
	.byte	W12
	.byte	N12, Dn5
	.byte	W12
	.byte	N23, Dn6
	.byte	W24
	.byte	PEND
mus_c_comm_center_3_001:
	.byte	VOICE, 48
	.byte	N11, Bn3, v092
	.byte	W12
	.byte	Gn3
	.byte	W12
	.byte	Bn3
	.byte	W12
	.byte	N23, En4
	.byte	W24
	.byte	Dn4
	.byte	W24
	.byte	N11, Bn3
	.byte	W12
	.byte	PEND
	.byte	Cn4
	.byte	W12
	.byte	N32, En4
	.byte	W36
	.byte	N11, En3
	.byte	W12
	.byte	N12, Fn3
	.byte	W12
	.byte	N11, Dn3
	.byte	W12
	.byte	N12, En3
	.byte	W12
	.byte	PATT
	.4byte	mus_c_comm_center_3_B1
	.byte	PATT
	.4byte	mus_c_comm_center_3_000
	.byte	PATT
	.4byte	mus_c_comm_center_3_001
	.byte	N44, Cn4, v092
	.byte	W48
	.byte	N11, Gn3
	.byte	W12
	.byte	N12, An3
	.byte	W12
	.byte	N11, Bn3
	.byte	W12
	.byte	N12, Dn4
	.byte	W12
mus_c_comm_center_3_002:
	.byte	N44, En4, v092
	.byte	W48
	.byte	Gn4
	.byte	W48
	.byte	PEND
	.byte	N11, Fn4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N44, Dn4
	.byte	W48
	.byte	Bn3
	.byte	W48
	.byte	Dn4
	.byte	W48
mus_c_comm_center_3_003:
	.byte	N11, En4, v092
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Dn4
	.byte	W12
	.byte	N44, Cn4
	.byte	W48
	.byte	PEND
	.byte	PATT
	.4byte	mus_c_comm_center_3_002
	.byte	N11, Fn4, v092
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	Fn4
	.byte	W12
	.byte	Gn4
	.byte	W12
	.byte	N44, An4
	.byte	W48
	.byte	N23, Gn4
	.byte	W24
	.byte	N11, Fn4
	.byte	W12
	.byte	En4
	.byte	W12
	.byte	N44, Fn4
	.byte	W48
	.byte	PATT
	.4byte	mus_c_comm_center_3_003
	.byte	GOTO
	.4byte	mus_c_comm_center_3_B1
	.byte	FINE

	.align 2, 0
	.globl mus_c_comm_center
mus_c_comm_center: @ 0x088731BC
	.byte 0x03, 0x00, 0x00, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_dummy  @ tone
	.4byte 0x08872F00, 0x08873012, 0x088730F0  @ parts
