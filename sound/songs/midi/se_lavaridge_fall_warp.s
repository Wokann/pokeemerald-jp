.include "sound/MPlayDef.s"

	.section .rodata

se_lavaridge_fall_warp_1: @ 0x08868B68
	.byte	KEYSH, 0
	.byte	TEMPO, 60
	.byte	VOICE, 126
	.byte	VOL, 127
	.byte	N08, An2, v112
	.byte	W03
	.byte	W03
	.byte	W02
	.byte	N01, Gs2
	.byte	W01
	.byte	W01
	.byte	N08, An2, v096
	.byte	W02
	.byte	W03
	.byte	W03
	.byte	W01
	.byte	N01, Gs2, v092
	.byte	W01
	.byte	N08, An2, v080
	.byte	W01
	.byte	W03
	.byte	W03
	.byte	W02
	.byte	N01, Gs2, v076
	.byte	W01
	.byte	N08, An2, v064
	.byte	W03
	.byte	W03
	.byte	W03
	.byte	N01, Gs2, v060
	.byte	W02
	.byte	N09, An2, v048
	.byte	W01
	.byte	W03
	.byte	W03
	.byte	W02
	.byte	N01, Gs2, v040
	.byte	W01
	.byte	W03
	.byte	FINE

	.align 2, 0
	.globl se_lavaridge_fall_warp
se_lavaridge_fall_warp: @ 0x08868BA8
	.byte 0x01, 0x00, 0x04, 0xB2  @ trackCount, blockCount, priority, reverb
	.4byte voicegroup_rs_sfx_1  @ tone
	.4byte se_lavaridge_fall_warp_1  @ parts
