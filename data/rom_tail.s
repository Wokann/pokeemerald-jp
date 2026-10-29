    @ JP retained ROM-tail spans whose semantic ownership is not yet proven.
    .section .rodata.rom_tail_first
    .incbin "baserom_jp.gba", 0xe3cc30, 0x748

    .section .rodata.rom_tail_second
    .incbin "baserom_jp.gba", 0xf00000, 0x3f7c8
