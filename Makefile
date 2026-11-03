AS := tools/binutils/bin/arm-none-eabi-as
LD := tools/binutils/bin/arm-none-eabi-ld
OBJCOPY := tools/binutils/bin/arm-none-eabi-objcopy
SHA1SUM := sha1sum -c
TOOLS_DIR := tools
BIN2C := $(TOOLS_DIR)/bin2c/bin2c
GBAFIX := $(TOOLS_DIR)/gbafix/gbafix
GFX := $(TOOLS_DIR)/gbagfx/gbagfx
JSONPROC := $(TOOLS_DIR)/jsonproc/jsonproc
MAPJSON := $(TOOLS_DIR)/mapjson/mapjson
MID := $(TOOLS_DIR)/mid2agb/mid2agb
PREPROC := $(TOOLS_DIR)/preproc/preproc
RAMSCRGEN := $(TOOLS_DIR)/ramscrgen/ramscrgen
RSFONT := $(TOOLS_DIR)/rsfont/rsfont
SCANINC := $(TOOLS_DIR)/scaninc/scaninc
WAV2AGB := $(TOOLS_DIR)/wav2agb/wav2agb
AIF2PCM := $(TOOLS_DIR)/aif2pcm/aif2pcm
CPP := cpp
CC := tools/agbcc/bin/agbcc
CPPFLAGS := -iquote include -Wno-trigraphs \
	-I tools/agbcc/include -I tools/agbcc \
	-nostdinc -undef -std=gnu89
SHELL := /bin/bash

# Compile with `make NONMATCHING=1` to use the readable C implementations
# instead of the byte-exact inline-asm versions (see include/config.h).
# Default (no NONMATCHING) keeps the ROM byte-identical to baserom_jp.gba.
ifdef NONMATCHING
CPPFLAGS += -DNONMATCHING
endif

ASFLAGS := -mcpu=arm7tdmi
CFLAGS := -mthumb-interwork -O2 -fhex-asm

# The per-file CFLAGS rules below would otherwise become the default goal;
# keep `make` (no target) building the ROM like the US pokeemerald Makefile.
.DEFAULT_GOAL := all

# Build host tools through the same dedicated makefile chain as pokeemerald.
include make_tools.mk

# Build flavor.  Keep the current decompilation build under
# build/pokeemerald-jp/; alternate builds (e.g. BUILD_NAME=pokeemerald-jp-rev10)
# get their own subdirectory under build/, like pokefirered's BUILD_NAME.
BUILD_NAME ?= pokeemerald-jp
OBJ_DIR := build/$(BUILD_NAME)
JP_GRAPHICS_GFX_ROOT := $(OBJ_DIR)/incgfx/

JP_BERRY_BLENDER_CACHE_TARGETS := $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/unused.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.8bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.8bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer_map.bin.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/misc.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/arrow.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/arrow_old.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/score_symbols.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/particles.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/countdown_numbers.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/start.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/arrow.png.4bpp
$(foreach target,$(JP_BERRY_BLENDER_CACHE_TARGETS),$(eval $(target) := defined))

JP_EVOLUTION_SCENE_ASSETS := $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_1.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg.png.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_inner.bin.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_outer.bin.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_anim_intro.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_2.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_3.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_4.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_anim.pal.gbapal
JP_EVOLUTION_SCENE_INTERMEDIATES := $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg.png.4bpp
JP_EVOLUTION_SPARKLE_ASSETS := $(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.4bpp.lz
JP_EVOLUTION_SPARKLE_INTERMEDIATES := $(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.4bpp
$(foreach target,$(JP_EVOLUTION_SCENE_ASSETS) $(JP_EVOLUTION_SCENE_INTERMEDIATES) $(JP_EVOLUTION_SPARKLE_ASSETS) $(JP_EVOLUTION_SPARKLE_INTERMEDIATES),$(eval $(target) := defined))

JP_TRADE_CACHE_TARGETS := $(JP_GRAPHICS_GFX_ROOT)graphics/trade/text.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/pokeball.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/pokeball.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/pokeball_symbol.png.8bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/unused1.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/unused2.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal_none.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon_glow.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon_shadow.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/cable_end.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba_screen.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba_affine.png.8bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/crossing_highlight_wireless.bin.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal_send.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal_receive.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.png.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.bin.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon_shadow.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba_pal2.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/menu.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/cursor.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/menu.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/trade/cursor.png.4bpp
$(foreach target,$(JP_TRADE_CACHE_TARGETS),$(eval $(target) := defined))


JP_SLOT_MACHINE_CACHE_TARGETS := $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_pikachu.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_machine.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/1.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_pikachu.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/shadow.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_machine.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/smoke.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_explosion/0.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/1.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/2.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/3.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/4.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/5.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/6.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/7.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/0.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/1.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/2.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/3.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/4.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/5.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/6.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/7.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/8.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/9.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/bolt.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/duck.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/smoke.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/0.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/1.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/2.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/3.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/4.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/5.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/large_bolt/0.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/large_bolt/1.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_explosion/0.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_explosion/1.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/shadow.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pika_aura.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_number_gap.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/flashing_lights_inside.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/flashing_lights_middle.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/flashing_lights_outside.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pokeball_shining_0.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pokeball_shining_1.pal.gbapal \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pokeball_shining_2.pal.gbapal
$(foreach target,$(JP_SLOT_MACHINE_CACHE_TARGETS),$(eval $(target) := defined))

JP_SLOT_MACHINE_COMPOSITE_TARGET := $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp.lz
$(eval $(JP_SLOT_MACHINE_COMPOSITE_TARGET) := defined)

JP_BATTLE_INTERFACE_COMPOSITE_TARGETS := $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.gbapal.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/battle_bar.4bpp.lz
$(foreach target,$(JP_BATTLE_INTERFACE_COMPOSITE_TARGETS),$(eval $(target) := defined))

JP_BATTLE_TRANSITION_COMPOSITE_TARGETS := $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_1.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_2.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_3.4bpp.lz \
    $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_4.4bpp.lz
$(foreach target,$(JP_BATTLE_TRANSITION_COMPOSITE_TARGETS),$(eval $(target) := defined))

# JP keeps the US option-label sequence compressed in the build tree.
JP_POKENAV_OPTIONS_NAMES := hoenn_map condition match_call ribbons switch_off party search cool beauty cute smart tough cancel
JP_POKENAV_OPTIONS_DIR := $(JP_GRAPHICS_GFX_ROOT)graphics/pokenav/options
JP_POKENAV_OPTIONS_TILES := $(addprefix $(JP_POKENAV_OPTIONS_DIR)/,$(addsuffix .4bpp,$(JP_POKENAV_OPTIONS_NAMES)))
JP_POKENAV_OPTIONS_GFX := $(JP_POKENAV_OPTIONS_DIR)/options.4bpp.lz
# The explicit composite rule replaces scaninc's single-input fallback.
$(JP_POKENAV_OPTIONS_GFX) := defined

# Storage wallpaper tiles are composed from their US-style PNG parts.
JP_STORAGE_WALLPAPER_NAMES := forest city desert savanna crag \
	volcano snow cave beach seafloor \
	river sky polkadot pokecenter machine \
	plain zigzagoon screen horizontal diagonal \
	block ribbon pokecenter2 frame blank \
	circles azumarill pikachu legendary dusclops \
	ludicolo whiscash
JP_STORAGE_WALLPAPER_DIR := $(JP_GRAPHICS_GFX_ROOT)graphics/pokemon_storage/wallpapers
JP_STORAGE_WALLPAPER_GFX := $(addprefix $(JP_STORAGE_WALLPAPER_DIR)/,$(addsuffix /tiles.4bpp.lz,$(JP_STORAGE_WALLPAPER_NAMES)))
JP_STORAGE_WALLPAPER_PART_NAMES := azumarill/bg.4bpp beach/bg.4bpp beach/frame.4bpp blank/bg.4bpp block/bg.4bpp \
	cave/bg.4bpp cave/frame.4bpp circles/bg.4bpp city/bg.4bpp city/frame.4bpp \
	crag/bg.4bpp crag/frame.4bpp desert/bg.4bpp desert/frame.4bpp diagonal/bg.4bpp \
	dusclops/bg.4bpp forest/bg.4bpp forest/frame.4bpp frame/bg.4bpp friends_frame1.4bpp \
	friends_frame2.4bpp horizontal/bg.4bpp legendary/bg.4bpp ludicolo/bg.4bpp machine/bg.4bpp \
	machine/frame.4bpp pikachu/bg.4bpp plain/bg.4bpp plain/frame.4bpp pokecenter/bg.4bpp \
	pokecenter/frame.4bpp pokecenter2/bg.4bpp polkadot/bg.4bpp polkadot/frame.4bpp ribbon/bg.4bpp \
	river/bg.4bpp river/frame.4bpp savanna/bg.4bpp savanna/frame.4bpp screen/bg.4bpp \
	seafloor/bg.4bpp seafloor/frame.4bpp sky/bg.4bpp sky/frame.4bpp snow/bg.4bpp \
	snow/frame.4bpp volcano/bg.4bpp volcano/frame.4bpp whiscash/bg.4bpp zigzagoon/bg.4bpp
JP_STORAGE_WALLPAPER_PARTS := $(addprefix $(JP_STORAGE_WALLPAPER_DIR)/,$(JP_STORAGE_WALLPAPER_PART_NAMES))
$(foreach storage_gfx,$(JP_STORAGE_WALLPAPER_GFX),$(eval $(storage_gfx) := defined))

# Type icons retain the US label and palette composition order.
JP_MOVE_TYPES_DIR := $(JP_GRAPHICS_GFX_ROOT)graphics/types
JP_MOVE_TYPES_DATA := $(JP_MOVE_TYPES_DIR)/move_types.4bpp.lz $(JP_MOVE_TYPES_DIR)/move_types.gbapal.lz
$(foreach move_types_asset,$(JP_MOVE_TYPES_DATA),$(eval $(move_types_asset) := defined))

# The Rayquaza tail uses the same generated source fix as US.
JP_RAYQUAZA_SCENE_DIR := $(JP_GRAPHICS_GFX_ROOT)graphics/rayquaza_scene
JP_RAYQUAZA_SCENE_DATA := $(addprefix $(JP_RAYQUAZA_SCENE_DIR)/,scene_3/rayquaza_tail_fix.4bpp scene_3/rayquaza_tail_fix.4bpp.lz)
$(foreach ray_scene_asset,$(JP_RAYQUAZA_SCENE_DATA),$(eval $(ray_scene_asset) := defined))

ASFILE := $(wildcard asm/*.s)
AS_OBJS := $(patsubst asm/%.s,$(OBJ_DIR)/asm/%.o,$(ASFILE))
# Assembly files that live under src/ like US pokeemerald
# (rom_header.s, crt0.s, libgcnmultiboot.s, m4a_1.s).
C_ASM_SRCS := $(wildcard src/rom_header.s src/crt0.s src/libgcnmultiboot.s src/m4a_1.s)
C_ASM_OBJS := $(patsubst src/%.s,$(OBJ_DIR)/src/%.o,$(C_ASM_SRCS))
C_ASM_PREPROC_OBJS := $(OBJ_DIR)/src/rom_header.o $(OBJ_DIR)/src/crt0.o
# Modules fully converted and wired into the build.  Add a module here
# once every function in its asm file has been converted to C (or the
# asm file has been split so the C functions fill a contiguous ROM
# range), then remove the asm object from ld_script_jp.txt.
# US sources copied for reference but not yet ported to JP: their functions
# still live in asm/, so exclude them from the build until converted.
UNPORTED_SRCS :=
C_SRCS := $(filter-out $(UNPORTED_SRCS),$(wildcard src/*.c src/*/*.c src/*/*/*.c))
C_BUILDDIR := $(OBJ_DIR)/src
C_OBJECTS := $(patsubst src/%.c,$(C_BUILDDIR)/%.o,$(C_SRCS))
C_OBJECTS := $(filter-out $(C_BUILDDIR)/libisagbprn.o,$(C_OBJECTS))
C_OBJECTS += $(C_BUILDDIR)/libisagbprn_a.o $(C_BUILDDIR)/libisagbprn_putc.o $(C_BUILDDIR)/libisagbprn_b.o
C_OBJECTS += $(C_BUILDDIR)/field_player_avatar_tail.o
C_OBJECTS += $(C_BUILDDIR)/pokenav_conditions_gfx_tail.o

C_DEPFILES := $(C_OBJECTS:.o=.d)
C_SDK_HEADERS := $(wildcard tools/agbcc/include/*.h tools/agbcc/include/*/*.h)
C_DEFAULT_CPP_OBJECTS := $(filter-out $(C_BUILDDIR)/libc/%,$(C_OBJECTS))

$(C_OBJECTS): Makefile
# Track the compiler's public headers as well as the project include graph.
$(C_DEFAULT_CPP_OBJECTS): $(C_SDK_HEADERS)

# Generate world and facility encounters and slot constants from the shared JSON.
JP_GENERATED_WILD_ENCOUNTER_HEADERS := src/data/wild_encounters.h include/constants/wild_encounter.h

src/data/wild_encounters.h: src/data/wild_encounters.json src/data/wild_encounters.json.txt | tools
	$(JSONPROC) $^ $@

include/constants/wild_encounter.h: src/data/wild_encounters.json src/data/wild_encounters.constants.json.txt | tools
	$(JSONPROC) $^ $@

$(C_BUILDDIR)/wild_encounter.o $(C_BUILDDIR)/wild_encounter.d: $(JP_GENERATED_WILD_ENCOUNTER_HEADERS)
# Dependency scanners must be able to open the generated public constants.
$(C_OBJECTS:.o=.d): | include/constants/wild_encounter.h

JP_GENERATED_HEAL_LOCATION_HEADERS := src/data/heal_locations.h include/constants/heal_locations.h

src/data/heal_locations.h: src/data/heal_locations.json src/data/heal_locations.json.txt | tools
	$(JSONPROC) $^ $@

include/constants/heal_locations.h: src/data/heal_locations.json src/data/heal_locations.constants.json.txt | tools
	$(JSONPROC) $^ $@

$(C_BUILDDIR)/heal_location.o: $(JP_GENERATED_HEAL_LOCATION_HEADERS)
$(C_BUILDDIR)/post_battle_event_funcs.o: include/constants/heal_locations.h
$(OBJ_DIR)/data/event_scripts.o $(OBJ_DIR)/data/event_scripts.d: include/constants/heal_locations.h

JP_GENERATED_REGION_MAP_HEADERS := src/data/region_map/region_map_entries.h include/constants/region_map_sections.h
src/data/region_map/region_map_entries.h: src/data/region_map/region_map_sections.json src/data/region_map/region_map_sections.json.txt | tools
	$(JSONPROC) $^ $@

include/constants/region_map_sections.h: src/data/region_map/region_map_sections.json src/data/region_map/region_map_sections.constants.json.txt | tools
	$(JSONPROC) $^ $@

$(C_BUILDDIR)/region_map.d: src/region_map.c Makefile $(JP_GENERATED_REGION_MAP_HEADERS) include/constants/heal_locations.h | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/region_map.d

$(C_BUILDDIR)/region_map.o: src/region_map.c Makefile $(JP_GENERATED_REGION_MAP_HEADERS) include/constants/heal_locations.h charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/region_map.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/region_map.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/region_map.gen.s

$(OBJ_DIR)/data/event_scripts.d: include/constants/region_map_sections.h

$(OBJ_DIR)/data/event_scripts.o: include/constants/region_map_sections.h

$(C_BUILDDIR)/image_processing_effects.o: src/image_processing_effects.c src/data/pointillism_points.h

$(C_BUILDDIR)/decoration.d: src/decoration.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/decoration.d

$(C_BUILDDIR)/decoration.o: src/decoration.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/decoration.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/decoration.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/decoration.gen.s


# Maps already migrated to the canonical map.json event-data structure.
# Layout metadata and every map header/connection now share their local JSON
# source of truth; this list only controls the remaining event-data migration.
JP_STRUCTURED_MAPS := Route101 Route102 Route103 Route104 Route104_MrBrineysHouse Route104_PrettyPetalFlowerShop Route105 Route106 Route107 Route108 Route109 Route111_WinstrateFamilysHouse Route111_OldLadysRestStop Route112_CableCarStation MtChimney_CableCarStation Route114_FossilManiacsHouse Route114_FossilManiacsTunnel Route114_LanettesHouse Route116_TunnelersRestHouse Route117_PokemonDayCare Route121_SafariZoneEntrance MeteorFalls_1F_1R MeteorFalls_1F_2R MeteorFalls_B1F_1R MeteorFalls_B1F_2R RusturfTunnel Underwater_SootopolisCity DesertRuins GraniteCave_1F GraniteCave_B1F GraniteCave_B2F GraniteCave_StevensRoom PetalburgWoods MtChimney JaggedPass FieryPath MtPyre_1F MtPyre_2F MtPyre_3F MtPyre_4F MtPyre_5F MtPyre_6F MtPyre_Exterior MtPyre_Summit AquaHideout_1F AquaHideout_B1F AquaHideout_B2F Underwater_SeafloorCavern SeafloorCavern_Entrance SeafloorCavern_Room1 SeafloorCavern_Room2 SeafloorCavern_Room3 SeafloorCavern_Room4 SeafloorCavern_Room5 SeafloorCavern_Room6 SeafloorCavern_Room7 SeafloorCavern_Room8 SeafloorCavern_Room9 CaveOfOrigin_Entrance CaveOfOrigin_B1F VictoryRoad_1F VictoryRoad_B1F VictoryRoad_B2F Route123 Route124 Route125 Route126 Route127 Route128 Route129 Route130 Route131 Route132 Route133 Route134 \
	Underwater_Route105 Underwater_Route124 Underwater_Route125 Underwater_Route126 \
	Underwater_Route127 Underwater_Route128 Underwater_Route129 Underwater_Route134 \
	LittlerootTown_BrendansHouse_1F LittlerootTown_BrendansHouse_2F \
	LittlerootTown_MaysHouse_1F LittlerootTown_MaysHouse_2F \
	LittlerootTown_ProfessorBirchsLab \
	OldaleTown OldaleTown_House1 OldaleTown_House2 OldaleTown_Mart \
	OldaleTown_PokemonCenter_1F \
	OldaleTown_PokemonCenter_2F \
	DewfordTown \
	DewfordTown_PokemonCenter_1F \
	DewfordTown_PokemonCenter_2F \
	DewfordTown_Gym \
	DewfordTown_Hall \
	DewfordTown_House1 \
	DewfordTown_House2 \
	LavaridgeTown \
	LavaridgeTown_HerbShop \
	LavaridgeTown_Gym_1F \
	LavaridgeTown_Gym_B1F \
	LavaridgeTown_House \
	LavaridgeTown_Mart \
	LavaridgeTown_PokemonCenter_1F \
	LavaridgeTown_PokemonCenter_2F \
	FallarborTown \
	FallarborTown_Mart \
	FallarborTown_BattleTentLobby \
	FallarborTown_BattleTentCorridor \
	FallarborTown_BattleTentBattleRoom \
	FallarborTown_PokemonCenter_1F \
	FallarborTown_PokemonCenter_2F \
	FallarborTown_CozmosHouse \
	FallarborTown_MoveRelearnersHouse \
	VerdanturfTown \
	VerdanturfTown_BattleTentLobby \
	VerdanturfTown_BattleTentCorridor \
	VerdanturfTown_BattleTentBattleRoom \
	VerdanturfTown_Mart \
	VerdanturfTown_PokemonCenter_1F \
	VerdanturfTown_PokemonCenter_2F \
	VerdanturfTown_WandasHouse \
	VerdanturfTown_FriendshipRatersHouse \
	VerdanturfTown_House \
	PacifidlogTown \
	PacifidlogTown_PokemonCenter_1F \
	PacifidlogTown_PokemonCenter_2F \
	PacifidlogTown_House1 \
	PacifidlogTown_House2 \
	PacifidlogTown_House3 \
	PacifidlogTown_House4 \
	PacifidlogTown_House5 \
	PetalburgCity \
	PetalburgCity_WallysHouse \
	PetalburgCity_Gym \
	PetalburgCity_House1 \
	PetalburgCity_House2 \
	PetalburgCity_PokemonCenter_1F \
	PetalburgCity_PokemonCenter_2F \
	PetalburgCity_Mart \
	SlateportCity \
	SlateportCity_SternsShipyard_1F \
	SlateportCity_SternsShipyard_2F \
	SlateportCity_BattleTentLobby \
	SlateportCity_BattleTentCorridor \
	SlateportCity_BattleTentBattleRoom \
	SlateportCity_NameRatersHouse \
	SlateportCity_PokemonFanClub \
	SlateportCity_OceanicMuseum_1F \
	SlateportCity_OceanicMuseum_2F \
	SlateportCity_Harbor \
	SlateportCity_House \
	SlateportCity_PokemonCenter_1F \
	SlateportCity_PokemonCenter_2F \
	SlateportCity_Mart \
	MauvilleCity \
	MauvilleCity_Gym \
	MauvilleCity_BikeShop \
	MauvilleCity_House1 \
	MauvilleCity_GameCorner \
	MauvilleCity_House2 \
	MauvilleCity_PokemonCenter_1F \
	MauvilleCity_PokemonCenter_2F \
	MauvilleCity_Mart \
	RustboroCity \
	RustboroCity_DevonCorp_1F \
	RustboroCity_DevonCorp_2F \
	RustboroCity_DevonCorp_3F \
	RustboroCity_Gym \
	RustboroCity_PokemonSchool \
	RustboroCity_PokemonCenter_1F \
	RustboroCity_PokemonCenter_2F \
	RustboroCity_Mart \
	RustboroCity_Flat1_1F \
	RustboroCity_Flat1_2F \
	RustboroCity_House1 \
	RustboroCity_CuttersHouse \
	RustboroCity_House2 \
	RustboroCity_Flat2_1F \
	RustboroCity_Flat2_2F \
	RustboroCity_Flat2_3F \
	RustboroCity_House3 \
	FortreeCity \
	FortreeCity_House1 \
	FortreeCity_Gym \
	FortreeCity_PokemonCenter_1F \
	FortreeCity_PokemonCenter_2F \
	FortreeCity_Mart \
	FortreeCity_House2 \
	FortreeCity_House3 \
	FortreeCity_House4 \
	FortreeCity_House5 \
	FortreeCity_DecorationShop \
	LilycoveCity \
	LilycoveCity_CoveLilyMotel_1F \
	LilycoveCity_CoveLilyMotel_2F \
	LilycoveCity_LilycoveMuseum_1F \
	LilycoveCity_LilycoveMuseum_2F \
	LilycoveCity_ContestLobby \
	LilycoveCity_ContestHall \
	LilycoveCity_PokemonCenter_1F \
	LilycoveCity_PokemonCenter_2F \
	LilycoveCity_UnusedMart \
	LilycoveCity_PokemonTrainerFanClub \
	LilycoveCity_Harbor \
	LilycoveCity_MoveDeletersHouse \
	LilycoveCity_House1 \
	LilycoveCity_House2 \
	LilycoveCity_House3 \
	LilycoveCity_House4 \
	LilycoveCity_DepartmentStore_1F \
	LilycoveCity_DepartmentStore_2F \
	LilycoveCity_DepartmentStore_3F \
	LilycoveCity_DepartmentStore_4F \
	LilycoveCity_DepartmentStore_5F \
	LilycoveCity_DepartmentStoreRooftop \
	LilycoveCity_DepartmentStoreElevator \
	MossdeepCity \
	MossdeepCity_Gym \
	MossdeepCity_House1 \
	MossdeepCity_House2 \
	MossdeepCity_PokemonCenter_1F \
	MossdeepCity_PokemonCenter_2F \
	MossdeepCity_Mart \
	MossdeepCity_House3 \
	MossdeepCity_StevensHouse \
	MossdeepCity_House4 \
	MossdeepCity_SpaceCenter_1F \
	MossdeepCity_SpaceCenter_2F \
	MossdeepCity_GameCorner_1F \
	MossdeepCity_GameCorner_B1F \
	SootopolisCity \
	SootopolisCity_Gym_1F \
	SootopolisCity_Gym_B1F \
	SootopolisCity_PokemonCenter_1F \
	SootopolisCity_PokemonCenter_2F \
	SootopolisCity_Mart \
	SootopolisCity_House1 \
	SootopolisCity_House2 \
	SootopolisCity_House3 \
	SootopolisCity_House4 \
	SootopolisCity_House5 \
	SootopolisCity_House6 \
	SootopolisCity_House7 \
	SootopolisCity_LotadAndSeedotHouse \
	SootopolisCity_MysteryEventsHouse_1F \
	SootopolisCity_MysteryEventsHouse_B1F \
	EverGrandeCity_SidneysRoom \
	EverGrandeCity_PhoebesRoom \
	EverGrandeCity_GlaciasRoom \
	EverGrandeCity_DrakesRoom \
	EverGrandeCity_ChampionsRoom \
	EverGrandeCity_Hall1 \
	EverGrandeCity_Hall2 \
	EverGrandeCity_Hall3 \
	EverGrandeCity_Hall4 \
	EverGrandeCity_Hall5 \
	EverGrandeCity_PokemonLeague_1F \
	EverGrandeCity_HallOfFame \
	EverGrandeCity_PokemonCenter_1F \
	EverGrandeCity_PokemonCenter_2F \
	EverGrandeCity_PokemonLeague_2F \
	EverGrandeCity \
	LittlerootTown
JP_STRUCTURED_MAPS += Route110
JP_STRUCTURED_MAPS += Route111
JP_STRUCTURED_MAPS += Route112
JP_STRUCTURED_MAPS += Route113
JP_STRUCTURED_MAPS += Route114
JP_STRUCTURED_MAPS += Route115
JP_STRUCTURED_MAPS += Route116
JP_STRUCTURED_MAPS += Route117
JP_STRUCTURED_MAPS += Route118
JP_STRUCTURED_MAPS += Route119
JP_STRUCTURED_MAPS += Route120
JP_STRUCTURED_MAPS += Route121
JP_STRUCTURED_MAPS += Route122
JP_STRUCTURED_MAPS += ShoalCave_LowTideEntranceRoom ShoalCave_LowTideInnerRoom ShoalCave_LowTideStairsRoom ShoalCave_LowTideLowerRoom ShoalCave_HighTideEntranceRoom ShoalCave_HighTideInnerRoom NewMauville_Entrance NewMauville_Inside
JP_STRUCTURED_MAPS += AbandonedShip_Deck AbandonedShip_Corridors_1F AbandonedShip_Rooms_1F AbandonedShip_Corridors_B1F \
	AbandonedShip_Rooms_B1F AbandonedShip_Rooms2_B1F AbandonedShip_Underwater1 AbandonedShip_Room_B1F \
	AbandonedShip_Rooms2_1F AbandonedShip_CaptainsOffice AbandonedShip_Underwater2 \
	AbandonedShip_HiddenFloorCorridors AbandonedShip_HiddenFloorRooms
JP_STRUCTURED_MAPS += IslandCave AncientTomb Underwater_SealedChamber \
	SealedChamber_OuterRoom SealedChamber_InnerRoom ScorchedSlab
JP_STRUCTURED_MAPS += CaveOfOrigin_1F CaveOfOrigin_UnusedRubySapphireMap1 \
	CaveOfOrigin_UnusedRubySapphireMap2 CaveOfOrigin_UnusedRubySapphireMap3
JP_STRUCTURED_MAPS += AquaHideout_UnusedRubyMap1 AquaHideout_UnusedRubyMap2 AquaHideout_UnusedRubyMap3
JP_STRUCTURED_MAPS += SkyPillar_Entrance SkyPillar_Outside SkyPillar_1F SkyPillar_2F SkyPillar_3F SkyPillar_4F
JP_STRUCTURED_MAPS += ShoalCave_LowTideIceRoom
JP_STRUCTURED_MAPS += SkyPillar_5F SkyPillar_Top
JP_STRUCTURED_MAPS += MagmaHideout_1F MagmaHideout_2F_1R MagmaHideout_2F_2R MagmaHideout_3F_1R \
	MagmaHideout_3F_2R MagmaHideout_4F MagmaHideout_3F_3R MagmaHideout_2F_3R
JP_STRUCTURED_MAPS += MirageTower_1F MirageTower_2F MirageTower_3F MirageTower_4F
JP_STRUCTURED_MAPS += DesertUnderpass
JP_STRUCTURED_MAPS += ArtisanCave_B1F ArtisanCave_1F
JP_STRUCTURED_MAPS += Underwater_MarineCave MarineCave_Entrance MarineCave_End
JP_STRUCTURED_MAPS += TerraCave_Entrance TerraCave_End
JP_STRUCTURED_MAPS += AlteringCave
JP_STRUCTURED_MAPS += MeteorFalls_StevensCave
JP_STRUCTURED_MAPS += SecretBase_RedCave1 SecretBase_BrownCave1 SecretBase_BlueCave1 SecretBase_YellowCave1 SecretBase_Tree1 SecretBase_Shrub1 \
	SecretBase_RedCave2 SecretBase_BrownCave2 SecretBase_BlueCave2 SecretBase_YellowCave2 SecretBase_Tree2 SecretBase_Shrub2 \
	SecretBase_RedCave3 SecretBase_BrownCave3 SecretBase_BlueCave3 SecretBase_YellowCave3 SecretBase_Tree3 SecretBase_Shrub3 \
	SecretBase_RedCave4 SecretBase_BrownCave4 SecretBase_BlueCave4 SecretBase_YellowCave4 SecretBase_Tree4 SecretBase_Shrub4
JP_STRUCTURED_MAPS += BattleColosseum_2P TradeCenter RecordCorner BattleColosseum_4P
# Contest Hall's alternate layouts share ContestHall_MapEvents. Keep their
# empty, map.json-generated events.inc stubs tracked; data/map_events.s emits
# the aggregate once, and the empty stubs add no ROM data.
JP_STRUCTURED_MAPS += ContestHall ContestHallBeauty ContestHallCool ContestHallCute ContestHallSmart ContestHallTough \
	UnusedContestHall1 UnusedContestHall2 UnusedContestHall3 UnusedContestHall4 UnusedContestHall5 UnusedContestHall6
JP_STRUCTURED_MAPS += InsideOfTruck
JP_STRUCTURED_MAPS += SSTidalCorridor SSTidalLowerDeck SSTidalRooms
JP_STRUCTURED_MAPS += BattlePyramidSquare01 BattlePyramidSquare02 BattlePyramidSquare03 BattlePyramidSquare04 \
	BattlePyramidSquare05 BattlePyramidSquare06 BattlePyramidSquare07 BattlePyramidSquare08 \
	BattlePyramidSquare09 BattlePyramidSquare10 BattlePyramidSquare11 BattlePyramidSquare12 \
	BattlePyramidSquare13 BattlePyramidSquare14 BattlePyramidSquare15 BattlePyramidSquare16
JP_STRUCTURED_MAPS += UnionRoom
JP_STRUCTURED_MAPS += SafariZone_Northwest SafariZone_North SafariZone_Southwest SafariZone_South
JP_STRUCTURED_MAPS += BattleFrontier_OutsideWest BattleFrontier_BattleTowerLobby BattleFrontier_BattleTowerElevator \
	BattleFrontier_BattleTowerCorridor BattleFrontier_BattleTowerBattleRoom
JP_STRUCTURED_MAPS += SouthernIsland_Exterior SouthernIsland_Interior
JP_STRUCTURED_MAPS += SafariZone_RestHouse SafariZone_Northeast SafariZone_Southeast
JP_STRUCTURED_MAPS += BattleFrontier_OutsideEast BattleFrontier_BattleTowerMultiPartnerRoom \
	BattleFrontier_BattleTowerMultiCorridor BattleFrontier_BattleTowerMultiBattleRoom
JP_STRUCTURED_MAPS += BattleFrontier_BattleDomeLobby BattleFrontier_BattleDomeCorridor \
	BattleFrontier_BattleDomePreBattleRoom BattleFrontier_BattleDomeBattleRoom
JP_STRUCTURED_MAPS += BattleFrontier_BattlePalaceLobby BattleFrontier_BattlePalaceCorridor \
	BattleFrontier_BattlePalaceBattleRoom
JP_STRUCTURED_MAPS += BattleFrontier_BattlePyramidLobby BattleFrontier_BattlePyramidFloor \
	BattleFrontier_BattlePyramidTop
JP_STRUCTURED_MAPS += BattleFrontier_BattleArenaLobby BattleFrontier_BattleArenaCorridor \
	BattleFrontier_BattleArenaBattleRoom
JP_STRUCTURED_MAPS += BattleFrontier_BattleFactoryLobby BattleFrontier_BattleFactoryPreBattleRoom \
	BattleFrontier_BattleFactoryBattleRoom BattleFrontier_BattlePikeLobby \
	BattleFrontier_BattlePikeCorridor BattleFrontier_BattlePikeThreePathRoom \
	BattleFrontier_BattlePikeRoomNormal BattleFrontier_BattlePikeRoomFinal \
	BattleFrontier_BattlePikeRoomWildMons BattleFrontier_RankingHall \
	BattleFrontier_Lounge1 BattleFrontier_ExchangeServiceCorner BattleFrontier_Lounge2 \
	BattleFrontier_Lounge3 BattleFrontier_Lounge4 BattleFrontier_ScottsHouse \
	BattleFrontier_Lounge5 BattleFrontier_Lounge6 BattleFrontier_Lounge7 \
	BattleFrontier_ReceptionGate BattleFrontier_Lounge8 BattleFrontier_Lounge9 \
	BattleFrontier_PokemonCenter_1F BattleFrontier_PokemonCenter_2F BattleFrontier_Mart
JP_STRUCTURED_MAPS += FarawayIsland_Entrance FarawayIsland_Interior BirthIsland_Exterior BirthIsland_Harbor
JP_STRUCTURED_MAPS += TrainerHill_Entrance TrainerHill_1F TrainerHill_2F TrainerHill_3F TrainerHill_4F TrainerHill_Roof TrainerHill_Elevator
JP_STRUCTURED_MAPS += NavelRock_Exterior NavelRock_Harbor NavelRock_Entrance NavelRock_B1F NavelRock_Fork \
	NavelRock_Up1 NavelRock_Up2 NavelRock_Up3 NavelRock_Up4 NavelRock_Top \
	NavelRock_Down01 NavelRock_Down02 NavelRock_Down03 NavelRock_Down04 NavelRock_Down05 \
	NavelRock_Down06 NavelRock_Down07 NavelRock_Down08 NavelRock_Down09 NavelRock_Down10 \
	NavelRock_Down11 NavelRock_Bottom
JP_STRUCTURED_MAPS += Route104_Prototype Route104_PrototypePrettyPetalFlowerShop
JP_STRUCTURED_MAPS += Route109_SeashoreHouse
JP_STRUCTURED_MAPS += Route110_TrickHouseEntrance Route110_TrickHouseEnd Route110_TrickHouseCorridor \
	Route110_TrickHousePuzzle1 Route110_TrickHousePuzzle2 Route110_TrickHousePuzzle3 \
	Route110_TrickHousePuzzle4 Route110_TrickHousePuzzle5 Route110_TrickHousePuzzle6 \
	Route110_TrickHousePuzzle7 Route110_TrickHousePuzzle8
JP_STRUCTURED_MAPS += Route110_SeasideCyclingRoadSouthEntrance Route110_SeasideCyclingRoadNorthEntrance
JP_STRUCTURED_MAPS += Route113_GlassWorkshop
JP_STRUCTURED_MAPS += Route123_BerryMastersHouse
JP_STRUCTURED_MAPS += Route119_WeatherInstitute_1F Route119_WeatherInstitute_2F Route119_House
JP_STRUCTURED_MAPS += Route124_DivingTreasureHuntersHouse
JP_STRUCTURED_MAP_EVENTS := $(JP_STRUCTURED_MAPS:%=data/maps/%/events.inc)

$(JP_STRUCTURED_MAP_EVENTS): data/maps/%/events.inc: data/maps/%/map.json | tools
	$(MAPJSON) events emerald $< $(@D)

# Match pokeemerald's aggregate map hierarchy. These four files are generated
# together from canonical group order; data/maps.s consumes headers, groups,
# and connections while data/map_events.s consumes events.
JP_MAP_GROUP_AGGREGATES := data/maps/connections.inc data/maps/events.inc data/maps/groups.inc data/maps/headers.inc

$(JP_MAP_GROUP_AGGREGATES) &: data/maps/map_groups.json | tools
	$(MAPJSON) groups emerald $< data/maps include/constants

# These maps also own local headers and connections. The JP layout table is
# still centralized, so the local generator directly references its existing
# gMapLayout_* labels while keeping canonical sources beside each map.json.
JP_STRUCTURED_MAP_METADATA_MAPS := CaveOfOrigin_B1F VictoryRoad_1F VictoryRoad_B1F VictoryRoad_B2F Underwater_Route124 Underwater_Route126 \
	Underwater_Route127 Underwater_Route128 Underwater_Route129 \
	Underwater_Route105 Underwater_Route125
JP_STRUCTURED_MAP_METADATA_MAPS += ShoalCave_LowTideEntranceRoom ShoalCave_LowTideInnerRoom ShoalCave_LowTideStairsRoom ShoalCave_LowTideLowerRoom ShoalCave_HighTideEntranceRoom ShoalCave_HighTideInnerRoom NewMauville_Entrance NewMauville_Inside
JP_STRUCTURED_MAP_METADATA_MAPS += AbandonedShip_Deck AbandonedShip_Corridors_1F AbandonedShip_Rooms_1F AbandonedShip_Corridors_B1F \
	AbandonedShip_Rooms_B1F AbandonedShip_Rooms2_B1F AbandonedShip_Underwater1 AbandonedShip_Room_B1F \
	AbandonedShip_Rooms2_1F AbandonedShip_CaptainsOffice AbandonedShip_Underwater2 \
	AbandonedShip_HiddenFloorCorridors AbandonedShip_HiddenFloorRooms
JP_STRUCTURED_MAP_METADATA_MAPS += IslandCave AncientTomb Underwater_Route134 Underwater_SealedChamber \
	SealedChamber_OuterRoom SealedChamber_InnerRoom ScorchedSlab
JP_STRUCTURED_MAP_METADATA_MAPS += PetalburgCity SlateportCity MauvilleCity RustboroCity FortreeCity \
	LilycoveCity MossdeepCity SootopolisCity EverGrandeCity
JP_STRUCTURED_MAP_METADATA_MAPS += LittlerootTown OldaleTown DewfordTown LavaridgeTown FallarborTown \
	VerdanturfTown PacifidlogTown
JP_STRUCTURED_MAP_METADATA_MAPS += Route101 Route102 Route103 Route104 Route105 Route106 Route107 Route108 \
	Route109 Route110
JP_STRUCTURED_MAP_METADATA_MAPS += Route111 Route112 Route113 Route114 Route115 Route116 Route117 Route118 \
	Route119 Route120
JP_STRUCTURED_MAP_METADATA_MAPS += Route121 Route122 Route123 Route124 Route125 Route126 Route127 Route128
JP_STRUCTURED_MAP_METADATA_MAPS += Route129 Route130 Route131 Route132 Route133 Route134
JP_STRUCTURED_MAP_METADATA_MAPS += LittlerootTown_BrendansHouse_1F LittlerootTown_BrendansHouse_2F \
	LittlerootTown_MaysHouse_1F LittlerootTown_MaysHouse_2F LittlerootTown_ProfessorBirchsLab
JP_STRUCTURED_MAP_METADATA_MAPS += OldaleTown_House1 OldaleTown_House2 OldaleTown_PokemonCenter_1F \
	OldaleTown_PokemonCenter_2F OldaleTown_Mart
JP_STRUCTURED_MAP_METADATA_MAPS += DewfordTown_House1 DewfordTown_PokemonCenter_1F DewfordTown_PokemonCenter_2F \
	DewfordTown_Gym DewfordTown_Hall DewfordTown_House2
JP_STRUCTURED_MAP_METADATA_MAPS += LavaridgeTown_HerbShop LavaridgeTown_Gym_1F LavaridgeTown_Gym_B1F \
	LavaridgeTown_House LavaridgeTown_Mart LavaridgeTown_PokemonCenter_1F LavaridgeTown_PokemonCenter_2F
JP_STRUCTURED_MAP_METADATA_MAPS += FallarborTown_Mart FallarborTown_BattleTentLobby FallarborTown_BattleTentCorridor \
	FallarborTown_BattleTentBattleRoom FallarborTown_PokemonCenter_1F FallarborTown_PokemonCenter_2F \
	FallarborTown_CozmosHouse FallarborTown_MoveRelearnersHouse
JP_STRUCTURED_MAP_METADATA_MAPS += VerdanturfTown_BattleTentLobby VerdanturfTown_BattleTentCorridor \
	VerdanturfTown_BattleTentBattleRoom VerdanturfTown_Mart VerdanturfTown_PokemonCenter_1F \
	VerdanturfTown_PokemonCenter_2F VerdanturfTown_WandasHouse VerdanturfTown_FriendshipRatersHouse \
	VerdanturfTown_House
JP_STRUCTURED_MAP_METADATA_MAPS += PacifidlogTown_PokemonCenter_1F PacifidlogTown_PokemonCenter_2F \
	PacifidlogTown_House1 PacifidlogTown_House2 PacifidlogTown_House3 PacifidlogTown_House4 \
	PacifidlogTown_House5
JP_STRUCTURED_MAP_METADATA_MAPS += PetalburgCity_WallysHouse PetalburgCity_Gym PetalburgCity_House1 \
	PetalburgCity_House2 PetalburgCity_PokemonCenter_1F PetalburgCity_PokemonCenter_2F \
	PetalburgCity_Mart
JP_STRUCTURED_MAP_METADATA_MAPS += SlateportCity_SternsShipyard_1F SlateportCity_SternsShipyard_2F \
	SlateportCity_BattleTentLobby SlateportCity_BattleTentCorridor SlateportCity_BattleTentBattleRoom \
	SlateportCity_NameRatersHouse SlateportCity_PokemonFanClub SlateportCity_OceanicMuseum_1F \
	SlateportCity_OceanicMuseum_2F SlateportCity_Harbor SlateportCity_House \
	SlateportCity_PokemonCenter_1F SlateportCity_PokemonCenter_2F SlateportCity_Mart
JP_STRUCTURED_MAP_METADATA_MAPS += MauvilleCity_Gym MauvilleCity_BikeShop MauvilleCity_House1 \
	MauvilleCity_GameCorner MauvilleCity_House2 MauvilleCity_PokemonCenter_1F \
	MauvilleCity_PokemonCenter_2F MauvilleCity_Mart
JP_STRUCTURED_MAP_METADATA_MAPS += RustboroCity_DevonCorp_1F RustboroCity_DevonCorp_2F \
	RustboroCity_DevonCorp_3F RustboroCity_Gym RustboroCity_PokemonSchool \
	RustboroCity_PokemonCenter_1F RustboroCity_PokemonCenter_2F RustboroCity_Mart \
	RustboroCity_Flat1_1F RustboroCity_Flat1_2F RustboroCity_House1 \
	RustboroCity_CuttersHouse RustboroCity_House2 RustboroCity_Flat2_1F \
	RustboroCity_Flat2_2F RustboroCity_Flat2_3F RustboroCity_House3
JP_STRUCTURED_MAP_METADATA_MAPS += FortreeCity_House1 FortreeCity_Gym \
	FortreeCity_PokemonCenter_1F FortreeCity_PokemonCenter_2F FortreeCity_Mart \
	FortreeCity_House2 FortreeCity_House3 FortreeCity_House4 FortreeCity_House5 \
	FortreeCity_DecorationShop
JP_STRUCTURED_MAP_METADATA_MAPS += LilycoveCity_CoveLilyMotel_1F LilycoveCity_CoveLilyMotel_2F \
	LilycoveCity_LilycoveMuseum_1F LilycoveCity_LilycoveMuseum_2F \
	LilycoveCity_ContestLobby LilycoveCity_ContestHall LilycoveCity_PokemonCenter_1F \
	LilycoveCity_PokemonCenter_2F LilycoveCity_UnusedMart \
	LilycoveCity_PokemonTrainerFanClub LilycoveCity_Harbor LilycoveCity_MoveDeletersHouse \
	LilycoveCity_House1 LilycoveCity_House2 LilycoveCity_House3 LilycoveCity_House4 \
	LilycoveCity_DepartmentStore_1F LilycoveCity_DepartmentStore_2F \
	LilycoveCity_DepartmentStore_3F LilycoveCity_DepartmentStore_4F \
	LilycoveCity_DepartmentStore_5F LilycoveCity_DepartmentStoreRooftop \
	LilycoveCity_DepartmentStoreElevator
JP_STRUCTURED_MAP_METADATA_MAPS += MossdeepCity_Gym MossdeepCity_House1 MossdeepCity_House2 \
	MossdeepCity_PokemonCenter_1F MossdeepCity_PokemonCenter_2F MossdeepCity_Mart \
	MossdeepCity_House3 MossdeepCity_StevensHouse MossdeepCity_House4 \
	MossdeepCity_SpaceCenter_1F MossdeepCity_SpaceCenter_2F \
	MossdeepCity_GameCorner_1F MossdeepCity_GameCorner_B1F
JP_STRUCTURED_MAP_METADATA_MAPS += SootopolisCity_Gym_1F SootopolisCity_Gym_B1F \
	SootopolisCity_PokemonCenter_1F SootopolisCity_PokemonCenter_2F SootopolisCity_Mart \
	SootopolisCity_House1 SootopolisCity_House2 SootopolisCity_House3 SootopolisCity_House4 \
	SootopolisCity_House5 SootopolisCity_House6 SootopolisCity_House7 \
	SootopolisCity_LotadAndSeedotHouse SootopolisCity_MysteryEventsHouse_1F \
	SootopolisCity_MysteryEventsHouse_B1F
JP_STRUCTURED_MAP_METADATA_MAPS += EverGrandeCity_SidneysRoom EverGrandeCity_PhoebesRoom \
	EverGrandeCity_GlaciasRoom EverGrandeCity_DrakesRoom EverGrandeCity_ChampionsRoom \
	EverGrandeCity_Hall1 EverGrandeCity_Hall2 EverGrandeCity_Hall3 EverGrandeCity_Hall4 \
	EverGrandeCity_Hall5 EverGrandeCity_PokemonLeague_1F EverGrandeCity_HallOfFame \
	EverGrandeCity_PokemonCenter_1F EverGrandeCity_PokemonCenter_2F \
	EverGrandeCity_PokemonLeague_2F
JP_STRUCTURED_MAP_METADATA_MAPS += Route104_MrBrineysHouse Route104_PrettyPetalFlowerShop
JP_STRUCTURED_MAP_METADATA_MAPS += Route111_WinstrateFamilysHouse Route111_OldLadysRestStop
JP_STRUCTURED_MAP_METADATA_MAPS += Route112_CableCarStation MtChimney_CableCarStation
JP_STRUCTURED_MAP_METADATA_MAPS += Route114_FossilManiacsHouse Route114_FossilManiacsTunnel \
	Route114_LanettesHouse
JP_STRUCTURED_MAP_METADATA_MAPS += Route116_TunnelersRestHouse
JP_STRUCTURED_MAP_METADATA_MAPS += Route117_PokemonDayCare
JP_STRUCTURED_MAP_METADATA_MAPS += Route121_SafariZoneEntrance
JP_STRUCTURED_MAP_METADATA_MAPS += MeteorFalls_1F_1R MeteorFalls_1F_2R MeteorFalls_B1F_1R \
	MeteorFalls_B1F_2R
JP_STRUCTURED_MAP_METADATA_MAPS += RusturfTunnel
JP_STRUCTURED_MAP_METADATA_MAPS += Underwater_SootopolisCity
JP_STRUCTURED_MAP_METADATA_MAPS += DesertRuins
JP_STRUCTURED_MAP_METADATA_MAPS += GraniteCave_1F GraniteCave_B1F GraniteCave_B2F \
	GraniteCave_StevensRoom
JP_STRUCTURED_MAP_METADATA_MAPS += PetalburgWoods
JP_STRUCTURED_MAP_METADATA_MAPS += MtChimney JaggedPass FieryPath
JP_STRUCTURED_MAP_METADATA_MAPS += MtPyre_1F MtPyre_2F MtPyre_3F MtPyre_4F MtPyre_5F \
	MtPyre_6F MtPyre_Exterior MtPyre_Summit
JP_STRUCTURED_MAP_METADATA_MAPS += AquaHideout_1F AquaHideout_B1F AquaHideout_B2F
JP_STRUCTURED_MAP_METADATA_MAPS += Underwater_SeafloorCavern SeafloorCavern_Entrance \
	SeafloorCavern_Room1 SeafloorCavern_Room2 SeafloorCavern_Room3 SeafloorCavern_Room4
JP_STRUCTURED_MAP_METADATA_MAPS += SeafloorCavern_Room5 SeafloorCavern_Room6 \
	SeafloorCavern_Room7 SeafloorCavern_Room8 SeafloorCavern_Room9
JP_STRUCTURED_MAP_METADATA_MAPS += CaveOfOrigin_Entrance CaveOfOrigin_1F \
	CaveOfOrigin_UnusedRubySapphireMap1 CaveOfOrigin_UnusedRubySapphireMap2 \
	CaveOfOrigin_UnusedRubySapphireMap3
JP_STRUCTURED_MAP_METADATA_MAPS += AquaHideout_UnusedRubyMap1 AquaHideout_UnusedRubyMap2 \
	AquaHideout_UnusedRubyMap3
JP_STRUCTURED_MAP_METADATA_MAPS += SkyPillar_Entrance SkyPillar_Outside SkyPillar_1F \
	SkyPillar_2F SkyPillar_3F SkyPillar_4F
JP_STRUCTURED_MAP_METADATA_MAPS += ShoalCave_LowTideIceRoom
JP_STRUCTURED_MAP_METADATA_MAPS += SkyPillar_5F SkyPillar_Top
JP_STRUCTURED_MAP_METADATA_MAPS += MagmaHideout_1F MagmaHideout_2F_1R MagmaHideout_2F_2R \
	MagmaHideout_3F_1R MagmaHideout_3F_2R MagmaHideout_4F MagmaHideout_3F_3R \
	MagmaHideout_2F_3R
JP_STRUCTURED_MAP_METADATA_MAPS += MirageTower_1F MirageTower_2F MirageTower_3F MirageTower_4F
JP_STRUCTURED_MAP_METADATA_MAPS += DesertUnderpass
JP_STRUCTURED_MAP_METADATA_MAPS += ArtisanCave_B1F ArtisanCave_1F
JP_STRUCTURED_MAP_METADATA_MAPS += Underwater_MarineCave MarineCave_Entrance MarineCave_End
JP_STRUCTURED_MAP_METADATA_MAPS += TerraCave_Entrance TerraCave_End
JP_STRUCTURED_MAP_METADATA_MAPS += AlteringCave
JP_STRUCTURED_MAP_METADATA_MAPS += MeteorFalls_StevensCave
JP_STRUCTURED_MAP_METADATA_MAPS += SecretBase_RedCave1 SecretBase_BrownCave1 SecretBase_BlueCave1 SecretBase_YellowCave1 SecretBase_Tree1 SecretBase_Shrub1 \
	SecretBase_RedCave2 SecretBase_BrownCave2 SecretBase_BlueCave2 SecretBase_YellowCave2 SecretBase_Tree2 SecretBase_Shrub2 \
	SecretBase_RedCave3 SecretBase_BrownCave3 SecretBase_BlueCave3 SecretBase_YellowCave3 SecretBase_Tree3 SecretBase_Shrub3 \
	SecretBase_RedCave4 SecretBase_BrownCave4 SecretBase_BlueCave4 SecretBase_YellowCave4 SecretBase_Tree4 SecretBase_Shrub4
JP_STRUCTURED_MAP_METADATA_MAPS += BattleColosseum_2P TradeCenter RecordCorner BattleColosseum_4P
JP_STRUCTURED_MAP_METADATA_MAPS += ContestHall UnusedContestHall1 UnusedContestHall2 UnusedContestHall3 UnusedContestHall4 UnusedContestHall5 UnusedContestHall6 \
	ContestHallBeauty ContestHallTough ContestHallCool ContestHallSmart ContestHallCute
JP_STRUCTURED_MAP_METADATA_MAPS += InsideOfTruck
JP_STRUCTURED_MAP_METADATA_MAPS += SSTidalCorridor SSTidalLowerDeck SSTidalRooms
JP_STRUCTURED_MAP_METADATA_MAPS += BattlePyramidSquare01 BattlePyramidSquare02 BattlePyramidSquare03 BattlePyramidSquare04 \
	BattlePyramidSquare05 BattlePyramidSquare06 BattlePyramidSquare07 BattlePyramidSquare08 \
	BattlePyramidSquare09 BattlePyramidSquare10 BattlePyramidSquare11 BattlePyramidSquare12 \
	BattlePyramidSquare13 BattlePyramidSquare14 BattlePyramidSquare15 BattlePyramidSquare16
JP_STRUCTURED_MAP_METADATA_MAPS += UnionRoom
JP_STRUCTURED_MAP_METADATA_MAPS += SafariZone_Northwest SafariZone_North SafariZone_Southwest SafariZone_South
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_OutsideWest BattleFrontier_BattleTowerLobby BattleFrontier_BattleTowerElevator \
	BattleFrontier_BattleTowerCorridor BattleFrontier_BattleTowerBattleRoom
JP_STRUCTURED_MAP_METADATA_MAPS += SouthernIsland_Exterior SouthernIsland_Interior
JP_STRUCTURED_MAP_METADATA_MAPS += SafariZone_RestHouse SafariZone_Northeast SafariZone_Southeast
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_OutsideEast BattleFrontier_BattleTowerMultiPartnerRoom \
	BattleFrontier_BattleTowerMultiCorridor BattleFrontier_BattleTowerMultiBattleRoom
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_BattleDomeLobby BattleFrontier_BattleDomeCorridor \
	BattleFrontier_BattleDomePreBattleRoom BattleFrontier_BattleDomeBattleRoom
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_BattlePalaceLobby BattleFrontier_BattlePalaceCorridor \
	BattleFrontier_BattlePalaceBattleRoom
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_BattlePyramidLobby BattleFrontier_BattlePyramidFloor \
	BattleFrontier_BattlePyramidTop
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_BattleArenaLobby BattleFrontier_BattleArenaCorridor \
	BattleFrontier_BattleArenaBattleRoom
JP_STRUCTURED_MAP_METADATA_MAPS += BattleFrontier_BattleFactoryLobby BattleFrontier_BattleFactoryPreBattleRoom \
	BattleFrontier_BattleFactoryBattleRoom BattleFrontier_BattlePikeLobby \
	BattleFrontier_BattlePikeCorridor BattleFrontier_BattlePikeThreePathRoom \
	BattleFrontier_BattlePikeRoomNormal BattleFrontier_BattlePikeRoomFinal \
	BattleFrontier_BattlePikeRoomWildMons BattleFrontier_RankingHall \
	BattleFrontier_Lounge1 BattleFrontier_ExchangeServiceCorner BattleFrontier_Lounge2 \
	BattleFrontier_Lounge3 BattleFrontier_Lounge4 BattleFrontier_ScottsHouse \
	BattleFrontier_Lounge5 BattleFrontier_Lounge6 BattleFrontier_Lounge7 \
	BattleFrontier_ReceptionGate BattleFrontier_Lounge8 BattleFrontier_Lounge9 \
	BattleFrontier_PokemonCenter_1F BattleFrontier_PokemonCenter_2F BattleFrontier_Mart
JP_STRUCTURED_MAP_METADATA_MAPS += FarawayIsland_Entrance FarawayIsland_Interior BirthIsland_Exterior BirthIsland_Harbor
JP_STRUCTURED_MAP_METADATA_MAPS += TrainerHill_Entrance TrainerHill_1F TrainerHill_2F TrainerHill_3F TrainerHill_4F TrainerHill_Roof TrainerHill_Elevator
JP_STRUCTURED_MAP_METADATA_MAPS += NavelRock_Exterior NavelRock_Harbor NavelRock_Entrance NavelRock_B1F NavelRock_Fork \
	NavelRock_Up1 NavelRock_Up2 NavelRock_Up3 NavelRock_Up4 NavelRock_Top \
	NavelRock_Down01 NavelRock_Down02 NavelRock_Down03 NavelRock_Down04 NavelRock_Down05 \
	NavelRock_Down06 NavelRock_Down07 NavelRock_Down08 NavelRock_Down09 NavelRock_Down10 \
	NavelRock_Down11 NavelRock_Bottom
JP_STRUCTURED_MAP_METADATA_MAPS += Route104_Prototype Route104_PrototypePrettyPetalFlowerShop
JP_STRUCTURED_MAP_METADATA_MAPS += Route109_SeashoreHouse
JP_STRUCTURED_MAP_METADATA_MAPS += Route110_TrickHouseEntrance Route110_TrickHouseEnd Route110_TrickHouseCorridor \
	Route110_TrickHousePuzzle1 Route110_TrickHousePuzzle2 Route110_TrickHousePuzzle3 \
	Route110_TrickHousePuzzle4 Route110_TrickHousePuzzle5 Route110_TrickHousePuzzle6 \
	Route110_TrickHousePuzzle7 Route110_TrickHousePuzzle8
JP_STRUCTURED_MAP_METADATA_MAPS += Route110_SeasideCyclingRoadSouthEntrance Route110_SeasideCyclingRoadNorthEntrance
JP_STRUCTURED_MAP_METADATA_MAPS += Route113_GlassWorkshop
JP_STRUCTURED_MAP_METADATA_MAPS += Route123_BerryMastersHouse
JP_STRUCTURED_MAP_METADATA_MAPS += Route119_WeatherInstitute_1F Route119_WeatherInstitute_2F Route119_House
JP_STRUCTURED_MAP_METADATA_MAPS += Route124_DivingTreasureHuntersHouse
JP_STRUCTURED_MAP_HEADERS := $(JP_STRUCTURED_MAP_METADATA_MAPS:%=data/maps/%/header.inc)
JP_STRUCTURED_MAP_CONNECTIONS := $(JP_STRUCTURED_MAP_METADATA_MAPS:%=data/maps/%/connections.inc)
JP_STRUCTURED_MAP_METADATA := $(JP_STRUCTURED_MAP_HEADERS) $(JP_STRUCTURED_MAP_CONNECTIONS)

data/maps/%/header.inc data/maps/%/connections.inc &: data/maps/%/map.json tools/jp_map_metadata.py
	python3 tools/jp_map_metadata.py $< $(@D)

# Keep generated map metadata on its actual aggregate so changed map.json
# files cannot race their generated inputs during parallel assembly.
$(OBJ_DIR)/data/maps.o: $(JP_STRUCTURED_MAP_METADATA) $(JP_MAP_GROUP_AGGREGATES)
data/layouts/layouts.inc data/layouts/layouts_table.inc include/constants/layouts.h &: data/layouts/layouts.json tools/jp_generate_layouts.py tools/mapjson/mapjson
	python3 tools/jp_generate_layouts.py

$(OBJ_DIR)/data/maps.o: data/layouts/layouts.inc data/layouts/layouts_table.inc \
	data/layouts/FallarborTown_LeftoverRSContestLobby/border.bin \
	data/layouts/FallarborTown_LeftoverRSContestLobby/map.bin \
	data/layouts/FallarborTown_LeftoverRSContestHall/border.bin \
	data/layouts/FallarborTown_LeftoverRSContestHall/map.bin \
	data/layouts/Route130_MirageIsland/border.bin \
	data/layouts/Route130_MirageIsland/map.bin \
	data/layouts/UnusedContestRoom1/border.bin \
	data/layouts/UnusedContestRoom1/map.bin \
	data/layouts/UnusedContestRoom2/border.bin \
	data/layouts/UnusedContestRoom2/map.bin \
	data/layouts/UnusedContestRoom3/border.bin \
	data/layouts/UnusedContestRoom3/map.bin \
	data/layouts/UnusedCave1/border.bin \
	data/layouts/UnusedCave1/map.bin \
	data/layouts/UnusedCave2/border.bin \
	data/layouts/UnusedCave2/map.bin \
	data/layouts/UnusedCave3/border.bin \
	data/layouts/UnusedCave3/map.bin \
	data/layouts/UnusedCave4/border.bin \
	data/layouts/UnusedCave4/map.bin \
	data/layouts/UnusedCave5/border.bin \
	data/layouts/UnusedCave5/map.bin \
	data/layouts/UnusedCave6/border.bin \
	data/layouts/UnusedCave6/map.bin \
	data/layouts/UnusedCave7/border.bin \
	data/layouts/UnusedCave7/map.bin \
	data/layouts/UnusedCave8/border.bin \
	data/layouts/UnusedCave8/map.bin \
	data/layouts/UnusedCave9/border.bin \
	data/layouts/UnusedCave9/map.bin \
	data/layouts/UnusedCave10/border.bin \
	data/layouts/UnusedCave10/map.bin \
	data/layouts/UnusedCave11/border.bin \
	data/layouts/UnusedCave11/map.bin \
	data/layouts/UnusedCave12/border.bin \
	data/layouts/UnusedCave12/map.bin \
	data/layouts/UnusedCave13/border.bin \
	data/layouts/UnusedCave13/map.bin \
	data/layouts/UnusedCave14/border.bin \
	data/layouts/UnusedCave14/map.bin \
	data/layouts/UnusedOutdoorArea/border.bin \
	data/layouts/UnusedOutdoorArea/map.bin \
	data/layouts/Route109_SeashoreHouse/border.bin \
	data/layouts/Route109_SeashoreHouse/map.bin \
	data/layouts/Route110_TrickHouseEntrance/border.bin \
	data/layouts/Route110_TrickHouseEntrance/map.bin \
	data/layouts/Route110_TrickHouseEnd/border.bin \
	data/layouts/Route110_TrickHouseEnd/map.bin \
	data/layouts/Route110_TrickHouseCorridor/border.bin \
	data/layouts/Route110_TrickHouseCorridor/map.bin \
	data/layouts/Route110_TrickHousePuzzle1/border.bin \
	data/layouts/Route110_TrickHousePuzzle1/map.bin \
	data/layouts/Route110_TrickHousePuzzle2/border.bin \
	data/layouts/Route110_TrickHousePuzzle2/map.bin \
	data/layouts/Route110_TrickHousePuzzle3/border.bin \
	data/layouts/Route110_TrickHousePuzzle3/map.bin \
	data/layouts/Route110_TrickHousePuzzle4/border.bin \
	data/layouts/Route110_TrickHousePuzzle5/border.bin \
	data/layouts/Route110_TrickHousePuzzle5/map.bin \
	data/layouts/Route110_TrickHousePuzzle6/border.bin \
	data/layouts/Route110_TrickHousePuzzle6/map.bin \
	data/layouts/Route110_TrickHousePuzzle7/border.bin \
	data/layouts/Route110_TrickHousePuzzle7/map.bin \
	data/layouts/Route110_TrickHousePuzzle8/border.bin \
	data/layouts/Route110_TrickHousePuzzle8/map.bin \
	data/layouts/Route110_SeasideCyclingRoadEntrance/border.bin \
	data/layouts/Route110_SeasideCyclingRoadEntrance/map.bin \
	data/layouts/Route119_WeatherInstitute_1F/border.bin \
	data/layouts/Route119_WeatherInstitute_1F/map.bin \
	data/layouts/Route119_WeatherInstitute_2F/border.bin \
	data/layouts/Route119_WeatherInstitute_2F/map.bin \
	data/layouts/Route104_Prototype/border.bin \
	data/layouts/Route104_Prototype/map.bin \
	data/layouts/Route124_DivingTreasureHuntersHouse/border.bin \
	data/layouts/Route124_DivingTreasureHuntersHouse/map.bin \
	data/layouts/CaveOfOrigin_Unused_B4F_Lava/border.bin \
	data/layouts/CaveOfOrigin_Unused_B4F_Lava/map.bin \
	data/layouts/Route131_SkyPillar/border.bin \
	data/layouts/Route131_SkyPillar/map.bin \
	data/layouts/SeafloorCavern_Room9_Lava/border.bin \
	data/layouts/SeafloorCavern_Room9_Lava/map.bin \
	data/layouts/BattleFrontier_BattlePikeLobby/border.bin \
	data/layouts/BattleFrontier_BattlePikeLobby/map.bin \
	data/layouts/BattleFrontier_BattlePikeCorridor/border.bin \
	data/layouts/BattleFrontier_BattlePikeCorridor/map.bin \
	data/layouts/BattleFrontier_BattlePikeThreePathRoom/border.bin \
	data/layouts/BattleFrontier_BattlePikeThreePathRoom/map.bin \
	data/layouts/BattleFrontier_BattlePikeRoomNormal/border.bin \
	data/layouts/BattleFrontier_BattlePikeRoomNormal/map.bin \
	data/layouts/BattleFrontier_BattlePikeRoomFinal/border.bin \
	data/layouts/BattleFrontier_BattlePikeRoomFinal/map.bin \
	data/layouts/BattleFrontier_BattlePikeRoomWildMons/border.bin \
	data/layouts/BattleFrontier_BattlePikeRoomWildMons/map.bin \
	data/layouts/BattleFrontier_BattlePikeRoomUnused/border.bin \
	data/layouts/BattleFrontier_BattlePikeRoomUnused/map.bin \
	data/layouts/SootopolisCity_LegendsBattle/border.bin \
	data/layouts/SootopolisCity_LegendsBattle/map.bin \
	data/layouts/Route111_NoMirageTower/border.bin \
	data/layouts/Route111_NoMirageTower/map.bin \
	data/layouts/BattleFrontier_RankingHall/border.bin \
	data/layouts/BattleFrontier_RankingHall/map.bin \
	data/layouts/BattleFrontier_Lounge1/border.bin \
	data/layouts/BattleFrontier_Lounge1/map.bin \
	data/layouts/BattleFrontier_ExchangeServiceCorner/border.bin \
	data/layouts/BattleFrontier_ExchangeServiceCorner/map.bin \
	data/layouts/BattleFrontier_ReceptionGate/border.bin \
	data/layouts/BattleFrontier_ReceptionGate/map.bin \
	data/layouts/FarawayIsland_Entrance/border.bin \
	data/layouts/FarawayIsland_Entrance/map.bin \
	data/layouts/FarawayIsland_Interior/border.bin \
	data/layouts/FarawayIsland_Interior/map.bin \
	data/layouts/BirthIsland_Exterior/border.bin \
	data/layouts/BirthIsland_Exterior/map.bin \
	data/layouts/IslandHarbor/border.bin \
	data/layouts/IslandHarbor/map.bin \
	data/layouts/TrainerHill_Entrance/border.bin \
	data/layouts/TrainerHill_Entrance/map.bin \
	data/layouts/TrainerHill_1F/border.bin \
	data/layouts/TrainerHill_1F/map.bin \
	data/layouts/TrainerHill_2F/border.bin \
	data/layouts/TrainerHill_2F/map.bin \
	data/layouts/TrainerHill_3F/border.bin \
	data/layouts/TrainerHill_3F/map.bin \
	data/layouts/TrainerHill_4F/border.bin \
	data/layouts/TrainerHill_4F/map.bin \
	data/layouts/TrainerHill_Roof/border.bin \
	data/layouts/TrainerHill_Roof/map.bin \
	data/layouts/NavelRock_Exterior/border.bin \
	data/layouts/NavelRock_Exterior/map.bin \
	data/layouts/NavelRock_Entrance/border.bin \
	data/layouts/NavelRock_Entrance/map.bin \
	data/layouts/NavelRock_Top/border.bin \
	data/layouts/NavelRock_Top/map.bin \
	data/layouts/NavelRock_Bottom/border.bin \
	data/layouts/NavelRock_Bottom/map.bin \
	data/layouts/NavelRock_LadderRoom1/border.bin \
	data/layouts/NavelRock_LadderRoom1/map.bin \
	data/layouts/NavelRock_LadderRoom2/border.bin \
	data/layouts/NavelRock_LadderRoom2/map.bin \
	data/layouts/NavelRock_B1F/border.bin \
	data/layouts/NavelRock_B1F/map.bin \
	data/layouts/NavelRock_Fork/border.bin \
	data/layouts/NavelRock_Fork/map.bin \
	data/layouts/BattleFrontier_Lounge2/border.bin \
	data/layouts/BattleFrontier_Lounge2/map.bin \
	data/layouts/BattleFrontier_ScottsHouse/border.bin \
	data/layouts/BattleFrontier_ScottsHouse/map.bin \
	data/layouts/LittlerootTown_ProfessorBirchsLabWithTable/border.bin \
	data/layouts/LittlerootTown_ProfessorBirchsLabWithTable/map.bin \
	data/layouts/SkyPillar_1F_Clean/border.bin \
	data/layouts/SkyPillar_1F_Clean/map.bin \
	data/layouts/SkyPillar_2F_Clean/border.bin \
	data/layouts/SkyPillar_2F_Clean/map.bin \
	data/layouts/SkyPillar_3F_Clean/border.bin \
	data/layouts/SkyPillar_3F_Clean/map.bin \
	data/layouts/SkyPillar_4F_Clean/border.bin \
	data/layouts/SkyPillar_4F_Clean/map.bin \
	data/layouts/SkyPillar_5F_Clean/border.bin \
	data/layouts/SkyPillar_5F_Clean/map.bin \
	data/layouts/SkyPillar_Top_Clean/border.bin \
	data/layouts/SkyPillar_Top_Clean/map.bin \
	data/layouts/SootopolisCity_MysteryEventsHouse_1F_StairsUnblocked/border.bin \
	data/layouts/SootopolisCity_MysteryEventsHouse_1F_StairsUnblocked/map.bin


# Match the official flash library builds: agb_flash uses -O (not -O2).
$(C_BUILDDIR)/agb_flash.o: CFLAGS := -O -mthumb-interwork -fhex-asm
$(C_BUILDDIR)/agb_flash_1m.o: CFLAGS := -O -mthumb-interwork -fhex-asm
$(C_BUILDDIR)/agb_flash_mx.o: CFLAGS := -O -mthumb-interwork -fhex-asm

# The RTC library (SIIRTC_V001) is compiled without optimization, like the
# official agbcc build (matches the US pokeemerald build flags).
$(C_BUILDDIR)/siirtc.o: CFLAGS := -mthumb-interwork -ffunction-sections

$(C_BUILDDIR)/braille_puzzles.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/title_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

# JP byte matching requires agbcc's debug flag for GenerateInitialRentalMons
# to retain the original 0x180-byte register allocation.
$(C_BUILDDIR)/battle_tent.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -g

$(C_BUILDDIR)/contest_effect.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/contest.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/trade.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/event_object_movement.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/pokemon_storage_system.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/party_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/party_menu.o: CC1 = $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) src/party_menu.c charmap.txt | $(CC)
$(C_BUILDDIR)/party_menu.d: src/party_menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/party_menu.d

$(C_BUILDDIR)/party_menu.o: Makefile charmap.txt include/graphics.h
$(C_BUILDDIR)/slot_machine.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/easy_chat.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/pokemon_animation.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/field_effect.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/overworld.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/scanline_effect.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/option_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/credits.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/pokeball.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/mystery_event_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/list_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/daycare.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/shop.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/shop.d: src/shop.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/shop.d

$(C_BUILDDIR)/shop.o: src/shop.c Makefile
$(C_BUILDDIR)/librfu_stwi.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/librfu_intr.o: CC1 := tools/agbcc/bin/agbcc_arm
$(C_BUILDDIR)/librfu_intr.o: CFLAGS := -O2 -mthumb-interwork -quiet
$(C_BUILDDIR)/libagbsyscall.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/m4a.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/m4a.d: src/m4a.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/m4a.d

$(C_BUILDDIR)/m4a.o: Makefile


$(C_BUILDDIR)/script_menu.d: src/script_menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/script_menu.d

$(C_BUILDDIR)/script_menu.o: Makefile
$(C_BUILDDIR)/trader_jp_only.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/field_player_avatar_tail.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/field_player_avatar_tail.o: CPPFLAGS += -DFIELD_PLAYER_AVATAR_TAIL
$(C_BUILDDIR)/field_player_avatar_tail.o: src/field_player_avatar.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $@.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $@.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $@.gen.s
$(C_BUILDDIR)/berry.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/field_weather_effect.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_ai_script_commands.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_ai_script_commands.o: src/battle_ai_script_commands.c include/data.h
$(C_BUILDDIR)/contest_ai.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_recorded_opponent.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/mauville_old_man.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_safari.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/contest_util.o $(C_BUILDDIR)/script_pokemon_util.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/field_weather.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/item.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_anim.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/fldeff_misc.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/start_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/player_pc.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_wally.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_dome.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_dome.o: include/global.h include/battle_dome.h include/bg.h \
	include/constants/battle_dome.h include/constants/moves.h include/event_data.h include/window.h \
	include/graphics.h include/sprite.h include/scanline_effect.h include/strings.h include/constants/frontier_util.h
$(C_BUILDDIR)/intro.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/region_map.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/secret_base.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/librfu_rfu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_player_partner.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_recorded_player.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_link_partner.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_link_opponent.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_opponent.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_controller_player.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_tower.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/trainer_card.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/item_use.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/frontier_util.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/apprentice.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/pokemon.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/item_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/pokemon_summary_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/graphics.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_factory_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/naming_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/pokedex.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/field_specials.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/decoration.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/roulette.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/lilycove_lady.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_anim_throw.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/cable_club.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/berry_blender.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/use_pokeblock.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/rayquaza_scene.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/rayquaza_scene.o: src/rayquaza_scene.c include/graphics.h
$(C_BUILDDIR)/recorded_battle.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/record_mixing.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/sound_check.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/pokeblock.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/tileset_anims.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/battle_transition.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/mystery_event_script.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mystery_gift_server.o $(C_BUILDDIR)/mystery_gift_link.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/wonder_news.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/union_room_chat.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/berry_crush.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/dodrio_berry_picking.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/pokemon_jump.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/berry_fix_graphics.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/minigame_countdown.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/main_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_controllers.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_main.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_util.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_script_commands.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_message.d: src/battle_message.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/battle_message.d

$(C_BUILDDIR)/battle_message.o: src/battle_message.c charmap.txt Makefile

$(C_BUILDDIR)/battle_message.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/cable_car.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/palette_util.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_effects_3.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_effects_2.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_effects_1.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_mons.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_poison.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_bug.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_rock.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_ground.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_fight.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_ice.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_flying.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_psychic.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_electric.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_fire.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_ghost.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_dark.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_dragon.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_normal.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_water.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_water.d: src/battle_anim_water.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_anim_water.d

$(C_BUILDDIR)/battle_anim_water.o: src/battle_anim_water.c Makefile charmap.txt graphics/battle_anims/unused/water.bin
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_anim_water.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_anim_water.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_anim_water.gen.s
$(C_BUILDDIR)/battle_anim_sound_tasks.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_status_effects.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_mon_movement.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_utility_funcs.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mail.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/starter_choose.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/fldeff_flash.o: \
	graphics/cave_transition/white.pal.gbapal \
	graphics/cave_transition/black.pal.gbapal \
	graphics/cave_transition/enter.pal.gbapal \
	graphics/cave_transition/tilemap.bin.lz \
	graphics/cave_transition/tiles.png.4bpp.lz
$(C_BUILDDIR)/move_relearner.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/title_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_anim_smokescreen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/rotating_tile_puzzle.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_tv.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/tv.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/bard_music.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/pokedex_area_region_map.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/battle_message.o: CC1 = $(PREPROC) -i src/battle_message.c charmap.txt | $(CC)
$(C_BUILDDIR)/diploma.o: CC1 = $(PREPROC) -i src/diploma.c charmap.txt | $(CC)
$(C_BUILDDIR)/landmark.o: CC1 = $(PREPROC) -i src/landmark.c charmap.txt | $(CC)
$(C_BUILDDIR)/pokedex_area_region_map.o: CC1 = $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) src/pokedex_area_region_map.c charmap.txt | $(CC)
$(C_BUILDDIR)/move_relearner.o: CC1 = $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) src/move_relearner.c charmap.txt | $(CC)
$(C_BUILDDIR)/pokeblock.o: CC1 = $(PREPROC) -i src/pokeblock.c charmap.txt | $(CC)
$(C_BUILDDIR)/lilycove_lady.o: CC1 = $(PREPROC) -i src/lilycove_lady.c charmap.txt | $(CC)
$(C_BUILDDIR)/apprentice.o: CC1 = $(PREPROC) -i src/apprentice.c charmap.txt | $(CC)
$(C_BUILDDIR)/battle_tower.o: CC1 = $(PREPROC) -i src/battle_tower.c charmap.txt | $(CC)
$(C_BUILDDIR)/braille.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/libc/libc_rest_1b3.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/libc/libc_rest_2.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/libc/libc_rest_0.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mystery_gift_client.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/librfu_sio32id.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/berry_fix_program.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/contest_link_util.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/contest_link.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mon_markings.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/sound.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/reset_rtc_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/mirage_tower.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/match_call.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/wild_encounter.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/bike.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/event_object_lock.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/field_special_scene.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/trainer_pokemon_sprites.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/metatile_behavior.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/fieldmap.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/battle_setup.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/trainer_see.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/field_control_avatar.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/field_player_avatar.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

# Keep the split newlib data objects sensitive to their shared header and flags.
$(C_BUILDDIR)/libc/stdio/vfprintf.o \
$(C_BUILDDIR)/libc/stdlib/dtoa.o \
$(C_BUILDDIR)/libc/arm/syscalls.o: Makefile src/libc/rom_init.h

# The split compiler lookup tables also depend on their build configuration.
$(C_BUILDDIR)/libgcc/libgcc2.o: src/libgcc/libgcc2.c Makefile

# Match the official agbcc newlib build: each libc function is compiled
# from its own newlib source with old_agbcc -O2 -fno-builtin.
$(C_BUILDDIR)/libc/%.o: src/libc/%.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { cpp -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -P -x c $< | tools/agbcc/bin/old_agbcc -O2 -fno-builtin -ffunction-sections -o - -; } > $(C_BUILDDIR)/libc/$*.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/libc/$*.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/libc/$*.gen.s

# The JP AGBPrint library was built unoptimised (-O0); AGBPutc lives in its
# own object compiled from the unified source with -O2 because agbcc's -O0 naked-asm handling would
# emit a spurious parameter spill before the function body.
$(C_BUILDDIR)/libisagbprn_a.o: CFLAGS := -O0 -mthumb-interwork -fhex-asm
$(C_BUILDDIR)/libisagbprn_putc.o: CFLAGS := -O2 -mthumb-interwork -fhex-asm
$(C_BUILDDIR)/libisagbprn_b.o: CFLAGS := -O0 -mthumb-interwork -fhex-asm
$(C_BUILDDIR)/libisagbprn_a.o: CPPFLAGS += -DLIBISAGBPRN_PART_A
$(C_BUILDDIR)/libisagbprn_putc.o: CPPFLAGS += -DLIBISAGBPRN_PART_PUTC
$(C_BUILDDIR)/libisagbprn_b.o: CPPFLAGS += -DLIBISAGBPRN_PART_B
$(C_BUILDDIR)/libisagbprn_a.o $(C_BUILDDIR)/libisagbprn_putc.o $(C_BUILDDIR)/libisagbprn_b.o: src/libisagbprn.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $@.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $@.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $@.gen.s

# battle_interface is wired function-by-function (see ld_script_jp.txt), so
# each function gets its own section and the still-asm functions stay in
# asm/battle_interface_mid.s.
$(C_BUILDDIR)/battle_interface.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

# link is wired function-by-function (see ld_script_jp.txt); the still-asm
# functions (ProcessRecvCmds onward) stay in asm/link_mid.s.
$(C_BUILDDIR)/link.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/AgbRfu_LinkManager.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

$(C_BUILDDIR)/link_rfu_2.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/union_room.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/union_room_battle.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/union_room_player_avatar.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/wireless_communication_status_screen.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mystery_gift.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mystery_gift_menu.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections
$(C_BUILDDIR)/mystery_gift_view.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

# link_rfu_3 is wired function-by-function (see ld_script_jp.txt); the
# still-asm functions stay in asm/link_rfu.s.
$(C_BUILDDIR)/link_rfu_3.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm -ffunction-sections

# AgbRfu_LinkManager is wired function-by-function (see ld_script_jp.txt); the
# still-asm Link Manager functions stay in asm/link_rfu.s.
$(C_BUILDDIR)/AgbRfu_LinkManager.o: src/AgbRfu_LinkManager.c
	@mkdir -p $(C_BUILDDIR)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(CC) $(CFLAGS) -o - -; \
		printf '.text\n\t.align\t2, 0\n'; } | awk '/^\t\.size\t/{print; print "\t.align\t2, 0"; next} {print}' | $(AS) $(ASFLAGS) -o $@ -

$(C_BUILDDIR)/link_rfu_3.d: src/link_rfu_3.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/link_rfu_3.d

$(C_BUILDDIR)/link_rfu_3.o: src/link_rfu_3.c Makefile charmap.txt
	@mkdir -p $(C_BUILDDIR)
	@$(CPP) $(CPPFLAGS) -P -x c $< > $(C_BUILDDIR)/link_rfu_3.pre.c
	@$(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt < $(C_BUILDDIR)/link_rfu_3.pre.c > $(C_BUILDDIR)/link_rfu_3.preproc.c
	@$(CC) $(CFLAGS) -o $(C_BUILDDIR)/link_rfu_3.gen.s $(C_BUILDDIR)/link_rfu_3.preproc.c
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/link_rfu_3.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/link_rfu_3.pre.c $(C_BUILDDIR)/link_rfu_3.preproc.c $(C_BUILDDIR)/link_rfu_3.gen.s

$(C_BUILDDIR)/link_rfu_2.o: src/link_rfu_2.c Makefile charmap.txt
	@mkdir -p $(C_BUILDDIR)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; \
		printf '.text\n\t.align\t2, 0\n'; } | awk '/^\t\.section\t\.rodata.rfu_debug/{debug_data=1} /^\t\.text/{debug_data=0} /^\t\.size\t/{print; if (!debug_data) print "\t.align\t2, 0"; next} {print}' | $(AS) $(ASFLAGS) -o $@ -

include sound/song_order.mk
SONG_OBJS := $(patsubst sound/songs/midi/%.s,$(OBJ_DIR)/sound/songs/midi/%.o,$(SONG_SRCS))

DATA_OBJS := $(OBJ_DIR)/data/event_scripts.o $(OBJ_DIR)/data/battle_anim_scripts.o $(OBJ_DIR)/data/battle_scripts_1.o $(OBJ_DIR)/data/field_effect_scripts.o $(OBJ_DIR)/data/battle_scripts_2.o $(OBJ_DIR)/data/battle_ai_scripts.o $(OBJ_DIR)/data/contest_ai_scripts.o $(OBJ_DIR)/data/mystery_event_script_cmd_table.o $(OBJ_DIR)/data/maps.o $(OBJ_DIR)/data/map_events.o  $(OBJ_DIR)/data/mystery_gift.o $(OBJ_DIR)/data/sound_data.o $(OBJ_DIR)/data/rom_padding.o $(OBJ_DIR)/data/rom_tail.o $(OBJ_DIR)/data/multiboot_ereader.o $(OBJ_DIR)/data/multiboot_berry_glitch_fix.o

OBJFILE := $(AS_OBJS) $(C_ASM_OBJS) $(C_OBJECTS) $(SONG_OBJS) $(DATA_OBJS)
OBJFILE_REL := $(patsubst $(OBJ_DIR)/%,%,$(OBJFILE))
NAME := pokeemerald_jp
ROM := $(NAME).gba
ELF := $(NAME).elf
TITLE := POKEMON EMER
GAMECODE := BPEJ

.PHONY: all compare clean check-map-script-owners check-map-json-events

all: $(ROM)

check-map-script-owners:
	python3 tools/audit_map_script_owners.py --strict

check-map-json-events:
	python3 tools/audit_map_event_generation.py

compare: $(ROM)
	$(SHA1SUM) rom_jp.sha1

clean: clean-tools
	rm -rf build $(ROM) $(ELF)
	rm -f $(JP_MAP_GROUP_AGGREGATES)
	rm -f $(JP_STRUCTURED_MAP_EVENTS)
	rm -f $(JP_GENERATED_WILD_ENCOUNTER_HEADERS)
	rm -f $(JP_GENERATED_HEAL_LOCATION_HEADERS)
	rm -f $(JP_GENERATED_REGION_MAP_HEADERS)
	rm -f $(JP_SLOT_MACHINE_INTERMEDIATES)
	rm -f $(JP_MON_MARKINGS_ASSETS)
	rm -f $(JP_USE_POKEBLOCK_ASSETS) $(JP_USE_POKEBLOCK_INTERMEDIATES)
	rm -f $(JP_FLDEFF_MISC_ASSETS)
	rm -f $(JP_BATTLE_ANIM_FAMILY_ASSETS) $(JP_BATTLE_ANIM_FAMILY_INTERMEDIATES)
	rm -f $(JP_EVOLUTION_SCENE_ASSETS) $(JP_EVOLUTION_SCENE_INTERMEDIATES) $(JP_EVOLUTION_SPARKLE_ASSETS) $(JP_EVOLUTION_SPARKLE_INTERMEDIATES)
	rm -f $(JP_BATTLE_ENTRY_ASSETS) $(JP_BATTLE_ENTRY_INTERMEDIATES)
	rm -f $(JP_BATTLE_ANIM_REMAINING_ASSETS) $(JP_BATTLE_ANIM_REMAINING_INTERMEDIATES)
	rm -f $(JP_CONTEST_ASSETS) $(JP_CONTEST_INTERMEDIATES)
	rm -f $(JP_ITEM_ICON_ASSETS) $(JP_ITEM_ICON_INTERMEDIATES)
	rm -f $(JP_ROULETTE_ASSETS) $(JP_ROULETTE_INTERMEDIATES)
	rm -f $(JP_MAIL_ASSETS) $(JP_MAIL_INTERMEDIATES)
	rm -f $(JP_ANIM_MON_FRONT_PIC_ASSETS) $(JP_ANIM_MON_FRONT_PIC_INTERMEDIATES)
	rm -f $(JP_TRAINER_GRAPHICS_ASSETS) $(JP_TRAINER_GRAPHICS_INTERMEDIATES)
	rm -f $(JP_DIRECT_SOUND_ASSETS)
	rm -f $(JP_QUESTION_MARK_AND_OLD_CHARMAP_ASSETS) $(JP_QUESTION_MARK_AND_OLD_CHARMAP_INTERMEDIATES)
	# Keep cleanup commands within the host shell argument limit.
	rm -f $(filter %/front.png.4bpp.lz,$(JP_POKEMON_STILL_ASSETS)) $(patsubst %.lz,%,$(filter %/front.png.4bpp.lz,$(JP_POKEMON_STILL_ASSETS)))
	rm -f $(filter %/back.png.4bpp.lz,$(JP_POKEMON_STILL_ASSETS)) $(patsubst %.lz,%,$(filter %/back.png.4bpp.lz,$(JP_POKEMON_STILL_ASSETS)))
	rm -f $(filter %/normal.pal.gbapal.lz,$(JP_POKEMON_STILL_ASSETS)) $(patsubst %.lz,%,$(filter %/normal.pal.gbapal.lz,$(JP_POKEMON_STILL_ASSETS)))
	rm -f $(filter %/shiny.pal.gbapal.lz,$(JP_POKEMON_STILL_ASSETS)) $(patsubst %.lz,%,$(filter %/shiny.pal.gbapal.lz,$(JP_POKEMON_STILL_ASSETS)))
	rm -f $(filter %.1bpp graphics/pokemon/castform/%,$(JP_POKEMON_STILL_ASSETS)) $(filter graphics/pokemon/castform/%,$(JP_POKEMON_STILL_INTERMEDIATES))
	rm -f $(JP_CONTEST_RESULTS_ASSETS)
	rm -f $(JP_FRONTIER_UI_ASSETS) $(JP_FRONTIER_UI_INTERMEDIATES)

# All build artifacts wait for the host-tool chain, so a fresh checkout can
# safely use `make -j` without racing the C/asset rules against tool builds.
$(OBJFILE) $(ELF) $(ROM): | tools
$(OBJFILE): | include/constants/region_map_sections.h

# Match pokeemerald's generic LZ77 asset rule.  Individual C targets declare
# their generated .lz prerequisites so a clean checkout rebuilds them safely.
%.lz: % | tools
	$(GFX) $< $@


%.4bpp: %.png | tools
	$(GFX) $< $@

graphics/easy_chat/%.png.4bpp: graphics/easy_chat/%.png | tools
	$(GFX) $< $@

graphics/easy_chat/%.png.gbapal: graphics/easy_chat/%.png | tools
	$(GFX) $< $@

graphics/easy_chat/%.pal.gbapal: graphics/easy_chat/%.pal | tools
	$(GFX) $< $@

graphics/rotating_gates/%.png.4bpp: graphics/rotating_gates/%.png | tools
	$(GFX) $< $@

graphics/battle_frontier/factory_screen/%.png.4bpp: graphics/battle_frontier/factory_screen/%.png | tools
	$(GFX) $< $@



graphics/cave_transition/%.png.4bpp: graphics/cave_transition/%.png | tools
	$(GFX) $< $@

graphics/cave_transition/%.pal.gbapal: graphics/cave_transition/%.pal | tools
	$(GFX) $< $@

graphics/battle_frontier/factory_screen/%.pal.gbapal: graphics/battle_frontier/factory_screen/%.pal | tools
	$(GFX) $< $@

graphics/field_effects/pics/%.png.4bpp: graphics/field_effects/pics/%.png | tools
	$(GFX) $< $@

graphics/field_effects/palettes/%.pal.gbapal: graphics/field_effects/palettes/%.pal | tools
	$(GFX) $< $@

graphics/field_effects/pics/%.png_mwidth_2__mheight_1.4bpp: graphics/field_effects/pics/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 1

graphics/field_effects/pics/%.png_mwidth_2__mheight_2.4bpp: graphics/field_effects/pics/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 2

graphics/field_effects/pics/%.png_mwidth_2__mheight_4.4bpp: graphics/field_effects/pics/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 4

graphics/field_effects/pics/%.png_mwidth_4__mheight_4.4bpp: graphics/field_effects/pics/%.png | tools
	$(GFX) $< $@ -mwidth 4 -mheight 4

graphics/object_events/pics/%.png.4bpp: graphics/object_events/pics/%.png | tools
	$(GFX) $< $@

graphics/object_events/palettes/%.pal.gbapal: graphics/object_events/palettes/%.pal | tools
	$(GFX) $< $@

graphics/object_events/pics/pokemon/%.png_mwidth_2__mheight_4.4bpp: graphics/object_events/pics/pokemon/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 4

graphics/object_events/pics/pokemon/%.png_mwidth_4__mheight_4.4bpp: graphics/object_events/pics/pokemon/%.png | tools
	$(GFX) $< $@ -mwidth 4 -mheight 4

graphics/object_events/pics/people/%.png_mwidth_2__mheight_4.4bpp: graphics/object_events/pics/people/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 4

graphics/object_events/pics/people/%.png_mwidth_4__mheight_4.4bpp: graphics/object_events/pics/people/%.png | tools
	$(GFX) $< $@ -mwidth 4 -mheight 4

graphics/object_events/pics/berry_trees/%.png_mwidth_2__mheight_2.4bpp: graphics/object_events/pics/berry_trees/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 2

graphics/object_events/pics/berry_trees/%.png_mwidth_2__mheight_4.4bpp: graphics/object_events/pics/berry_trees/%.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 4


%.gbapal: %.pal | tools
	$(GFX) $< $@

%.gbapal: %.png | tools
	$(GFX) $< $@

graphics/interface/%.pal.gbapal: graphics/interface/%.pal | tools
	$(GFX) $< $@

graphics/interface/%.png.4bpp: graphics/interface/%.png | tools
	$(GFX) $< $@

graphics/interface/%.png.gbapal: graphics/interface/%.png | tools
	$(GFX) $< $@

# Keep the JP Egg Hatch graphics reproducible from tracked PNG/PAL inputs.
$(C_BUILDDIR)/egg_hatch.d: src/egg_hatch.c | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/egg_hatch.d

$(C_BUILDDIR)/egg_hatch.o: src/egg_hatch.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/egg_hatch.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/egg_hatch.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/egg_hatch.gen.s

# Keep Evolution Sparkle graphics reproducible from the tracked PNG input.
$(C_BUILDDIR)/evolution_graphics.d: src/evolution_graphics.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/evolution_graphics.d

$(C_BUILDDIR)/evolution_graphics.o: src/evolution_graphics.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/evolution_graphics.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/evolution_graphics.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/evolution_graphics.gen.s

# Keep Match Call UI graphics reproducible from tracked PNG inputs.
$(C_BUILDDIR)/match_call.d: src/match_call.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/match_call.d

$(C_BUILDDIR)/match_call.o: src/match_call.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/match_call.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/match_call.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/match_call.gen.s

# Keep the Pokedex caught-ball graphic reproducible from its tracked PNG input.
$(C_BUILDDIR)/pokedex.d: src/pokedex.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokedex.d

$(C_BUILDDIR)/pokedex.o: src/pokedex.c Makefile charmap.txt include/battle_main.h include/pokedex.h \
	src/data/pokemon/pokedex_orders.h \
	src/data/pokemon/pokedex_text.h \
	src/data/pokemon/pokedex_entries.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokedex.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokedex.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokedex.gen.s

$(ROM): $(ELF)
	$(OBJCOPY) -O binary $< $@

$(ELF): %.elf: $(OBJFILE) ld_script_jp.txt sym_ewram_jp.txt sym_iwram_jp.txt
	cd $(OBJ_DIR) && ../../$(LD) -T ../../ld_script_jp.txt -Map ../../$*.map -o ../../$@ $(OBJFILE_REL) -L ../../tools/agbcc/lib -lgcc
	$(GBAFIX) -t"$(TITLE)" -c$(GAMECODE) -m01 --silent $@

$(AS_OBJS): $(OBJ_DIR)/asm/%.o: asm/%.s
	@mkdir -p $(dir $@)
	$(AS) $(ASFLAGS) -o $@ $<

$(filter-out $(C_ASM_PREPROC_OBJS),$(C_ASM_OBJS)): $(OBJ_DIR)/src/%.o: src/%.s
	@mkdir -p $(dir $@)
	$(AS) $(ASFLAGS) -o $@ $<

$(C_ASM_PREPROC_OBJS): $(OBJ_DIR)/src/%.o: src/%.s Makefile $(PREPROC) charmap.txt constants/gba_constants.inc
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) -i $< charmap.txt < $< | $(AS) $(ASFLAGS) -o $@ -

$(C_BUILDDIR)/rom_header_gf.o: src/rom_header_gf.c Makefile

$(SONG_OBJS): $(OBJ_DIR)/sound/songs/midi/%.o: sound/songs/midi/%.s
	@mkdir -p $(dir $@)
	$(AS) $(ASFLAGS) -o $@ $<

$(C_BUILDDIR)/item.o: src/item.c src/data/items.h src/data/text/item_descriptions.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/item.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/item.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/item.gen.s

$(C_BUILDDIR)/pokenav_match_call_gfx.d: src/pokenav_match_call_gfx.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_match_call_gfx.d

$(C_BUILDDIR)/pokenav_match_call_gfx.o: src/pokenav_match_call_gfx.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_match_call_gfx.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_match_call_gfx.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_match_call_gfx.gen.s

$(C_BUILDDIR)/battle_script_commands.o: src/battle_script_commands.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_script_commands.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_script_commands.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_script_commands.gen.s

$(C_BUILDDIR)/pokenav_region_map.d: src/pokenav_region_map.c Makefile include/constants/region_map_sections.h | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_region_map.d

$(C_BUILDDIR)/pokenav_region_map.o: src/pokenav_region_map.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_region_map.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_region_map.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_region_map.gen.s

$(C_BUILDDIR)/field_specials.d: src/field_specials.c Makefile include/constants/heal_locations.h | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/field_specials.d

$(C_BUILDDIR)/field_specials.o: src/field_specials.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/field_specials.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/field_specials.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/field_specials.gen.s

$(C_BUILDDIR)/pokenav_conditions_gfx_tail.o: CFLAGS := -mthumb-interwork -O2 -fhex-asm
$(C_BUILDDIR)/pokenav_conditions_gfx_tail.o: CPPFLAGS += -DPOKENAV_CONDITIONS_GFX_TAIL
$(C_BUILDDIR)/pokenav_conditions_gfx_tail.o: src/pokenav_conditions_gfx.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $@.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $@.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $@.gen.s
$(C_BUILDDIR)/pokenav_conditions_gfx.d: src/pokenav_conditions_gfx.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_conditions_gfx.d

$(C_BUILDDIR)/pokenav_conditions_gfx.o: src/pokenav_conditions_gfx.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_conditions_gfx.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_conditions_gfx.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_conditions_gfx.gen.s

$(C_BUILDDIR)/pokenav_ribbons_summary.d: src/pokenav_ribbons_summary.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_ribbons_summary.d

$(C_BUILDDIR)/pokenav_ribbons_summary.o: src/pokenav_ribbons_summary.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_ribbons_summary.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_ribbons_summary.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_ribbons_summary.gen.s
$(C_BUILDDIR)/braille.o: src/braille.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/braille.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/braille.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/braille.gen.s
$(C_BUILDDIR)/mirage_tower.d: src/mirage_tower.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/mirage_tower.d

$(C_BUILDDIR)/mirage_tower.o: src/mirage_tower.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mirage_tower.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mirage_tower.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mirage_tower.gen.s
$(C_BUILDDIR)/battle_transition_frontier.o: src/battle_transition_frontier.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_transition_frontier.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_transition_frontier.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_transition_frontier.gen.s
$(C_BUILDDIR)/mystery_event_msg.o: src/mystery_event_msg.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mystery_event_msg.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mystery_event_msg.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mystery_event_msg.gen.s
$(C_BUILDDIR)/pokemon_summary_screen.o: src/pokemon_summary_screen.c Makefile charmap.txt include/constants/pokemon.h include/global.h src/data/text/nature_names.h \
	src/data/text/move_descriptions.h include/pokemon_summary_screen.h \
	include/constants/moves.h include/graphics.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokemon_summary_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokemon_summary_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokemon_summary_screen.gen.s
$(C_BUILDDIR)/graphics.o: src/graphics.c src/data/graphics/rayquaza_scene.h src/data/graphics/berries.h src/data/graphics/pokeballs.h \
	graphics/summary_screen/effect_battle.bin graphics/summary_screen/effect_contest.bin graphics/summary_screen/effect_cancel.bin \
	graphics/battle_anims/sprites/flying_dirt.png.4bpp.lz graphics/battle_anims/sprites/flying_dirt.png.gbapal.lz \
	graphics/battle_anims/backgrounds/sandstorm_brew.bin.lz graphics/battle_anims/backgrounds/sandstorm_brew.png.4bpp.lz \
	graphics/battle_anims/sprites/metal_sound_waves.png.4bpp.lz graphics/battle_anims/sprites/metal_sound_waves.png.gbapal.lz \
	graphics/battle_anims/backgrounds/ice.png.4bpp.lz graphics/battle_anims/backgrounds/ice.png.gbapal.lz \
	graphics/battle_anims/backgrounds/ice.bin.lz graphics/battle_anims/sprites/icicle_spear.png.4bpp.lz \
	graphics/battle_anims/sprites/icicle_spear.png.gbapal.lz \
	graphics/contest/nextturn.png.4bpp.lz graphics/contest/nextturn_numbers.png.4bpp \
	graphics/contest/nextturn_random.png.4bpp \
	graphics/contest/applause.png.4bpp.lz graphics/contest/applause_meter.png.4bpp \
	graphics/contest/nextturn.png.gbapal \
	graphics/battle_anims/unused/unknown_1.bin graphics/battle_anims/unused/unknown_2.bin graphics/battle_anims/unused/unknown_3.bin \
	graphics/battle_anims/sprites/splash.png.4bpp.lz graphics/battle_anims/sprites/splash.png.gbapal.lz \
	graphics/battle_anims/sprites/sweat_bead.png.4bpp.lz graphics/battle_anims/sprites/pokeblock.png.4bpp.lz \
	graphics/battle_anims/sprites/pokeblock.png.gbapal.lz graphics/battle_anims/sprites/gem_1.png.4bpp.lz \
	graphics/battle_anims/sprites/gem_2.png.4bpp.lz graphics/battle_anims/sprites/gem_3.png.4bpp.lz \
	graphics/battle_anims/sprites/gem_1.png.gbapal.lz graphics/battle_anims/backgrounds/in_air.png.4bpp.lz \
	graphics/battle_anims/backgrounds/in_air.png.gbapal.lz graphics/battle_anims/backgrounds/in_air.bin.lz \
	graphics/battle_anims/sprites/protect.png.4bpp.lz graphics/battle_anims/sprites/protect.png.gbapal.lz \
	graphics/battle_anims/backgrounds/water_muddy.pal.gbapal.lz  \
	graphics/pokemon/egg/icon.png.4bpp graphics/battle_anims/backgrounds/ghost.png.4bpp.lz \
	graphics/battle_anims/backgrounds/ghost.png.gbapal.lz graphics/battle_anims/backgrounds/ghost.bin.lz \
	graphics/battle_anims/sprites/whip_hit.pal.gbapal.lz graphics/battle_anims/backgrounds/solarbeam.pal.gbapal.lz \
	graphics/battle_anims/backgrounds/solarbeam.bin.lz \
	graphics/battle_anims/backgrounds/cosmic.png.gbapal.lz graphics/battle_anims/backgrounds/cosmic.png.4bpp.lz \
	graphics/battle_anims/backgrounds/cosmic.bin.lz graphics/battle_anims/sprites/slam_hit_2.png.gbapal.lz \
	graphics/battle_anims/sprites/slam_hit_2.png.4bpp.lz \
	graphics/battle_anims/backgrounds/fog.bin.lz graphics/battle_anims/sprites/weather_ball.png.gbapal.lz \
	graphics/battle_anims/sprites/weather_ball.png.4bpp.lz graphics/battle_anims/backgrounds/scary_face_player.bin.lz \
	graphics/battle_anims/backgrounds/scary_face_opponent.bin.lz graphics/battle_anims/backgrounds/scary_face_contest.bin.lz \
	graphics/battle_anims/sprites/hail.png.4bpp.lz graphics/battle_anims/sprites/hail.png.gbapal.lz \
	graphics/battle_anims/sprites/green_spike.png.4bpp.lz graphics/battle_anims/sprites/green_spike.png.gbapal.lz \
	graphics/battle_anims/sprites/white_circle_of_light.pal.gbapal.lz graphics/battle_anims/sprites/glowy_blue_orb.pal.gbapal.lz \
	graphics/battle_anims/sprites/recycle.png.4bpp.lz graphics/battle_anims/sprites/recycle.png.gbapal.lz \
	graphics/battle_anims/sprites/red_particles.png.4bpp.lz graphics/battle_anims/sprites/red_particles.png.gbapal.lz \
	graphics/battle_anims/sprites/dirt_mound.png.4bpp.lz graphics/battle_anims/sprites/dirt_mound.png.gbapal.lz \
	graphics/battle_anims/backgrounds/fissure.png.4bpp.lz graphics/battle_anims/backgrounds/fissure.png.gbapal.lz \
	graphics/battle_anims/backgrounds/fissure.bin.lz graphics/battle_anims/sprites/bird.png.4bpp.lz \
	graphics/battle_anims/sprites/bird.png.gbapal.lz graphics/battle_anims/sprites/cross_impact.png.4bpp.lz \
	graphics/battle_anims/sprites/cross_impact.png.gbapal.lz \
	graphics/battle_anims/backgrounds/water.png.4bpp.lz graphics/battle_anims/backgrounds/water.png.gbapal.lz \
	graphics/battle_anims/backgrounds/water_opponent.bin.lz graphics/battle_anims/backgrounds/water_player.bin.lz \
	graphics/battle_anims/backgrounds/water_contest.bin.lz graphics/battle_anims/sprites/slash_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/white_shadow.png.4bpp.lz graphics/battle_anims/sprites/white_shadow.png.gbapal.lz \
	$(wildcard graphics/bag/* graphics/berries/* graphics/pokeblock/* graphics/pokenav/*.lz graphics/pokenav/*.gbapal graphics/pokenav/left_headers/*.lz graphics/pokenav/left_headers/*.gbapal graphics/unused/cherry.* graphics/unused/jp/menu_specialized/* graphics/pokemon/icon_palettes/*.gbapal) Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/graphics.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/graphics.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/graphics.gen.s

$(C_BUILDDIR)/graphics.d: src/graphics.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/graphics.d

$(C_BUILDDIR)/battle_factory_screen.o: src/battle_factory_screen.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_factory_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_factory_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_factory_screen.gen.s

$(C_BUILDDIR)/menu.o: src/menu.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/menu.gen.s

$(C_BUILDDIR)/starter_choose.o: src/starter_choose.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/starter_choose.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/starter_choose.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/starter_choose.gen.s

$(C_BUILDDIR)/wallclock.o: src/wallclock.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/wallclock.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/wallclock.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/wallclock.gen.s

$(C_BUILDDIR)/fldeff_flash.o: src/fldeff_flash.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/fldeff_flash.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/fldeff_flash.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/fldeff_flash.gen.s

$(C_BUILDDIR)/text_window.o: src/text_window.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/text_window.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/text_window.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/text_window.gen.s

$(C_BUILDDIR)/berry_crush.o: src/berry_crush.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/berry_crush.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/berry_crush.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/berry_crush.gen.s

$(C_BUILDDIR)/sound_check.o: src/sound_check.c src/data/sound_check.h charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/sound_check.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/sound_check.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/sound_check.gen.s

$(C_BUILDDIR)/berry_blender.o: src/berry_blender.c charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/berry_blender.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/berry_blender.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/berry_blender.gen.s

$(C_BUILDDIR)/dodrio_berry_picking.o: src/dodrio_berry_picking.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/dodrio_berry_picking.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/dodrio_berry_picking.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/dodrio_berry_picking.gen.s

$(C_BUILDDIR)/field_weather.o: src/field_weather.c $(wildcard graphics/weather/drought/*)
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/field_weather.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/field_weather.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/field_weather.gen.s

$(C_BUILDDIR)/field_weather_effect.o: src/field_weather_effect.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/field_weather_effect.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/field_weather_effect.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/field_weather_effect.gen.s

$(C_BUILDDIR)/field_effect.o: src/field_effect.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/field_effect.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/field_effect.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/field_effect.gen.s

$(C_BUILDDIR)/map_name_popup.d: src/map_name_popup.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/map_name_popup.d

$(C_BUILDDIR)/map_name_popup.o: src/map_name_popup.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/map_name_popup.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/map_name_popup.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/map_name_popup.gen.s
$(C_BUILDDIR)/item_menu_icons.d: src/item_menu_icons.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/item_menu_icons.d

$(C_BUILDDIR)/item_menu_icons.o: src/item_menu_icons.c $(wildcard graphics/bag/rotating_ball.* graphics/unused/cherry.*) Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/item_menu_icons.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/item_menu_icons.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/item_menu_icons.gen.s
$(C_BUILDDIR)/pokenav_menu_handler_gfx.d: src/pokenav_menu_handler_gfx.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_menu_handler_gfx.d

$(C_BUILDDIR)/pokenav_menu_handler_gfx.o: src/pokenav_menu_handler_gfx.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_menu_handler_gfx.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_menu_handler_gfx.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_menu_handler_gfx.gen.s

$(C_BUILDDIR)/pokenav_list.d: src/pokenav_list.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_list.d

$(C_BUILDDIR)/pokenav_list.o: src/pokenav_list.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_list.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_list.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_list.gen.s




$(C_BUILDDIR)/pokenav_match_call_list.o: src/pokenav_match_call_list.c src/data/text/match_call_messages.h charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_match_call_list.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_match_call_list.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_match_call_list.gen.s

$(C_BUILDDIR)/menu_specialized.d: src/menu_specialized.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/menu_specialized.d

$(C_BUILDDIR)/menu_specialized.o: src/menu_specialized.c Makefile charmap.txt include/pokemon_summary_screen.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/menu_specialized.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/menu_specialized.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/menu_specialized.gen.s

$(C_BUILDDIR)/pokenav_match_call_data.d: src/pokenav_match_call_data.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_match_call_data.d

$(C_BUILDDIR)/pokenav_match_call_data.o: src/pokenav_match_call_data.c charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_match_call_data.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_match_call_data.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_match_call_data.gen.s

$(C_BUILDDIR)/trainer_hill.o: src/trainer_hill.c Makefile charmap.txt src/data/battle_frontier/trainer_hill.h $(wildcard graphics/trainer_hill/maps_jp/floor_?/*)
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/trainer_hill.gen.s
	@awk '/^\.Lfe[0-9]:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/trainer_hill.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/trainer_hill.gen.s

$(C_BUILDDIR)/trade.d: src/trade.c src/data/trade.h Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/trade.d

$(C_BUILDDIR)/trade.o: src/trade.c src/data/trade.h Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/trade.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/trade.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/trade.gen.s


$(C_BUILDDIR)/start_menu.d: src/start_menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/start_menu.d

$(C_BUILDDIR)/start_menu.o: src/start_menu.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/start_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/start_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/start_menu.gen.s

$(C_BUILDDIR)/contest.d: src/contest.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/contest.d

$(C_BUILDDIR)/contest.o: src/contest.c src/data/contest_opponents.h src/data/contest_text_tables.h charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/contest.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/contest.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/contest.gen.s

$(C_BUILDDIR)/berry.o: src/berry.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/berry.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/berry.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/berry.gen.s

# Encode the JP-only unused task-overflow text while preserving the module code.
$(C_BUILDDIR)/battle_anim_status_effects.o: src/battle_anim_status_effects.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_anim_status_effects.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_anim_status_effects.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_anim_status_effects.gen.s

# JP fixed-width default names in strings.c use _()/__() charmap literals.
$(C_BUILDDIR)/strings.o: src/strings.c charmap.txt Makefile include/strings.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/strings.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/strings.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/strings.gen.s

$(C_BUILDDIR)/text_input_strings.o: src/text_input_strings.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/text_input_strings.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/text_input_strings.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/text_input_strings.gen.s

$(C_BUILDDIR)/naming_screen.o: src/naming_screen.c charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/naming_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/naming_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/naming_screen.gen.s

$(C_BUILDDIR)/reset_rtc_screen.o: src/reset_rtc_screen.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/reset_rtc_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/reset_rtc_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/reset_rtc_screen.gen.s

$(C_BUILDDIR)/trainer_card.o: src/trainer_card.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/trainer_card.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/trainer_card.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/trainer_card.gen.s


$(C_BUILDDIR)/frontier_pass.o: src/frontier_pass.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/frontier_pass.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/frontier_pass.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/frontier_pass.gen.s

$(C_BUILDDIR)/pokemon_storage_system.o: src/pokemon_storage_system.c Makefile graphics_file_rules.mk charmap.txt \
	src/data/wallpapers.h include/constants/moves.h include/constants/maps.h include/constants/map_groups.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokemon_storage_system.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokemon_storage_system.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokemon_storage_system.gen.s

$(C_BUILDDIR)/move_relearner.d: src/move_relearner.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/move_relearner.d

$(C_BUILDDIR)/move_relearner.o: Makefile charmap.txt

$(C_BUILDDIR)/cable_car.o: src/cable_car.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/cable_car.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/cable_car.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/cable_car.gen.s

$(C_BUILDDIR)/intro.o: src/intro.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/intro.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/intro.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/intro.gen.s

$(C_BUILDDIR)/field_region_map.o: src/field_region_map.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/field_region_map.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/field_region_map.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/field_region_map.gen.s

$(C_BUILDDIR)/option_menu.o: src/option_menu.c charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/option_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/option_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/option_menu.gen.s

$(C_BUILDDIR)/hall_of_fame.o: src/hall_of_fame.c charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/hall_of_fame.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/hall_of_fame.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/hall_of_fame.gen.s

$(C_BUILDDIR)/credits.d: src/credits.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/credits.d

$(C_BUILDDIR)/credits.o: src/credits.c src/data/credits.h charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/credits.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/credits.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/credits.gen.s

$(C_BUILDDIR)/diploma.d: src/diploma.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/diploma.d

$(C_BUILDDIR)/diploma.o: src/diploma.c charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/diploma.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/diploma.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/diploma.gen.s

$(C_BUILDDIR)/event_object_movement.d: src/event_object_movement.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/event_object_movement.d

$(C_BUILDDIR)/event_object_movement.o: src/event_object_movement.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/event_object_movement.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/event_object_movement.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/event_object_movement.gen.s

$(C_BUILDDIR)/tileset_anims.d: src/tileset_anims.c | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/tileset_anims.d

$(C_BUILDDIR)/tileset_anims.o: src/tileset_anims.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/tileset_anims.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/tileset_anims.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/tileset_anims.gen.s

$(C_BUILDDIR)/rotating_gate.o: src/rotating_gate.c graphics/rotating_gates/l1.png.4bpp graphics/rotating_gates/l2.png.4bpp graphics/rotating_gates/l3.png.4bpp graphics/rotating_gates/l4.png.4bpp graphics/rotating_gates/t1.png.4bpp graphics/rotating_gates/t2.png.4bpp graphics/rotating_gates/t3.png.4bpp graphics/rotating_gates/t4.png.4bpp
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/rotating_gate.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/rotating_gate.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/rotating_gate.gen.s

$(C_BUILDDIR)/easy_chat.o: src/easy_chat.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/easy_chat.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/easy_chat.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/easy_chat.gen.s

$(C_BUILDDIR)/text.d: src/text.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/text.d

$(C_BUILDDIR)/text.o: src/text.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/text.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/text.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/text.gen.s

$(C_BUILDDIR)/fonts.d: src/fonts.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/fonts.d

$(C_BUILDDIR)/fonts.o: src/fonts.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/fonts.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/fonts.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/fonts.gen.s

$(C_BUILDDIR)/sprite.o: src/sprite.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/sprite.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/sprite.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/sprite.gen.s

$(C_BUILDDIR)/string_util.o: src/string_util.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/string_util.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/string_util.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/string_util.gen.s

$(C_BUILDDIR)/wireless_communication_status_screen.o: src/wireless_communication_status_screen.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/wireless_communication_status_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/wireless_communication_status_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/wireless_communication_status_screen.gen.s

$(C_BUILDDIR)/mystery_gift_menu.o: src/mystery_gift_menu.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mystery_gift_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mystery_gift_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mystery_gift_menu.gen.s

$(C_BUILDDIR)/mystery_gift_view.o: src/mystery_gift_view.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mystery_gift_view.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mystery_gift_view.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mystery_gift_view.gen.s

$(C_BUILDDIR)/mystery_gift_scripts.o: src/mystery_gift_scripts.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mystery_gift_scripts.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mystery_gift_scripts.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mystery_gift_scripts.gen.s

$(C_BUILDDIR)/union_room_chat.o: src/union_room_chat.c Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/union_room_chat.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/union_room_chat.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/union_room_chat.gen.s

$(C_BUILDDIR)/union_room.o: src/union_room.c src/data/union_room.h Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/union_room.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/union_room.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/union_room.gen.s

$(C_BUILDDIR)/%.o: src/%.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/$*.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/$*.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/$*.gen.s

$(C_BUILDDIR)/trainer_see.d: src/trainer_see.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/trainer_see.d

$(C_BUILDDIR)/trainer_see.o: src/trainer_see.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@$(CPP) $(CPPFLAGS) -P -x c $< > $(C_BUILDDIR)/trainer_see.pre.c
	@$(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt < $(C_BUILDDIR)/trainer_see.pre.c > $(C_BUILDDIR)/trainer_see.preproc.c
	@$(CC) $(CFLAGS) -o $(C_BUILDDIR)/trainer_see.gen.s $(C_BUILDDIR)/trainer_see.preproc.c
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/trainer_see.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/trainer_see.pre.c $(C_BUILDDIR)/trainer_see.preproc.c $(C_BUILDDIR)/trainer_see.gen.s

$(C_BUILDDIR)/battle_interface.o: src/battle_interface.c Makefile charmap.txt
	@mkdir -p $(C_BUILDDIR)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; \
		printf '.text\n\t.align\t2, 0\n'; } | awk '/^\t\.size\t/{print; print "\t.align\t2, 0"; next} {print}' | $(AS) $(ASFLAGS) -o $@ -

$(C_BUILDDIR)/link.d: src/link.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/link.d

$(C_BUILDDIR)/link.o: src/link.c Makefile charmap.txt
	@mkdir -p $(C_BUILDDIR)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; \
		printf '.text\n\t.align\t2, 0\n'; } | awk '/^\t\.size\t.*\.Lfe[0-9]+-/{print; print "\t.align\t2, 0"; next} {print}' | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/event_scripts.d: data/event_scripts.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/event_scripts.d

$(OBJ_DIR)/data/event_scripts.o: data/event_scripts.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/battle_anim_scripts.d: data/battle_anim_scripts.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/battle_anim_scripts.d

$(OBJ_DIR)/data/battle_anim_scripts.o: data/battle_anim_scripts.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/battle_scripts_1.d: data/battle_scripts_1.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/battle_scripts_1.d

$(OBJ_DIR)/data/battle_scripts_1.o: data/battle_scripts_1.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/field_effect_scripts.d: data/field_effect_scripts.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/field_effect_scripts.d

$(OBJ_DIR)/data/field_effect_scripts.o: data/field_effect_scripts.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/battle_scripts_2.d: data/battle_scripts_2.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/battle_scripts_2.d

$(OBJ_DIR)/data/battle_scripts_2.o: data/battle_scripts_2.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/battle_ai_scripts.d: data/battle_ai_scripts.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/battle_ai_scripts.d

$(OBJ_DIR)/data/battle_ai_scripts.o: data/battle_ai_scripts.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/contest_ai_scripts.d: data/contest_ai_scripts.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/contest_ai_scripts.d

$(OBJ_DIR)/data/contest_ai_scripts.o: data/contest_ai_scripts.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/mystery_event_script_cmd_table.d: data/mystery_event_script_cmd_table.s | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/mystery_event_script_cmd_table.d

$(OBJ_DIR)/data/mystery_event_script_cmd_table.o: data/mystery_event_script_cmd_table.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/map_events.o: data/map_events.s baserom_jp.gba data/maps/events.inc $(JP_STRUCTURED_MAP_EVENTS)
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) -I include - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -


$(OBJ_DIR)/data/maps.o: data/maps.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -




$(OBJ_DIR)/data/data_b2c_mid2.o: data/data_b2c_mid2.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/data_b2c_mid3.o: data/data_b2c_mid3.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/data_b2c_mid4.o: data/data_b2c_mid4.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/data_b2c_mid8.o: data/data_b2c_mid8.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/mystery_gift.d: data/mystery_gift.s Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(OBJ_DIR)/data/mystery_gift.d

$(OBJ_DIR)/data/mystery_gift.o: data/mystery_gift.s charmap.txt Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(CPP) $(CPPFLAGS) - | $(PREPROC) -ie $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/sound_data.o: data/sound_data.s baserom_jp.gba charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/rom_padding.o: data/rom_padding.s baserom_jp.gba
	@mkdir -p $(dir $@)
	$(AS) $(ASFLAGS) -o $@ $<

$(OBJ_DIR)/data/rom_tail.o: data/rom_tail.s baserom_jp.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -



$(OBJ_DIR)/data/multiboot_ereader.o: data/multiboot_ereader.s data/mb_ereader.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(OBJ_DIR)/data/multiboot_berry_glitch_fix.o: data/multiboot_berry_glitch_fix.s data/mb_berry_fix.gba
	@mkdir -p $(dir $@)
	@set -o pipefail; $(PREPROC) $< charmap.txt | $(AS) $(ASFLAGS) -o $@ -

$(C_BUILDDIR)/libc/mprec.o: src/libc/mprec.c
	@mkdir -p $(C_BUILDDIR)/libc
	@set -o pipefail; { cpp -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -I tools/agbcc-src/libc/stdlib -D__IEEE_LITTLE_ENDIAN -nostdinc -undef -P -x c $< | tools/agbcc/bin/old_agbcc -O2 -fno-builtin -ffunction-sections -o - -; } > $(C_BUILDDIR)/libc/mprec_gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/libc/mprec_gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/libc/mprec_gen.s

JP_SLOT_MACHINE_INTERMEDIATES := $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_pikachu.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_machine.png.4bpp \
    $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp

$(C_BUILDDIR)/slot_machine.d: src/slot_machine.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/slot_machine.d

$(C_BUILDDIR)/slot_machine.o: src/slot_machine.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/slot_machine.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/slot_machine.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/slot_machine.gen.s


JP_MON_MARKINGS_MENU_ASSETS := graphics/interface/mon_markings_menu.png.gbapal \
    graphics/interface/mon_markings_menu.png.4bpp
JP_MON_MARKINGS_COMBO_ASSETS := graphics/interface/mon_markings.png.gbapal \
    graphics/interface/mon_markings.png.4bpp
JP_MON_MARKINGS_ASSETS := $(JP_MON_MARKINGS_MENU_ASSETS) $(JP_MON_MARKINGS_COMBO_ASSETS)

$(C_BUILDDIR)/graphics.o: $(JP_MON_MARKINGS_MENU_ASSETS)

JP_USE_POKEBLOCK_ASSETS := graphics/pokeblock/use_screen/updown.png.gbapal \
    graphics/pokeblock/use_screen/updown.png.4bpp \
    graphics/pokeblock/use_screen/condition.png.4bpp.lz \
    graphics/pokeblock/use_screen/condition.png.gbapal \
    graphics/pokeblock/use_screen/mon_frame.png.4bpp \
    graphics/pokeblock/use_screen/mon_frame.bin.lz \
    graphics/pokeblock/use_screen/graph.png.gbapal \
    graphics/pokeblock/use_screen/graph.png.4bpp.lz \
    graphics/pokeblock/use_screen/graph.bin.lz \
    graphics/pokeblock/use_screen/nature.pal.gbapal \
    graphics/pokeblock/use_screen/graph_data.bin.lz
JP_USE_POKEBLOCK_INTERMEDIATES := graphics/pokeblock/use_screen/condition.png.4bpp \
    graphics/pokeblock/use_screen/graph.png.4bpp

graphics/pokeblock/use_screen/%.png.4bpp: graphics/pokeblock/use_screen/%.png | tools
	$(GFX) $< $@

graphics/pokeblock/use_screen/%.png.gbapal: graphics/pokeblock/use_screen/%.png | tools
	$(GFX) $< $@

# The native JP graph contains 125 tiles, rather than the US 208-tile image.
graphics/pokeblock/use_screen/graph.png.4bpp: graphics/pokeblock/use_screen/graph.png | tools
	$(GFX) $< $@ -num_tiles 125

graphics/pokeblock/use_screen/nature.pal.gbapal: graphics/pokeblock/use_screen/nature.pal | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_USE_POKEBLOCK_ASSETS)
$(C_BUILDDIR)/use_pokeblock.o: $(JP_USE_POKEBLOCK_ASSETS) graphics/pokeblock/use_screen/mon_frame_pal.bin

$(C_BUILDDIR)/use_pokeblock.o: src/use_pokeblock.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/use_pokeblock.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/use_pokeblock.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/use_pokeblock.gen.s

$(C_BUILDDIR)/mon_markings.d: src/mon_markings.c | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/mon_markings.d

$(C_BUILDDIR)/mon_markings.o: src/mon_markings.c charmap.txt $(JP_MON_MARKINGS_COMBO_ASSETS)
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mon_markings.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mon_markings.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mon_markings.gen.s

$(C_BUILDDIR)/battle_records.d: src/battle_records.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_records.d

$(C_BUILDDIR)/battle_records.o: src/battle_records.c Makefile charmap.txt graphics/trainer_hill/records_window.bin
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_records.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_records.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_records.gen.s

include audio_rules.mk
include graphics_file_rules.mk

JP_MON_ICON_GFX := graphics/pokemon/abra/icon.png.4bpp \
	graphics/pokemon/absol/icon.png.4bpp \
	graphics/pokemon/aerodactyl/icon.png.4bpp \
	graphics/pokemon/aggron/icon.png.4bpp \
	graphics/pokemon/aipom/icon.png.4bpp \
	graphics/pokemon/alakazam/icon.png.4bpp \
	graphics/pokemon/altaria/icon.png.4bpp \
	graphics/pokemon/ampharos/icon.png.4bpp \
	graphics/pokemon/anorith/icon.png.4bpp \
	graphics/pokemon/arbok/icon.png.4bpp \
	graphics/pokemon/arcanine/icon.png.4bpp \
	graphics/pokemon/ariados/icon.png.4bpp \
	graphics/pokemon/armaldo/icon.png.4bpp \
	graphics/pokemon/aron/icon.png.4bpp \
	graphics/pokemon/articuno/icon.png.4bpp \
	graphics/pokemon/azumarill/icon.png.4bpp \
	graphics/pokemon/azurill/icon.png.4bpp \
	graphics/pokemon/bagon/icon.png.4bpp \
	graphics/pokemon/baltoy/icon.png.4bpp \
	graphics/pokemon/banette/icon.png.4bpp \
	graphics/pokemon/barboach/icon.png.4bpp \
	graphics/pokemon/bayleef/icon.png.4bpp \
	graphics/pokemon/beautifly/icon.png.4bpp \
	graphics/pokemon/beedrill/icon.png.4bpp \
	graphics/pokemon/beldum/icon.png.4bpp \
	graphics/pokemon/bellossom/icon.png.4bpp \
	graphics/pokemon/bellsprout/icon.png.4bpp \
	graphics/pokemon/blastoise/icon.png.4bpp \
	graphics/pokemon/blaziken/icon.png.4bpp \
	graphics/pokemon/blissey/icon.png.4bpp \
	graphics/pokemon/breloom/icon.png.4bpp \
	graphics/pokemon/bulbasaur/icon.png.4bpp \
	graphics/pokemon/butterfree/icon.png.4bpp \
	graphics/pokemon/cacnea/icon.png.4bpp \
	graphics/pokemon/cacturne/icon.png.4bpp \
	graphics/pokemon/camerupt/icon.png.4bpp \
	graphics/pokemon/carvanha/icon.png.4bpp \
	graphics/pokemon/cascoon/icon.png.4bpp \
	graphics/pokemon/castform/icon.png.4bpp \
	graphics/pokemon/caterpie/icon.png.4bpp \
	graphics/pokemon/celebi/icon.png.4bpp \
	graphics/pokemon/chansey/icon.png.4bpp \
	graphics/pokemon/charizard/icon.png.4bpp \
	graphics/pokemon/charmander/icon.png.4bpp \
	graphics/pokemon/charmeleon/icon.png.4bpp \
	graphics/pokemon/chikorita/icon.png.4bpp \
	graphics/pokemon/chimecho/icon.png.4bpp \
	graphics/pokemon/chinchou/icon.png.4bpp \
	graphics/pokemon/clamperl/icon.png.4bpp \
	graphics/pokemon/claydol/icon.png.4bpp \
	graphics/pokemon/clefable/icon.png.4bpp \
	graphics/pokemon/clefairy/icon.png.4bpp \
	graphics/pokemon/cleffa/icon.png.4bpp \
	graphics/pokemon/cloyster/icon.png.4bpp \
	graphics/pokemon/combusken/icon.png.4bpp \
	graphics/pokemon/corphish/icon.png.4bpp \
	graphics/pokemon/corsola/icon.png.4bpp \
	graphics/pokemon/cradily/icon.png.4bpp \
	graphics/pokemon/crawdaunt/icon.png.4bpp \
	graphics/pokemon/crobat/icon.png.4bpp \
	graphics/pokemon/croconaw/icon.png.4bpp \
	graphics/pokemon/cubone/icon.png.4bpp \
	graphics/pokemon/cyndaquil/icon.png.4bpp \
	graphics/pokemon/delcatty/icon.png.4bpp \
	graphics/pokemon/delibird/icon.png.4bpp \
	graphics/pokemon/deoxys/icon.png.4bpp \
	graphics/pokemon/deoxys/icon_speed.png.4bpp \
	graphics/pokemon/deoxys/icon_speed_wide.png.4bpp \
	graphics/pokemon/dewgong/icon.png.4bpp \
	graphics/pokemon/diglett/icon.png.4bpp \
	graphics/pokemon/ditto/icon.png.4bpp \
	graphics/pokemon/dodrio/icon.png.4bpp \
	graphics/pokemon/doduo/icon.png.4bpp \
	graphics/pokemon/donphan/icon.png.4bpp \
	graphics/pokemon/dragonair/icon.png.4bpp \
	graphics/pokemon/dragonite/icon.png.4bpp \
	graphics/pokemon/dratini/icon.png.4bpp \
	graphics/pokemon/drowzee/icon.png.4bpp \
	graphics/pokemon/dugtrio/icon.png.4bpp \
	graphics/pokemon/dunsparce/icon.png.4bpp \
	graphics/pokemon/dusclops/icon.png.4bpp \
	graphics/pokemon/duskull/icon.png.4bpp \
	graphics/pokemon/dustox/icon.png.4bpp \
	graphics/pokemon/eevee/icon.png.4bpp \
	graphics/pokemon/egg/icon.png.4bpp \
	graphics/pokemon/ekans/icon.png.4bpp \
	graphics/pokemon/electabuzz/icon.png.4bpp \
	graphics/pokemon/electrike/icon.png.4bpp \
	graphics/pokemon/electrode/icon.png.4bpp \
	graphics/pokemon/elekid/icon.png.4bpp \
	graphics/pokemon/entei/icon.png.4bpp \
	graphics/pokemon/espeon/icon.png.4bpp \
	graphics/pokemon/exeggcute/icon.png.4bpp \
	graphics/pokemon/exeggutor/icon.png.4bpp \
	graphics/pokemon/exploud/icon.png.4bpp \
	graphics/pokemon/farfetchd/icon.png.4bpp \
	graphics/pokemon/fearow/icon.png.4bpp \
	graphics/pokemon/feebas/icon.png.4bpp \
	graphics/pokemon/feraligatr/icon.png.4bpp \
	graphics/pokemon/flaaffy/icon.png.4bpp \
	graphics/pokemon/flareon/icon.png.4bpp \
	graphics/pokemon/flygon/icon.png.4bpp \
	graphics/pokemon/forretress/icon.png.4bpp \
	graphics/pokemon/furret/icon.png.4bpp \
	graphics/pokemon/gardevoir/icon.png.4bpp \
	graphics/pokemon/gastly/icon.png.4bpp \
	graphics/pokemon/gengar/icon.png.4bpp \
	graphics/pokemon/geodude/icon.png.4bpp \
	graphics/pokemon/girafarig/icon.png.4bpp \
	graphics/pokemon/glalie/icon.png.4bpp \
	graphics/pokemon/gligar/icon.png.4bpp \
	graphics/pokemon/gloom/icon.png.4bpp \
	graphics/pokemon/golbat/icon.png.4bpp \
	graphics/pokemon/goldeen/icon.png.4bpp \
	graphics/pokemon/golduck/icon.png.4bpp \
	graphics/pokemon/golem/icon.png.4bpp \
	graphics/pokemon/gorebyss/icon.png.4bpp \
	graphics/pokemon/granbull/icon.png.4bpp \
	graphics/pokemon/graveler/icon.png.4bpp \
	graphics/pokemon/grimer/icon.png.4bpp \
	graphics/pokemon/groudon/icon.png.4bpp \
	graphics/pokemon/grovyle/icon.png.4bpp \
	graphics/pokemon/growlithe/icon.png.4bpp \
	graphics/pokemon/grumpig/icon.png.4bpp \
	graphics/pokemon/gulpin/icon.png.4bpp \
	graphics/pokemon/gyarados/icon.png.4bpp \
	graphics/pokemon/hariyama/icon.png.4bpp \
	graphics/pokemon/haunter/icon.png.4bpp \
	graphics/pokemon/heracross/icon.png.4bpp \
	graphics/pokemon/hitmonchan/icon.png.4bpp \
	graphics/pokemon/hitmonlee/icon.png.4bpp \
	graphics/pokemon/hitmontop/icon.png.4bpp \
	graphics/pokemon/ho_oh/icon.png.4bpp \
	graphics/pokemon/hoothoot/icon.png.4bpp \
	graphics/pokemon/hoppip/icon.png.4bpp \
	graphics/pokemon/horsea/icon.png.4bpp \
	graphics/pokemon/houndoom/icon.png.4bpp \
	graphics/pokemon/houndour/icon.png.4bpp \
	graphics/pokemon/huntail/icon.png.4bpp \
	graphics/pokemon/hypno/icon.png.4bpp \
	graphics/pokemon/igglybuff/icon.png.4bpp \
	graphics/pokemon/illumise/icon.png.4bpp \
	graphics/pokemon/ivysaur/icon.png.4bpp \
	graphics/pokemon/jigglypuff/icon.png.4bpp \
	graphics/pokemon/jirachi/icon.png.4bpp \
	graphics/pokemon/jolteon/icon.png.4bpp \
	graphics/pokemon/jumpluff/icon.png.4bpp \
	graphics/pokemon/jynx/icon.png.4bpp \
	graphics/pokemon/kabuto/icon.png.4bpp \
	graphics/pokemon/kabutops/icon.png.4bpp \
	graphics/pokemon/kadabra/icon.png.4bpp \
	graphics/pokemon/kakuna/icon.png.4bpp \
	graphics/pokemon/kangaskhan/icon.png.4bpp \
	graphics/pokemon/kecleon/icon.png.4bpp \
	graphics/pokemon/kingdra/icon.png.4bpp \
	graphics/pokemon/kingler/icon.png.4bpp \
	graphics/pokemon/kirlia/icon.png.4bpp \
	graphics/pokemon/koffing/icon.png.4bpp \
	graphics/pokemon/krabby/icon.png.4bpp \
	graphics/pokemon/kyogre/icon.png.4bpp \
	graphics/pokemon/lairon/icon.png.4bpp \
	graphics/pokemon/lanturn/icon.png.4bpp \
	graphics/pokemon/lapras/icon.png.4bpp \
	graphics/pokemon/larvitar/icon.png.4bpp \
	graphics/pokemon/latias/icon.png.4bpp \
	graphics/pokemon/latios/icon.png.4bpp \
	graphics/pokemon/ledian/icon.png.4bpp \
	graphics/pokemon/ledyba/icon.png.4bpp \
	graphics/pokemon/lickitung/icon.png.4bpp \
	graphics/pokemon/lileep/icon.png.4bpp \
	graphics/pokemon/linoone/icon.png.4bpp \
	graphics/pokemon/lombre/icon.png.4bpp \
	graphics/pokemon/lotad/icon.png.4bpp \
	graphics/pokemon/loudred/icon.png.4bpp \
	graphics/pokemon/ludicolo/icon.png.4bpp \
	graphics/pokemon/lugia/icon.png.4bpp \
	graphics/pokemon/lunatone/icon.png.4bpp \
	graphics/pokemon/luvdisc/icon.png.4bpp \
	graphics/pokemon/machamp/icon.png.4bpp \
	graphics/pokemon/machoke/icon.png.4bpp \
	graphics/pokemon/machop/icon.png.4bpp \
	graphics/pokemon/magby/icon.png.4bpp \
	graphics/pokemon/magcargo/icon.png.4bpp \
	graphics/pokemon/magikarp/icon.png.4bpp \
	graphics/pokemon/magmar/icon.png.4bpp \
	graphics/pokemon/magnemite/icon.png.4bpp \
	graphics/pokemon/magneton/icon.png.4bpp \
	graphics/pokemon/makuhita/icon.png.4bpp \
	graphics/pokemon/manectric/icon.png.4bpp \
	graphics/pokemon/mankey/icon.png.4bpp \
	graphics/pokemon/mantine/icon.png.4bpp \
	graphics/pokemon/mareep/icon.png.4bpp \
	graphics/pokemon/marill/icon.png.4bpp \
	graphics/pokemon/marowak/icon.png.4bpp \
	graphics/pokemon/marshtomp/icon.png.4bpp \
	graphics/pokemon/masquerain/icon.png.4bpp \
	graphics/pokemon/mawile/icon.png.4bpp \
	graphics/pokemon/medicham/icon.png.4bpp \
	graphics/pokemon/meditite/icon.png.4bpp \
	graphics/pokemon/meganium/icon.png.4bpp \
	graphics/pokemon/meowth/icon.png.4bpp \
	graphics/pokemon/metagross/icon.png.4bpp \
	graphics/pokemon/metang/icon.png.4bpp \
	graphics/pokemon/metapod/icon.png.4bpp \
	graphics/pokemon/mew/icon.png.4bpp \
	graphics/pokemon/mewtwo/icon.png.4bpp \
	graphics/pokemon/mightyena/icon.png.4bpp \
	graphics/pokemon/milotic/icon.png.4bpp \
	graphics/pokemon/miltank/icon.png.4bpp \
	graphics/pokemon/minun/icon.png.4bpp \
	graphics/pokemon/misdreavus/icon.png.4bpp \
	graphics/pokemon/moltres/icon.png.4bpp \
	graphics/pokemon/mr_mime/icon.png.4bpp \
	graphics/pokemon/mudkip/icon.png.4bpp \
	graphics/pokemon/muk/icon.png.4bpp \
	graphics/pokemon/murkrow/icon.png.4bpp \
	graphics/pokemon/natu/icon.png.4bpp \
	graphics/pokemon/nidoking/icon.png.4bpp \
	graphics/pokemon/nidoqueen/icon.png.4bpp \
	graphics/pokemon/nidoran_f/icon.png.4bpp \
	graphics/pokemon/nidoran_m/icon.png.4bpp \
	graphics/pokemon/nidorina/icon.png.4bpp \
	graphics/pokemon/nidorino/icon.png.4bpp \
	graphics/pokemon/nincada/icon.png.4bpp \
	graphics/pokemon/ninetales/icon.png.4bpp \
	graphics/pokemon/ninjask/icon.png.4bpp \
	graphics/pokemon/noctowl/icon.png.4bpp \
	graphics/pokemon/nosepass/icon.png.4bpp \
	graphics/pokemon/numel/icon.png.4bpp \
	graphics/pokemon/nuzleaf/icon.png.4bpp \
	graphics/pokemon/octillery/icon.png.4bpp \
	graphics/pokemon/oddish/icon.png.4bpp \
	graphics/pokemon/omanyte/icon.png.4bpp \
	graphics/pokemon/omastar/icon.png.4bpp \
	graphics/pokemon/onix/icon.png.4bpp \
	graphics/pokemon/paras/icon.png.4bpp \
	graphics/pokemon/parasect/icon.png.4bpp \
	graphics/pokemon/pelipper/icon.png.4bpp \
	graphics/pokemon/persian/icon.png.4bpp \
	graphics/pokemon/phanpy/icon.png.4bpp \
	graphics/pokemon/pichu/icon.png.4bpp \
	graphics/pokemon/pidgeot/icon.png.4bpp \
	graphics/pokemon/pidgeotto/icon.png.4bpp \
	graphics/pokemon/pidgey/icon.png.4bpp \
	graphics/pokemon/pikachu/icon.png.4bpp \
	graphics/pokemon/piloswine/icon.png.4bpp \
	graphics/pokemon/pineco/icon.png.4bpp \
	graphics/pokemon/pinsir/icon.png.4bpp \
	graphics/pokemon/plusle/icon.png.4bpp \
	graphics/pokemon/politoed/icon.png.4bpp \
	graphics/pokemon/poliwag/icon.png.4bpp \
	graphics/pokemon/poliwhirl/icon.png.4bpp \
	graphics/pokemon/poliwrath/icon.png.4bpp \
	graphics/pokemon/ponyta/icon.png.4bpp \
	graphics/pokemon/poochyena/icon.png.4bpp \
	graphics/pokemon/porygon/icon.png.4bpp \
	graphics/pokemon/porygon2/icon.png.4bpp \
	graphics/pokemon/primeape/icon.png.4bpp \
	graphics/pokemon/psyduck/icon.png.4bpp \
	graphics/pokemon/pupitar/icon.png.4bpp \
	graphics/pokemon/quagsire/icon.png.4bpp \
	graphics/pokemon/question_mark/icon.png.4bpp \
	graphics/pokemon/quilava/icon.png.4bpp \
	graphics/pokemon/qwilfish/icon.png.4bpp \
	graphics/pokemon/raichu/icon.png.4bpp \
	graphics/pokemon/raikou/icon.png.4bpp \
	graphics/pokemon/ralts/icon.png.4bpp \
	graphics/pokemon/rapidash/icon.png.4bpp \
	graphics/pokemon/raticate/icon.png.4bpp \
	graphics/pokemon/rattata/icon.png.4bpp \
	graphics/pokemon/rayquaza/icon.png.4bpp \
	graphics/pokemon/regice/icon.png.4bpp \
	graphics/pokemon/regirock/icon.png.4bpp \
	graphics/pokemon/registeel/icon.png.4bpp \
	graphics/pokemon/relicanth/icon.png.4bpp \
	graphics/pokemon/remoraid/icon.png.4bpp \
	graphics/pokemon/rhydon/icon.png.4bpp \
	graphics/pokemon/rhyhorn/icon.png.4bpp \
	graphics/pokemon/roselia/icon.png.4bpp \
	graphics/pokemon/sableye/icon.png.4bpp \
	graphics/pokemon/salamence/icon.png.4bpp \
	graphics/pokemon/sandshrew/icon.png.4bpp \
	graphics/pokemon/sandslash/icon.png.4bpp \
	graphics/pokemon/sceptile/icon.png.4bpp \
	graphics/pokemon/scizor/icon.png.4bpp \
	graphics/pokemon/scyther/icon.png.4bpp \
	graphics/pokemon/seadra/icon.png.4bpp \
	graphics/pokemon/seaking/icon.png.4bpp \
	graphics/pokemon/sealeo/icon.png.4bpp \
	graphics/pokemon/seedot/icon.png.4bpp \
	graphics/pokemon/seel/icon.png.4bpp \
	graphics/pokemon/sentret/icon.png.4bpp \
	graphics/pokemon/seviper/icon.png.4bpp \
	graphics/pokemon/sharpedo/icon.png.4bpp \
	graphics/pokemon/shedinja/icon.png.4bpp \
	graphics/pokemon/shelgon/icon.png.4bpp \
	graphics/pokemon/shellder/icon.png.4bpp \
	graphics/pokemon/shiftry/icon.png.4bpp \
	graphics/pokemon/shroomish/icon.png.4bpp \
	graphics/pokemon/shuckle/icon.png.4bpp \
	graphics/pokemon/shuppet/icon.png.4bpp \
	graphics/pokemon/silcoon/icon.png.4bpp \
	graphics/pokemon/skarmory/icon.png.4bpp \
	graphics/pokemon/skiploom/icon.png.4bpp \
	graphics/pokemon/skitty/icon.png.4bpp \
	graphics/pokemon/slaking/icon.png.4bpp \
	graphics/pokemon/slakoth/icon.png.4bpp \
	graphics/pokemon/slowbro/icon.png.4bpp \
	graphics/pokemon/slowking/icon.png.4bpp \
	graphics/pokemon/slowpoke/icon.png.4bpp \
	graphics/pokemon/slugma/icon.png.4bpp \
	graphics/pokemon/smeargle/icon.png.4bpp \
	graphics/pokemon/smoochum/icon.png.4bpp \
	graphics/pokemon/sneasel/icon.png.4bpp \
	graphics/pokemon/snorlax/icon.png.4bpp \
	graphics/pokemon/snorunt/icon.png.4bpp \
	graphics/pokemon/snubbull/icon.png.4bpp \
	graphics/pokemon/solrock/icon.png.4bpp \
	graphics/pokemon/spearow/icon.png.4bpp \
	graphics/pokemon/spheal/icon.png.4bpp \
	graphics/pokemon/spinarak/icon.png.4bpp \
	graphics/pokemon/spinda/icon.png.4bpp \
	graphics/pokemon/spoink/icon.png.4bpp \
	graphics/pokemon/squirtle/icon.png.4bpp \
	graphics/pokemon/stantler/icon.png.4bpp \
	graphics/pokemon/starmie/icon.png.4bpp \
	graphics/pokemon/staryu/icon.png.4bpp \
	graphics/pokemon/steelix/icon.png.4bpp \
	graphics/pokemon/sudowoodo/icon.png.4bpp \
	graphics/pokemon/suicune/icon.png.4bpp \
	graphics/pokemon/sunflora/icon.png.4bpp \
	graphics/pokemon/sunkern/icon.png.4bpp \
	graphics/pokemon/surskit/icon.png.4bpp \
	graphics/pokemon/swablu/icon.png.4bpp \
	graphics/pokemon/swalot/icon.png.4bpp \
	graphics/pokemon/swampert/icon.png.4bpp \
	graphics/pokemon/swellow/icon.png.4bpp \
	graphics/pokemon/swinub/icon.png.4bpp \
	graphics/pokemon/taillow/icon.png.4bpp \
	graphics/pokemon/tangela/icon.png.4bpp \
	graphics/pokemon/tauros/icon.png.4bpp \
	graphics/pokemon/teddiursa/icon.png.4bpp \
	graphics/pokemon/tentacool/icon.png.4bpp \
	graphics/pokemon/tentacruel/icon.png.4bpp \
	graphics/pokemon/togepi/icon.png.4bpp \
	graphics/pokemon/togetic/icon.png.4bpp \
	graphics/pokemon/torchic/icon.png.4bpp \
	graphics/pokemon/torkoal/icon.png.4bpp \
	graphics/pokemon/totodile/icon.png.4bpp \
	graphics/pokemon/trapinch/icon.png.4bpp \
	graphics/pokemon/treecko/icon.png.4bpp \
	graphics/pokemon/tropius/icon.png.4bpp \
	graphics/pokemon/typhlosion/icon.png.4bpp \
	graphics/pokemon/tyranitar/icon.png.4bpp \
	graphics/pokemon/tyrogue/icon.png.4bpp \
	graphics/pokemon/umbreon/icon.png.4bpp \
	graphics/pokemon/unown/a/icon.png.4bpp \
	graphics/pokemon/unown/b/icon.png.4bpp \
	graphics/pokemon/unown/c/icon.png.4bpp \
	graphics/pokemon/unown/d/icon.png.4bpp \
	graphics/pokemon/unown/e/icon.png.4bpp \
	graphics/pokemon/unown/exclamation_mark/icon.png.4bpp \
	graphics/pokemon/unown/f/icon.png.4bpp \
	graphics/pokemon/unown/g/icon.png.4bpp \
	graphics/pokemon/unown/h/icon.png.4bpp \
	graphics/pokemon/unown/i/icon.png.4bpp \
	graphics/pokemon/unown/j/icon.png.4bpp \
	graphics/pokemon/unown/k/icon.png.4bpp \
	graphics/pokemon/unown/l/icon.png.4bpp \
	graphics/pokemon/unown/m/icon.png.4bpp \
	graphics/pokemon/unown/n/icon.png.4bpp \
	graphics/pokemon/unown/o/icon.png.4bpp \
	graphics/pokemon/unown/p/icon.png.4bpp \
	graphics/pokemon/unown/q/icon.png.4bpp \
	graphics/pokemon/unown/question_mark/icon.png.4bpp \
	graphics/pokemon/unown/r/icon.png.4bpp \
	graphics/pokemon/unown/s/icon.png.4bpp \
	graphics/pokemon/unown/t/icon.png.4bpp \
	graphics/pokemon/unown/u/icon.png.4bpp \
	graphics/pokemon/unown/v/icon.png.4bpp \
	graphics/pokemon/unown/w/icon.png.4bpp \
	graphics/pokemon/unown/x/icon.png.4bpp \
	graphics/pokemon/unown/y/icon.png.4bpp \
	graphics/pokemon/unown/z/icon.png.4bpp \
	graphics/pokemon/ursaring/icon.png.4bpp \
	graphics/pokemon/vaporeon/icon.png.4bpp \
	graphics/pokemon/venomoth/icon.png.4bpp \
	graphics/pokemon/venonat/icon.png.4bpp \
	graphics/pokemon/venusaur/icon.png.4bpp \
	graphics/pokemon/vibrava/icon.png.4bpp \
	graphics/pokemon/victreebel/icon.png.4bpp \
	graphics/pokemon/vigoroth/icon.png.4bpp \
	graphics/pokemon/vileplume/icon.png.4bpp \
	graphics/pokemon/volbeat/icon.png.4bpp \
	graphics/pokemon/voltorb/icon.png.4bpp \
	graphics/pokemon/vulpix/icon.png.4bpp \
	graphics/pokemon/wailmer/icon.png.4bpp \
	graphics/pokemon/wailord/icon.png.4bpp \
	graphics/pokemon/walrein/icon.png.4bpp \
	graphics/pokemon/wartortle/icon.png.4bpp \
	graphics/pokemon/weedle/icon.png.4bpp \
	graphics/pokemon/weepinbell/icon.png.4bpp \
	graphics/pokemon/weezing/icon.png.4bpp \
	graphics/pokemon/whiscash/icon.png.4bpp \
	graphics/pokemon/whismur/icon.png.4bpp \
	graphics/pokemon/wigglytuff/icon.png.4bpp \
	graphics/pokemon/wingull/icon.png.4bpp \
	graphics/pokemon/wobbuffet/icon.png.4bpp \
	graphics/pokemon/wooper/icon.png.4bpp \
	graphics/pokemon/wurmple/icon.png.4bpp \
	graphics/pokemon/wynaut/icon.png.4bpp \
	graphics/pokemon/xatu/icon.png.4bpp \
	graphics/pokemon/yanma/icon.png.4bpp \
	graphics/pokemon/zangoose/icon.png.4bpp \
	graphics/pokemon/zapdos/icon.png.4bpp \
	graphics/pokemon/zigzagoon/icon.png.4bpp \
	graphics/pokemon/zubat/icon.png.4bpp

JP_MON_ICON_PALETTES := graphics/pokemon/icon_palettes/icon_palette_0.pal.gbapal \
	graphics/pokemon/icon_palettes/icon_palette_1.pal.gbapal \
	graphics/pokemon/icon_palettes/icon_palette_2.pal.gbapal

JP_MON_ICON_ASSETS := $(JP_MON_ICON_GFX) $(JP_MON_ICON_PALETTES) graphics/pokemon/question_mark/footprint.png.1bpp

$(JP_MON_ICON_GFX): %.png.4bpp: %.png | tools
	$(GFX) $< $@

$(JP_MON_ICON_PALETTES): %.pal.gbapal: %.pal | tools
	$(GFX) $< $@

graphics/pokemon/question_mark/footprint.png.1bpp: graphics/pokemon/question_mark/footprint.png | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: src/data/graphics/pokemon.h $(JP_MON_ICON_ASSETS)

clean: clean-mon-icon-assets
.PHONY: clean-mon-icon-assets
clean-mon-icon-assets:
	rm -f $(JP_MON_ICON_ASSETS)

JP_FLDEFF_MISC_ASSETS := graphics/field_effects/pics/secret_power_cave.png_mwidth_2__mheight_2.4bpp \
	graphics/field_effects/palettes/secret_power_cave.pal.gbapal \
	graphics/field_effects/pics/secret_power_shrub.png_mwidth_2__mheight_2.4bpp \
	graphics/field_effects/pics/secret_power_tree.png_mwidth_2__mheight_2.4bpp \
	graphics/field_effects/palettes/secret_power_plant.pal.gbapal \
	graphics/field_effects/pics/sand_pillar/0.png.4bpp \
	graphics/field_effects/pics/sand_pillar/1.png.4bpp \
	graphics/field_effects/pics/sand_pillar/2.png.4bpp \
	graphics/field_effects/pics/record_mix_lights.png_mwidth_4__mheight_1.4bpp \
	graphics/field_effects/palettes/record_mix_lights.pal.gbapal

graphics/field_effects/pics/secret_power_cave.png_mwidth_2__mheight_2.4bpp: graphics/field_effects/pics/secret_power_cave.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 2

graphics/field_effects/palettes/secret_power_cave.pal.gbapal: graphics/field_effects/palettes/secret_power_cave.pal | tools
	$(GFX) $< $@

graphics/field_effects/pics/secret_power_shrub.png_mwidth_2__mheight_2.4bpp: graphics/field_effects/pics/secret_power_shrub.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 2

graphics/field_effects/pics/secret_power_tree.png_mwidth_2__mheight_2.4bpp: graphics/field_effects/pics/secret_power_tree.png | tools
	$(GFX) $< $@ -mwidth 2 -mheight 2

graphics/field_effects/palettes/secret_power_plant.pal.gbapal: graphics/field_effects/palettes/secret_power_plant.pal | tools
	$(GFX) $< $@

graphics/field_effects/pics/sand_pillar/0.png.4bpp: graphics/field_effects/pics/sand_pillar/0.png | tools
	$(GFX) $< $@

graphics/field_effects/pics/sand_pillar/1.png.4bpp: graphics/field_effects/pics/sand_pillar/1.png | tools
	$(GFX) $< $@

graphics/field_effects/pics/sand_pillar/2.png.4bpp: graphics/field_effects/pics/sand_pillar/2.png | tools
	$(GFX) $< $@

graphics/field_effects/pics/record_mix_lights.png_mwidth_4__mheight_1.4bpp: graphics/field_effects/pics/record_mix_lights.png | tools
	$(GFX) $< $@ -mwidth 4 -mheight 1

graphics/field_effects/palettes/record_mix_lights.pal.gbapal: graphics/field_effects/palettes/record_mix_lights.pal | tools
	$(GFX) $< $@

$(C_BUILDDIR)/fldeff_misc.o: src/fldeff_misc.c charmap.txt $(JP_FLDEFF_MISC_ASSETS) include/fldeff_misc.h include/constants/field_effects.h include/event_object_movement.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/fldeff_misc.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/fldeff_misc.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/fldeff_misc.gen.s

JP_BATTLE_ANIM_FAMILY_ASSETS := graphics/interface/blank.png.4bpp.lz \
	graphics/battle_anims/sprites/bubble.png.4bpp.lz \
	graphics/battle_anims/sprites/bone.png.4bpp.lz \
	graphics/battle_anims/sprites/air_wave.png.4bpp.lz \
	graphics/battle_anims/sprites/orb.png.4bpp.lz \
	graphics/battle_anims/sprites/sword.png.4bpp.lz \
	graphics/battle_anims/sprites/seed.png.4bpp.lz \
	graphics/battle_anims/sprites/rain_drops.png.gbapal.lz \
	graphics/battle_anims/sprites/bone.png.gbapal.lz \
	graphics/battle_anims/sprites/air_wave.png.gbapal.lz \
	graphics/battle_anims/sprites/orb.png.gbapal.lz \
	graphics/battle_anims/sprites/sword.png.gbapal.lz \
	graphics/battle_anims/sprites/seed.png.gbapal.lz \
	graphics/battle_anims/sprites/needle.png.4bpp.lz \
	graphics/battle_anims/sprites/needle.png.gbapal.lz \
	graphics/battle_anims/sprites/explosion_6.png.4bpp.lz \
	graphics/battle_anims/sprites/explosion_6.png.gbapal.lz \
	graphics/battle_anims/sprites/pink_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/pink_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/ice_cube.pal.gbapal.lz \
	graphics/battle_anims/sprites/ice_cube.4bpp.lz \
	graphics/battle_anims/sprites/gust.png.4bpp.lz \
	graphics/battle_anims/sprites/gust.png.gbapal.lz \
	graphics/battle_anims/sprites/spark_2.png.4bpp.lz \
	graphics/battle_anims/sprites/spark_2.png.gbapal.lz \
	graphics/battle_anims/sprites/orange.png.4bpp.lz \
	graphics/battle_anims/sprites/orange.png.gbapal.lz \
	graphics/battle_anims/sprites/spikes.png.4bpp.lz \
	graphics/battle_anims/sprites/spikes.png.gbapal.lz \
	graphics/battle_anims/sprites/yellow_ball.png.4bpp.lz \
	graphics/battle_anims/sprites/yellow_ball.png.gbapal.lz \
	graphics/battle_anims/sprites/tied_bag.png.4bpp.lz \
	graphics/battle_anims/sprites/tied_bag.png.gbapal.lz \
	graphics/battle_anims/sprites/black_smoke.png.4bpp.lz \
	graphics/battle_anims/sprites/black_smoke.png.gbapal.lz \
	graphics/battle_anims/sprites/black_ball.png.4bpp.lz \
	graphics/battle_anims/sprites/black_ball.pal.gbapal.lz \
	graphics/battle_anims/sprites/glass.png.gbapal.lz \
	graphics/battle_anims/sprites/glass.png.4bpp.lz \
	graphics/battle_anims/sprites/horn_hit.png.4bpp.lz \
	graphics/battle_anims/sprites/horn_hit.png.gbapal.lz \
	graphics/battle_anims/sprites/blue_shards.png.gbapal.lz \
	graphics/battle_anims/sprites/blue_shards.png.4bpp.lz \
	graphics/battle_anims/unused/music_notes.pal.gbapal.lz \
	graphics/battle_anims/unused/music_notes.png.4bpp.lz \
	graphics/battle_anims/sprites/hit.png.gbapal.lz \
	graphics/battle_anims/sprites/hit.png.4bpp.lz \
	graphics/battle_anims/sprites/hit_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/waving_hand.png.gbapal.lz \
	graphics/battle_anims/sprites/waving_hand.png.4bpp.lz \
	graphics/battle_anims/sprites/closing_eye.png.4bpp.lz \
	graphics/battle_anims/sprites/closing_eye.png.gbapal.lz \
	graphics/battle_anims/sprites/blue_star.png.4bpp.lz \
	graphics/battle_anims/sprites/blue_star.png.gbapal.lz \
	graphics/battle_anims/sprites/bubble_burst.png.gbapal.lz \
	graphics/battle_anims/sprites/bubble_burst.png.4bpp.lz \
	graphics/battle_anims/sprites/hit_duplicate.png.4bpp.lz \
	graphics/battle_anims/sprites/hit_duplicate.png.gbapal.lz \
	graphics/battle_anims/sprites/leer.png.gbapal.lz \
	graphics/battle_anims/sprites/leer.png.4bpp.lz \
	graphics/battle_anims/sprites/blue_burst.png.gbapal.lz \
	graphics/battle_anims/sprites/blue_burst.png.4bpp.lz \
	graphics/battle_anims/sprites/small_ember.png.4bpp.lz \
	graphics/battle_anims/sprites/small_ember.png.gbapal.lz \
	graphics/battle_anims/sprites/gray_smoke.png.4bpp.lz \
	graphics/battle_anims/sprites/gray_smoke.png.gbapal.lz \
	graphics/battle_anims/sprites/fire.png.gbapal.lz \
	graphics/battle_anims/sprites/fire.png.4bpp.lz \
	graphics/battle_anims/sprites/spinning_fire.png.4bpp.lz \
	graphics/battle_anims/sprites/fire_plume.png.4bpp.lz \
	graphics/battle_anims/sprites/lightning_2.png.gbapal.lz \
	graphics/battle_anims/sprites/lightning_2.png.4bpp.lz \
	graphics/battle_anims/sprites/lightning.png.4bpp.lz \
	graphics/battle_anims/unused/spinning_ball.png.4bpp.lz \
	graphics/battle_anims/unused/spinning_ball.png.gbapal.lz \
	graphics/battle_anims/unused/spinning_ball_2.pal.gbapal.lz \
	graphics/unused/obi1.4bpp.lz \
	graphics/unused/obi_palpak1.gbapal.lz \
	graphics/unused/old_pal4.pal.gbapal.lz \
	graphics/unused/obi_palpak3.gbapal.lz \
	graphics/unused/obi2.4bpp.lz \
	graphics/unused/old_battle_interface_tilemap.bin.lz \
	graphics/battle_anims/sprites/claw_slash_2.png.gbapal.lz \
	graphics/battle_anims/sprites/claw_slash.png.gbapal.lz \
	graphics/battle_anims/sprites/claw_slash_2.png.4bpp.lz \
	graphics/battle_anims/sprites/claw_slash.png.4bpp.lz \
	graphics/battle_anims/sprites/scratch_3.png.4bpp.lz \
	graphics/battle_anims/sprites/scratch_2.png.4bpp.lz \
	graphics/battle_anims/sprites/bubble_burst_2.png.4bpp.lz \
	graphics/battle_anims/sprites/bubble_burst_2.png.gbapal.lz \
	graphics/battle_anims/sprites/ice_chunk.png.4bpp.lz \
	graphics/battle_anims/sprites/ice_chunk.png.gbapal.lz \
	graphics/battle_anims/sprites/glass_2.png.gbapal.lz \
	graphics/battle_anims/sprites/glass_2.png.4bpp.lz \
	graphics/battle_anims/sprites/pink_heart_2.png.gbapal.lz \
	graphics/battle_anims/sprites/pink_heart_2.png.4bpp.lz \
	graphics/battle_anims/sprites/sap_drip.png.4bpp.lz \
	graphics/battle_anims/sprites/sap_drip.png.gbapal.lz \
	graphics/battle_anims/sprites/sap_drip_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/sparkle_1.png.4bpp.lz \
	graphics/battle_anims/sprites/sparkle_1.png.gbapal.lz \
	graphics/battle_anims/sprites/sparkle_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/humanoid_foot.png.gbapal.lz \
	graphics/battle_anims/sprites/humanoid_foot.png.4bpp.lz \
	graphics/battle_anims/sprites/monster_foot.png.4bpp.lz \
	graphics/battle_anims/sprites/humanoid_hand.png.4bpp.lz \
	graphics/battle_anims/unused/line_sketch.png.4bpp.lz \
	graphics/battle_anims/unused/line_sketch.png.gbapal.lz \
	graphics/battle_anims/sprites/yellow_unk.png.4bpp.lz \
	graphics/battle_anims/sprites/yellow_unk.png.gbapal.lz \
	graphics/battle_anims/sprites/slam_hit.png.4bpp.lz \
	graphics/battle_anims/sprites/slam_hit.png.gbapal.lz \
	graphics/battle_anims/sprites/red_fist.png.4bpp.lz \
	graphics/battle_anims/sprites/ring.png.4bpp.lz \
	graphics/battle_anims/sprites/ring.png.gbapal.lz \
	graphics/battle_anims/sprites/rocks.png.4bpp.lz \
	graphics/battle_anims/sprites/rocks.png.gbapal.lz \
	graphics/battle_anims/sprites/z.png.4bpp.lz \
	graphics/battle_anims/sprites/z.png.gbapal.lz \
	graphics/battle_anims/sprites/yellow_unk_2.png.4bpp.lz \
	graphics/battle_anims/sprites/yellow_unk_2.png.gbapal.lz \
	graphics/battle_anims/sprites/air_slash.png.4bpp.lz \
	graphics/battle_anims/sprites/air_slash.png.gbapal.lz \
	graphics/battle_anims/sprites/spinning_green_orbs.png.4bpp.lz \
	graphics/battle_anims/sprites/spinning_green_orbs.png.gbapal.lz \
	graphics/battle_anims/sprites/leaf.png.4bpp.lz \
	graphics/battle_anims/sprites/leaf.png.gbapal.lz \
	graphics/battle_anims/unused/metronome_hand_small.png.4bpp.lz \
	graphics/battle_anims/sprites/clapping.png.gbapal.lz \
	graphics/battle_anims/sprites/poison_powder.png.4bpp.lz \
	graphics/battle_anims/sprites/poison_powder.png.gbapal.lz \
	graphics/battle_anims/sprites/brown_triangle.png.4bpp.lz \
	graphics/battle_anims/sprites/brown_triangle.png.gbapal.lz \
	graphics/battle_anims/sprites/sparkle_3.png.4bpp.lz \
	graphics/battle_anims/sprites/sparkle_3.png.gbapal.lz \
	graphics/battle_anims/sprites/sparkle_4.png.4bpp.lz \
	graphics/battle_anims/sprites/music_notes.png.4bpp.lz \
	graphics/battle_anims/sprites/music_notes.png.gbapal.lz \
	graphics/battle_anims/sprites/duck.png.4bpp.lz \
	graphics/battle_anims/sprites/duck.png.gbapal.lz \
	graphics/battle_anims/sprites/alert.png.4bpp.lz \
	graphics/battle_anims/sprites/alert.png.gbapal.lz \
	graphics/battle_anims/sprites/shock_4.png.4bpp.lz \
	graphics/battle_anims/sprites/shock_4.png.gbapal.lz \
	graphics/battle_anims/sprites/shock.png.4bpp.lz \
	graphics/battle_anims/sprites/bell_2.png.4bpp.lz \
	graphics/battle_anims/sprites/bell_2.png.gbapal.lz \
	graphics/battle_anims/sprites/pink_glove.png.4bpp.lz \
	graphics/battle_anims/sprites/pink_glove.png.gbapal.lz \
	graphics/battle_anims/unused/line_sketch_2.png.8bpp.lz \
	graphics/battle_anims/unused/line_sketch_2.pal.gbapal.lz \
	graphics/battle_anims/unused/line_sketch_2.bin.lz \
	graphics/battle_anims/sprites/blue_lines.png.4bpp.lz \
	graphics/battle_anims/sprites/blue_lines.png.gbapal.lz \
	graphics/battle_anims/sprites/impact_3.png.gbapal.lz \
	graphics/battle_anims/sprites/impact_2.png.gbapal.lz \
	graphics/battle_anims/sprites/reticle.png.gbapal.lz \
	graphics/battle_anims/sprites/breath.png.gbapal.lz \
	graphics/battle_anims/sprites/snowball.png.gbapal.lz \
	graphics/battle_anims/sprites/vine.png.gbapal.lz \
	graphics/battle_anims/sprites/sword_2.png.gbapal.lz \
	graphics/battle_anims/sprites/red_tube.png.gbapal.lz \
	graphics/battle_anims/sprites/amnesia.png.gbapal.lz \
	graphics/battle_anims/sprites/string_2.png.gbapal.lz \
	graphics/battle_anims/unused/unknown_4.bin.lz \
	graphics/battle_anims/sprites/pencil_2.png.gbapal.lz \
	graphics/battle_anims/sprites/petal.png.gbapal.lz \
	graphics/battle_anims/sprites/bent_spoon.png.gbapal.lz \
	graphics/battle_anims/sprites/coin.png.gbapal.lz \
	graphics/battle_anims/sprites/cracked_egg.png.gbapal.lz \
	graphics/battle_anims/sprites/fresh_egg.png.gbapal.lz \
	graphics/battle_anims/sprites/impact_3.png.4bpp.lz \
	graphics/battle_anims/sprites/impact_2.png.4bpp.lz \
	graphics/battle_anims/sprites/reticle.png.4bpp.lz \
	graphics/battle_anims/sprites/breath.png.4bpp.lz \
	graphics/battle_anims/sprites/snowball.png.4bpp.lz \
	graphics/battle_anims/sprites/vine.png.4bpp.lz \
	graphics/battle_anims/sprites/sword_2.png.4bpp.lz \
	graphics/battle_anims/sprites/clapping.png.4bpp.lz \
	graphics/battle_anims/sprites/red_tube.png.4bpp.lz \
	graphics/battle_anims/sprites/amnesia.png.4bpp.lz \
	graphics/battle_anims/sprites/string_2.png.4bpp.lz \
	graphics/battle_anims/sprites/pencil_2.png.4bpp.lz \
	graphics/battle_anims/sprites/petal.png.4bpp.lz \
	graphics/battle_anims/sprites/bent_spoon.png.4bpp.lz \
	graphics/battle_anims/sprites/web.png.4bpp.lz \
	graphics/battle_anims/sprites/coin.png.4bpp.lz \
	graphics/battle_anims/sprites/cracked_egg.png.4bpp.lz \
	graphics/battle_anims/sprites/hatched_egg.png.4bpp.lz \
	graphics/battle_anims/sprites/fresh_egg.png.4bpp.lz \
	graphics/battle_anims/sprites/fangs.png.4bpp.lz \
	graphics/battle_anims/sprites/fangs.png.gbapal.lz \
	graphics/battle_anims/sprites/explosion_2.png.4bpp.lz \
	graphics/battle_anims/sprites/explosion_2.png.gbapal.lz \
	graphics/battle_anims/sprites/explosion_3.png.4bpp.lz \
	graphics/battle_anims/sprites/water_droplet.png.4bpp.lz \
	graphics/battle_anims/sprites/water_droplet.png.gbapal.lz \
	graphics/battle_anims/sprites/water_droplet_2.png.4bpp.lz \
	graphics/battle_anims/sprites/seed_2.png.4bpp.lz \
	graphics/battle_anims/sprites/seed_2.png.gbapal.lz \
	graphics/battle_anims/sprites/sprout.png.4bpp.lz \
	graphics/battle_anims/sprites/red_wand.png.4bpp.lz \
	graphics/battle_anims/sprites/red_wand.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_green_unk.png.4bpp.lz \
	graphics/battle_anims/sprites/purple_green_unk.png.gbapal.lz \
	graphics/battle_anims/sprites/water_column.png.4bpp.lz \
	graphics/battle_anims/sprites/water_column.png.gbapal.lz \
	graphics/battle_anims/sprites/mud_unk.png.4bpp.lz \
	graphics/battle_anims/sprites/mud_unk.png.gbapal.lz \
	graphics/unused/blue_frame.bin.lz \
	graphics/unused/redyellowgreen_frame.bin.lz \
	graphics/unused/color_frames.png_num_tiles_353__Wnum_tiles.4bpp.lz \
	graphics/unused/color_frames.png.gbapal.lz \
	graphics/battle_anims/sprites/rain_drops.png.4bpp.lz \
	graphics/battle_anims/unused/water_splash.png.8bpp.lz \
	graphics/battle_anims/unused/water_splash.bin.lz \
	graphics/battle_anims/unused/water_splash.png.gbapal.lz \
	graphics/unused/basic_frame.png.4bpp.lz \
	graphics/unused/basic_frame.png.gbapal.lz \
	graphics/unused/basic_frame.bin.lz \
	graphics/battle_anims/sprites/fury_swipes.png.4bpp.lz \
	graphics/battle_anims/sprites/fury_swipes.png.gbapal.lz \
	graphics/battle_anims/sprites/vine_2.png.4bpp.lz \
	graphics/battle_anims/sprites/vine_2.png.gbapal.lz \
	graphics/battle_anims/sprites/teeth.png.4bpp.lz \
	graphics/battle_anims/sprites/teeth.png.gbapal.lz \
	graphics/battle_anims/sprites/bone_2.png.4bpp.lz \
	graphics/battle_anims/sprites/bone_2.png.gbapal.lz \
	graphics/battle_anims/sprites/white_bag.png.4bpp.lz \
	graphics/battle_anims/sprites/white_bag.png.gbapal.lz \
	graphics/battle_anims/sprites/unknown.png.4bpp.lz \
	graphics/battle_anims/sprites/unknown.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_coral.png.4bpp.lz \
	graphics/battle_anims/sprites/purple_coral.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_droplet.png.4bpp.lz \
	graphics/battle_anims/sprites/shock_2.png.4bpp.lz \
	graphics/battle_anims/sprites/shock_2.png.gbapal.lz \
	graphics/battle_anims/sprites/closing_eye_2.png.4bpp.lz \
	graphics/battle_anims/sprites/closing_eye_2.png.gbapal.lz \
	graphics/battle_anims/sprites/metal_ball.png.4bpp.lz \
	graphics/battle_anims/sprites/metal_ball.png.gbapal.lz \
	graphics/battle_anims/sprites/monster_doll.png.4bpp.lz \
	graphics/battle_anims/sprites/monster_doll.png.gbapal.lz \
	graphics/battle_anims/sprites/whirlwind.png.4bpp.lz \
	graphics/battle_anims/sprites/whirlwind.png.gbapal.lz \
	graphics/battle_anims/sprites/whirlwind_2.png.4bpp.lz \
	graphics/battle_anims/sprites/explosion_4.png.4bpp.lz \
	graphics/battle_anims/sprites/explosion_4.png.gbapal.lz \
	graphics/battle_anims/sprites/explosion_5.png.4bpp.lz \
	graphics/battle_anims/sprites/tongue.png.4bpp.lz \
	graphics/battle_anims/sprites/tongue.png.gbapal.lz \
	graphics/battle_anims/sprites/smoke.png.4bpp.lz \
	graphics/battle_anims/sprites/smoke.png.gbapal.lz \
	graphics/battle_anims/sprites/smoke_2.png.4bpp.lz \
	graphics/battle_anims/sprites/blue_flames.png.4bpp.lz \
	graphics/battle_anims/sprites/blue_flames.png.gbapal.lz \
	graphics/battle_anims/sprites/blue_flames_2.png.4bpp.lz
JP_BATTLE_ANIM_FAMILY_INTERMEDIATES := graphics/battle_anims/sprites/air_slash.png.4bpp \
	graphics/battle_anims/sprites/air_slash.png.gbapal \
	graphics/battle_anims/sprites/air_wave.png.4bpp \
	graphics/battle_anims/sprites/air_wave.png.gbapal \
	graphics/battle_anims/sprites/alert.png.4bpp \
	graphics/battle_anims/sprites/alert.png.gbapal \
	graphics/battle_anims/sprites/amnesia.png.4bpp \
	graphics/battle_anims/sprites/amnesia.png.gbapal \
	graphics/battle_anims/sprites/bell_2.png.4bpp \
	graphics/battle_anims/sprites/bell_2.png.gbapal \
	graphics/battle_anims/sprites/bent_spoon.png.4bpp \
	graphics/battle_anims/sprites/bent_spoon.png.gbapal \
	graphics/battle_anims/sprites/black_ball.pal.gbapal \
	graphics/battle_anims/sprites/black_ball.png.4bpp \
	graphics/battle_anims/sprites/black_smoke.png.4bpp \
	graphics/battle_anims/sprites/black_smoke.png.gbapal \
	graphics/battle_anims/sprites/blue_burst.png.4bpp \
	graphics/battle_anims/sprites/blue_burst.png.gbapal \
	graphics/battle_anims/sprites/blue_flames.png.4bpp \
	graphics/battle_anims/sprites/blue_flames.png.gbapal \
	graphics/battle_anims/sprites/blue_flames_2.png.4bpp \
	graphics/battle_anims/sprites/blue_lines.png.4bpp \
	graphics/battle_anims/sprites/blue_lines.png.gbapal \
	graphics/battle_anims/sprites/blue_shards.png.4bpp \
	graphics/battle_anims/sprites/blue_shards.png.gbapal \
	graphics/battle_anims/sprites/blue_star.png.4bpp \
	graphics/battle_anims/sprites/blue_star.png.gbapal \
	graphics/battle_anims/sprites/bone.png.4bpp \
	graphics/battle_anims/sprites/bone.png.gbapal \
	graphics/battle_anims/sprites/bone_2.png.4bpp \
	graphics/battle_anims/sprites/bone_2.png.gbapal \
	graphics/battle_anims/sprites/breath.png.4bpp \
	graphics/battle_anims/sprites/breath.png.gbapal \
	graphics/battle_anims/sprites/brown_triangle.png.4bpp \
	graphics/battle_anims/sprites/brown_triangle.png.gbapal \
	graphics/battle_anims/sprites/bubble.png.4bpp \
	graphics/battle_anims/sprites/bubble_burst.png.4bpp \
	graphics/battle_anims/sprites/bubble_burst.png.gbapal \
	graphics/battle_anims/sprites/bubble_burst_2.png.4bpp \
	graphics/battle_anims/sprites/bubble_burst_2.png.gbapal \
	graphics/battle_anims/sprites/clapping.png.4bpp \
	graphics/battle_anims/sprites/clapping.png.gbapal \
	graphics/battle_anims/sprites/claw_slash.png.4bpp \
	graphics/battle_anims/sprites/claw_slash.png.gbapal \
	graphics/battle_anims/sprites/claw_slash_2.png.4bpp \
	graphics/battle_anims/sprites/claw_slash_2.png.gbapal \
	graphics/battle_anims/sprites/closing_eye.png.4bpp \
	graphics/battle_anims/sprites/closing_eye.png.gbapal \
	graphics/battle_anims/sprites/closing_eye_2.png.4bpp \
	graphics/battle_anims/sprites/closing_eye_2.png.gbapal \
	graphics/battle_anims/sprites/coin.png.4bpp \
	graphics/battle_anims/sprites/coin.png.gbapal \
	graphics/battle_anims/sprites/cracked_egg.png.4bpp \
	graphics/battle_anims/sprites/cracked_egg.png.gbapal \
	graphics/battle_anims/sprites/duck.png.4bpp \
	graphics/battle_anims/sprites/duck.png.gbapal \
	graphics/battle_anims/sprites/explosion_2.png.4bpp \
	graphics/battle_anims/sprites/explosion_2.png.gbapal \
	graphics/battle_anims/sprites/explosion_3.png.4bpp \
	graphics/battle_anims/sprites/explosion_4.png.4bpp \
	graphics/battle_anims/sprites/explosion_4.png.gbapal \
	graphics/battle_anims/sprites/explosion_5.png.4bpp \
	graphics/battle_anims/sprites/explosion_6.png.4bpp \
	graphics/battle_anims/sprites/explosion_6.png.gbapal \
	graphics/battle_anims/sprites/fangs.png.4bpp \
	graphics/battle_anims/sprites/fangs.png.gbapal \
	graphics/battle_anims/sprites/fire.png.4bpp \
	graphics/battle_anims/sprites/fire.png.gbapal \
	graphics/battle_anims/sprites/fire_plume.png.4bpp \
	graphics/battle_anims/sprites/fresh_egg.png.4bpp \
	graphics/battle_anims/sprites/fresh_egg.png.gbapal \
	graphics/battle_anims/sprites/fury_swipes.png.4bpp \
	graphics/battle_anims/sprites/fury_swipes.png.gbapal \
	graphics/battle_anims/sprites/glass.png.4bpp \
	graphics/battle_anims/sprites/glass.png.gbapal \
	graphics/battle_anims/sprites/glass_2.png.4bpp \
	graphics/battle_anims/sprites/glass_2.png.gbapal \
	graphics/battle_anims/sprites/gray_smoke.png.4bpp \
	graphics/battle_anims/sprites/gray_smoke.png.gbapal \
	graphics/battle_anims/sprites/gust.png.4bpp \
	graphics/battle_anims/sprites/gust.png.gbapal \
	graphics/battle_anims/sprites/hatched_egg.png.4bpp \
	graphics/battle_anims/sprites/hit.png.4bpp \
	graphics/battle_anims/sprites/hit.png.gbapal \
	graphics/battle_anims/sprites/hit_2.pal.gbapal \
	graphics/battle_anims/sprites/hit_duplicate.png.4bpp \
	graphics/battle_anims/sprites/hit_duplicate.png.gbapal \
	graphics/battle_anims/sprites/horn_hit.png.4bpp \
	graphics/battle_anims/sprites/horn_hit.png.gbapal \
	graphics/battle_anims/sprites/humanoid_foot.png.4bpp \
	graphics/battle_anims/sprites/humanoid_foot.png.gbapal \
	graphics/battle_anims/sprites/humanoid_hand.png.4bpp \
	graphics/battle_anims/sprites/ice_chunk.png.4bpp \
	graphics/battle_anims/sprites/ice_chunk.png.gbapal \
	graphics/battle_anims/sprites/ice_cube.4bpp \
	graphics/battle_anims/sprites/ice_cube.pal.gbapal \
	graphics/battle_anims/sprites/ice_cube_0.png.4bpp \
	graphics/battle_anims/sprites/ice_cube_1.png.4bpp \
	graphics/battle_anims/sprites/ice_cube_2.png.4bpp \
	graphics/battle_anims/sprites/ice_cube_3.png.4bpp \
	graphics/battle_anims/sprites/impact_2.png.4bpp \
	graphics/battle_anims/sprites/impact_2.png.gbapal \
	graphics/battle_anims/sprites/impact_3.png.4bpp \
	graphics/battle_anims/sprites/impact_3.png.gbapal \
	graphics/battle_anims/sprites/leaf.png.4bpp \
	graphics/battle_anims/sprites/leaf.png.gbapal \
	graphics/battle_anims/sprites/leer.png.4bpp \
	graphics/battle_anims/sprites/leer.png.gbapal \
	graphics/battle_anims/sprites/lightning.png.4bpp \
	graphics/battle_anims/sprites/lightning_2.png.4bpp \
	graphics/battle_anims/sprites/lightning_2.png.gbapal \
	graphics/battle_anims/sprites/metal_ball.png.4bpp \
	graphics/battle_anims/sprites/metal_ball.png.gbapal \
	graphics/battle_anims/sprites/monster_doll.png.4bpp \
	graphics/battle_anims/sprites/monster_doll.png.gbapal \
	graphics/battle_anims/sprites/monster_foot.png.4bpp \
	graphics/battle_anims/sprites/mud_unk.png.4bpp \
	graphics/battle_anims/sprites/mud_unk.png.gbapal \
	graphics/battle_anims/sprites/music_notes.png.4bpp \
	graphics/battle_anims/sprites/music_notes.png.gbapal \
	graphics/battle_anims/sprites/needle.png.4bpp \
	graphics/battle_anims/sprites/needle.png.gbapal \
	graphics/battle_anims/sprites/orange.png.4bpp \
	graphics/battle_anims/sprites/orange.png.gbapal \
	graphics/battle_anims/sprites/orb.png.4bpp \
	graphics/battle_anims/sprites/orb.png.gbapal \
	graphics/battle_anims/sprites/pencil_2.png.4bpp \
	graphics/battle_anims/sprites/pencil_2.png.gbapal \
	graphics/battle_anims/sprites/petal.png.4bpp \
	graphics/battle_anims/sprites/petal.png.gbapal \
	graphics/battle_anims/sprites/pink_glove.png.4bpp \
	graphics/battle_anims/sprites/pink_glove.png.gbapal \
	graphics/battle_anims/sprites/pink_heart_2.png.4bpp \
	graphics/battle_anims/sprites/pink_heart_2.png.gbapal \
	graphics/battle_anims/sprites/pink_orb.png.4bpp \
	graphics/battle_anims/sprites/pink_orb.png.gbapal \
	graphics/battle_anims/sprites/poison_powder.png.4bpp \
	graphics/battle_anims/sprites/poison_powder.png.gbapal \
	graphics/battle_anims/sprites/purple_coral.png.4bpp \
	graphics/battle_anims/sprites/purple_coral.png.gbapal \
	graphics/battle_anims/sprites/purple_droplet.png.4bpp \
	graphics/battle_anims/sprites/purple_green_unk.png.4bpp \
	graphics/battle_anims/sprites/purple_green_unk.png.gbapal \
	graphics/battle_anims/sprites/rain_drops.png.4bpp \
	graphics/battle_anims/sprites/rain_drops.png.gbapal \
	graphics/battle_anims/sprites/red_fist.png.4bpp \
	graphics/battle_anims/sprites/red_tube.png.4bpp \
	graphics/battle_anims/sprites/red_tube.png.gbapal \
	graphics/battle_anims/sprites/red_wand.png.4bpp \
	graphics/battle_anims/sprites/red_wand.png.gbapal \
	graphics/battle_anims/sprites/reticle.png.4bpp \
	graphics/battle_anims/sprites/reticle.png.gbapal \
	graphics/battle_anims/sprites/ring.png.4bpp \
	graphics/battle_anims/sprites/ring.png.gbapal \
	graphics/battle_anims/sprites/rocks.png.4bpp \
	graphics/battle_anims/sprites/rocks.png.gbapal \
	graphics/battle_anims/sprites/sap_drip.png.4bpp \
	graphics/battle_anims/sprites/sap_drip.png.gbapal \
	graphics/battle_anims/sprites/sap_drip_2.pal.gbapal \
	graphics/battle_anims/sprites/scratch_2.png.4bpp \
	graphics/battle_anims/sprites/scratch_3.png.4bpp \
	graphics/battle_anims/sprites/seed.png.4bpp \
	graphics/battle_anims/sprites/seed.png.gbapal \
	graphics/battle_anims/sprites/seed_2.png.4bpp \
	graphics/battle_anims/sprites/seed_2.png.gbapal \
	graphics/battle_anims/sprites/shock.png.4bpp \
	graphics/battle_anims/sprites/shock_2.png.4bpp \
	graphics/battle_anims/sprites/shock_2.png.gbapal \
	graphics/battle_anims/sprites/shock_4.png.4bpp \
	graphics/battle_anims/sprites/shock_4.png.gbapal \
	graphics/battle_anims/sprites/slam_hit.png.4bpp \
	graphics/battle_anims/sprites/slam_hit.png.gbapal \
	graphics/battle_anims/sprites/small_ember.png.4bpp \
	graphics/battle_anims/sprites/small_ember.png.gbapal \
	graphics/battle_anims/sprites/smoke.png.4bpp \
	graphics/battle_anims/sprites/smoke.png.gbapal \
	graphics/battle_anims/sprites/smoke_2.png.4bpp \
	graphics/battle_anims/sprites/snowball.png.4bpp \
	graphics/battle_anims/sprites/snowball.png.gbapal \
	graphics/battle_anims/sprites/spark_2.png.4bpp \
	graphics/battle_anims/sprites/spark_2.png.gbapal \
	graphics/battle_anims/sprites/sparkle_1.png.4bpp \
	graphics/battle_anims/sprites/sparkle_1.png.gbapal \
	graphics/battle_anims/sprites/sparkle_2.pal.gbapal \
	graphics/battle_anims/sprites/sparkle_3.png.4bpp \
	graphics/battle_anims/sprites/sparkle_3.png.gbapal \
	graphics/battle_anims/sprites/sparkle_4.png.4bpp \
	graphics/battle_anims/sprites/spikes.png.4bpp \
	graphics/battle_anims/sprites/spikes.png.gbapal \
	graphics/battle_anims/sprites/spinning_fire.png.4bpp \
	graphics/battle_anims/sprites/spinning_green_orbs.png.4bpp \
	graphics/battle_anims/sprites/spinning_green_orbs.png.gbapal \
	graphics/battle_anims/sprites/sprout.png.4bpp \
	graphics/battle_anims/sprites/string_2.png.4bpp \
	graphics/battle_anims/sprites/string_2.png.gbapal \
	graphics/battle_anims/sprites/sword.png.4bpp \
	graphics/battle_anims/sprites/sword.png.gbapal \
	graphics/battle_anims/sprites/sword_2.png.4bpp \
	graphics/battle_anims/sprites/sword_2.png.gbapal \
	graphics/battle_anims/sprites/teeth.png.4bpp \
	graphics/battle_anims/sprites/teeth.png.gbapal \
	graphics/battle_anims/sprites/tied_bag.png.4bpp \
	graphics/battle_anims/sprites/tied_bag.png.gbapal \
	graphics/battle_anims/sprites/tongue.png.4bpp \
	graphics/battle_anims/sprites/tongue.png.gbapal \
	graphics/battle_anims/sprites/unknown.png.4bpp \
	graphics/battle_anims/sprites/unknown.png.gbapal \
	graphics/battle_anims/sprites/vine.png.4bpp \
	graphics/battle_anims/sprites/vine.png.gbapal \
	graphics/battle_anims/sprites/vine_2.png.4bpp \
	graphics/battle_anims/sprites/vine_2.png.gbapal \
	graphics/battle_anims/sprites/water_column.png.4bpp \
	graphics/battle_anims/sprites/water_column.png.gbapal \
	graphics/battle_anims/sprites/water_droplet.png.4bpp \
	graphics/battle_anims/sprites/water_droplet.png.gbapal \
	graphics/battle_anims/sprites/water_droplet_2.png.4bpp \
	graphics/battle_anims/sprites/waving_hand.png.4bpp \
	graphics/battle_anims/sprites/waving_hand.png.gbapal \
	graphics/battle_anims/sprites/web.png.4bpp \
	graphics/battle_anims/sprites/whirlwind.png.4bpp \
	graphics/battle_anims/sprites/whirlwind.png.gbapal \
	graphics/battle_anims/sprites/whirlwind_2.png.4bpp \
	graphics/battle_anims/sprites/white_bag.png.4bpp \
	graphics/battle_anims/sprites/white_bag.png.gbapal \
	graphics/battle_anims/sprites/yellow_ball.png.4bpp \
	graphics/battle_anims/sprites/yellow_ball.png.gbapal \
	graphics/battle_anims/sprites/yellow_unk.png.4bpp \
	graphics/battle_anims/sprites/yellow_unk.png.gbapal \
	graphics/battle_anims/sprites/yellow_unk_2.png.4bpp \
	graphics/battle_anims/sprites/yellow_unk_2.png.gbapal \
	graphics/battle_anims/sprites/z.png.4bpp \
	graphics/battle_anims/sprites/z.png.gbapal \
	graphics/battle_anims/unused/line_sketch.png.4bpp \
	graphics/battle_anims/unused/line_sketch.png.gbapal \
	graphics/battle_anims/unused/line_sketch_2.pal.gbapal \
	graphics/battle_anims/unused/line_sketch_2.png.8bpp \
	graphics/battle_anims/unused/metronome_hand_small.png.4bpp \
	graphics/battle_anims/unused/music_notes.pal.gbapal \
	graphics/battle_anims/unused/music_notes.png.4bpp \
	graphics/battle_anims/unused/spinning_ball.png.4bpp \
	graphics/battle_anims/unused/spinning_ball.png.gbapal \
	graphics/battle_anims/unused/spinning_ball_2.pal.gbapal \
	graphics/battle_anims/unused/water_splash.png.8bpp \
	graphics/battle_anims/unused/water_splash.png.gbapal \
	graphics/interface/blank.png.4bpp \
	graphics/unused/basic_frame.png.4bpp \
	graphics/unused/basic_frame.png.gbapal \
	graphics/unused/color_frames.png.gbapal \
	graphics/unused/color_frames.png_num_tiles_353__Wnum_tiles.4bpp \
	graphics/unused/obi1.4bpp \
	graphics/unused/obi2.4bpp \
	graphics/unused/obi_palpak1.gbapal \
	graphics/unused/obi_palpak3.gbapal \
	graphics/unused/old_battle_interface_1.png.4bpp \
	graphics/unused/old_battle_interface_2.png.4bpp \
	graphics/unused/old_battle_interface_3.png.4bpp \
	graphics/unused/old_bulbasaur.png.4bpp \
	graphics/unused/old_bulbasaur2.png.4bpp \
	graphics/unused/old_charizard.png.4bpp \
	graphics/unused/old_pal1.pal.gbapal \
	graphics/unused/old_pal2.pal.gbapal \
	graphics/unused/old_pal3.pal.gbapal \
	graphics/unused/old_pal4.pal.gbapal \
	graphics/unused/old_pal5.pal.gbapal \
	graphics/unused/old_pal6.pal.gbapal \
	graphics/unused/old_pal7.pal.gbapal \
	graphics/unused/redyellowgreen_frame.bin

$(filter %.pal.gbapal,$(JP_BATTLE_ANIM_FAMILY_INTERMEDIATES)): %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

$(filter %.png.4bpp,$(JP_BATTLE_ANIM_FAMILY_INTERMEDIATES)): %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

$(filter %.png.8bpp,$(JP_BATTLE_ANIM_FAMILY_INTERMEDIATES)): %.png.8bpp: %.png Makefile | tools
	$(GFX) $< $@

$(filter %.png.gbapal,$(JP_BATTLE_ANIM_FAMILY_INTERMEDIATES)): %.png.gbapal: %.png Makefile | tools
	$(GFX) $< $@

graphics/unused/color_frames.png_num_tiles_353__Wnum_tiles.4bpp: graphics/unused/color_frames.png Makefile | tools
	$(GFX) $< $@ -num_tiles 353 -Wnum_tiles

$(JP_BATTLE_ANIM_FAMILY_ASSETS): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_BATTLE_ANIM_FAMILY_ASSETS)

$(C_BUILDDIR)/evolution_scene.d: src/evolution_scene.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/evolution_scene.d

$(C_BUILDDIR)/evolution_scene.o: src/evolution_scene.c charmap.txt $(JP_EVOLUTION_SCENE_ASSETS) Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/evolution_scene.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/evolution_scene.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/evolution_scene.gen.s

$(C_BUILDDIR)/pokemon.o: src/pokemon.c charmap.txt include/battle.h include/constants/abilities.h include/constants/battle_frontier.h include/constants/battle_move_effects.h include/constants/item_effects.h include/constants/items.h include/constants/moves.h include/constants/pokemon.h include/constants/species.h include/constants/tms_hms.h include/constants/trainers.h include/global.h include/pokemon.h src/data/battle_moves.h src/data/pokemon/cry_ids.h src/data/pokemon/evolution.h src/data/pokemon/experience_tables.h src/data/pokemon/item_effects.h src/data/pokemon/level_up_learnset_pointers.h src/data/pokemon/level_up_learnsets.h src/data/pokemon/species_info.h src/data/pokemon/tmhm_learnsets.h src/data/pokemon/trainer_class_lookups.h Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokemon.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokemon.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokemon.gen.s

JP_FRONTIER_UI_ASSETS := graphics/battle_frontier/arena_judgment_symbols.png.4bpp.lz \
	graphics/battle_frontier/arena_judgment_symbols.png.gbapal.lz \
	graphics/battle_frontier/dome_anim1.pal.gbapal \
	graphics/battle_frontier/dome_anim2.pal.gbapal \
	graphics/battle_frontier/dome_anim3.pal.gbapal \
	graphics/battle_frontier/dome_anim4.pal.gbapal \
	graphics/battle_frontier/multi_battle_intro_bg_opponent.bin.lz \
	graphics/battle_frontier/multi_battle_intro_bg_player.bin.lz \
	graphics/battle_frontier/pyramid_floor.pal.gbapal \
	graphics/battle_frontier/tourney_buttons.pal.gbapal.lz \
	graphics/battle_frontier/tourney_buttons.png.4bpp.lz \
	graphics/battle_frontier/tourney_info_card.png.4bpp.lz \
	graphics/battle_frontier/tourney_info_card_bg.bin.lz \
	graphics/battle_frontier/tourney_info_card_tilemap.bin.lz \
	graphics/battle_frontier/tourney_line.png.4bpp.lz \
	graphics/battle_frontier/tourney_line_down_map.bin.lz \
	graphics/battle_frontier/tourney_line_up_map.bin.lz \
	graphics/battle_frontier/tourney_match_card_bg.pal.gbapal.lz \
	graphics/battle_frontier/tourney_tree.bin.lz \
	graphics/battle_frontier/tourney_tree.png.4bpp.lz \
	graphics/battle_frontier/tourney_tree.png.gbapal.lz \
	graphics/battle_interface/text.pal.gbapal.lz \
	graphics/battle_interface/text_pp.pal.gbapal \
	 \


JP_FRONTIER_UI_INTERMEDIATES := graphics/battle_frontier/arena_judgment_symbols.png.4bpp \
	graphics/battle_frontier/arena_judgment_symbols.png.gbapal \
	graphics/battle_frontier/tourney_buttons.pal.gbapal \
	graphics/battle_frontier/tourney_buttons.png.4bpp \
	graphics/battle_frontier/tourney_info_card.png.4bpp \
	graphics/battle_frontier/tourney_line.png.4bpp \
	graphics/battle_frontier/tourney_match_card_bg.pal.gbapal \
	graphics/battle_frontier/tourney_tree.png.4bpp \
	graphics/battle_frontier/tourney_tree.png.gbapal \
	graphics/battle_interface/text.pal.gbapal

graphics/battle_frontier/arena_judgment_symbols.png.4bpp graphics/battle_frontier/tourney_buttons.png.4bpp graphics/battle_frontier/tourney_info_card.png.4bpp graphics/battle_frontier/tourney_line.png.4bpp graphics/battle_frontier/tourney_tree.png.4bpp: %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/battle_frontier/arena_judgment_symbols.png.gbapal graphics/battle_frontier/tourney_tree.png.gbapal: %.png.gbapal: %.png Makefile | tools
	$(GFX) $< $@

graphics/battle_frontier/dome_anim1.pal.gbapal graphics/battle_frontier/dome_anim2.pal.gbapal graphics/battle_frontier/dome_anim3.pal.gbapal graphics/battle_frontier/dome_anim4.pal.gbapal graphics/battle_frontier/pyramid_floor.pal.gbapal graphics/battle_frontier/tourney_buttons.pal.gbapal graphics/battle_frontier/tourney_match_card_bg.pal.gbapal graphics/battle_interface/text.pal.gbapal graphics/battle_interface/text_pp.pal.gbapal  : %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

$(filter %.lz,$(JP_FRONTIER_UI_ASSETS)): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_FRONTIER_UI_ASSETS)

$(C_BUILDDIR)/graphics.o: src/data/graphics/intro_scene.h

$(C_BUILDDIR)/intro_credits_graphics.o: src/intro_credits_graphics.c charmap.txt include/intro_credits_graphics.h include/graphics.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/intro_credits_graphics.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/intro_credits_graphics.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/intro_credits_graphics.gen.s

JP_BATTLE_ENTRY_ASSETS := graphics/battle_environment/building/anim_map.bin.lz \
	graphics/battle_environment/building/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/building/gym.pal.gbapal.lz \
	graphics/battle_environment/building/leader.pal.gbapal.lz \
	graphics/battle_environment/building/map.bin.lz \
	graphics/battle_environment/building/palette.pal.gbapal.lz \
	graphics/battle_environment/building/tiles.png.4bpp.lz \
	graphics/battle_environment/cave/anim_map.bin.lz \
	graphics/battle_environment/cave/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/cave/groudon.pal.gbapal.lz \
	graphics/battle_environment/cave/map.bin.lz \
	graphics/battle_environment/cave/palette.pal.gbapal.lz \
	graphics/battle_environment/cave/tiles.png.4bpp.lz \
	graphics/battle_environment/long_grass/anim_map.bin.lz \
	graphics/battle_environment/long_grass/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/long_grass/map.bin.lz \
	graphics/battle_environment/long_grass/palette.pal.gbapal.lz \
	graphics/battle_environment/long_grass/tiles.png.4bpp.lz \
	graphics/battle_environment/plain/palette.pal.gbapal.lz \
	graphics/battle_environment/pond_water/anim_map.bin.lz \
	graphics/battle_environment/pond_water/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/pond_water/map.bin.lz \
	graphics/battle_environment/pond_water/palette.pal.gbapal.lz \
	graphics/battle_environment/pond_water/tiles.png.4bpp.lz \
	graphics/battle_environment/rock/anim_map.bin.lz \
	graphics/battle_environment/rock/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/rock/map.bin.lz \
	graphics/battle_environment/rock/palette.pal.gbapal.lz \
	graphics/battle_environment/rock/tiles.png.4bpp.lz \
	graphics/battle_environment/sand/anim_map.bin.lz \
	graphics/battle_environment/sand/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/sand/map.bin.lz \
	graphics/battle_environment/sand/palette.pal.gbapal.lz \
	graphics/battle_environment/sand/tiles.png.4bpp.lz \
	graphics/battle_environment/sky/anim_map.bin.lz \
	graphics/battle_environment/sky/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/sky/map.bin.lz \
	graphics/battle_environment/sky/palette.pal.gbapal.lz \
	graphics/battle_environment/sky/tiles.png.4bpp.lz \
	graphics/battle_environment/stadium/aqua.pal.gbapal.lz \
	graphics/battle_environment/stadium/battle_frontier.pal.gbapal.lz \
	graphics/battle_environment/stadium/drake.pal.gbapal.lz \
	graphics/battle_environment/stadium/glacia.pal.gbapal.lz \
	graphics/battle_environment/stadium/magma.pal.gbapal.lz \
	graphics/battle_environment/stadium/map.bin.lz \
	graphics/battle_environment/stadium/phoebe.pal.gbapal.lz \
	graphics/battle_environment/stadium/sidney.pal.gbapal.lz \
	graphics/battle_environment/stadium/tiles.png.4bpp.lz \
	graphics/battle_environment/stadium/wallace.pal.gbapal.lz \
	graphics/battle_environment/tall_grass/anim_map.bin.lz \
	graphics/battle_environment/tall_grass/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/tall_grass/map.bin.lz \
	graphics/battle_environment/tall_grass/palette.pal.gbapal.lz \
	graphics/battle_environment/tall_grass/tiles.png.4bpp.lz \
	graphics/battle_environment/underwater/anim_map.bin.lz \
	graphics/battle_environment/underwater/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/underwater/map.bin.lz \
	graphics/battle_environment/underwater/palette.pal.gbapal.lz \
	graphics/battle_environment/underwater/tiles.png.4bpp.lz \
	graphics/battle_environment/water/anim_map.bin.lz \
	graphics/battle_environment/water/anim_tiles.png.4bpp.lz \
	graphics/battle_environment/water/kyogre.pal.gbapal.lz \
	graphics/battle_environment/water/map.bin.lz \
	graphics/battle_environment/water/palette.pal.gbapal.lz \
	graphics/battle_environment/water/tiles.png.4bpp.lz \
	graphics/battle_transitions/vs.png.4bpp.lz \
	graphics/battle_transitions/vs_frame.bin.lz \
	graphics/battle_transitions/vs_frame.png.gbapal.lz \
	graphics/battle_transitions/vs_frame.png_num_tiles_16__Wnum_tiles.4bpp.lz

JP_BATTLE_ENTRY_INTERMEDIATES := graphics/battle_environment/building/anim_tiles.png.4bpp \
	graphics/battle_environment/building/gym.pal.gbapal \
	graphics/battle_environment/building/leader.pal.gbapal \
	graphics/battle_environment/building/palette.pal.gbapal \
	graphics/battle_environment/building/tiles.png.4bpp \
	graphics/battle_environment/cave/anim_tiles.png.4bpp \
	graphics/battle_environment/cave/groudon.pal.gbapal \
	graphics/battle_environment/cave/palette.pal.gbapal \
	graphics/battle_environment/cave/tiles.png.4bpp \
	graphics/battle_environment/long_grass/anim_tiles.png.4bpp \
	graphics/battle_environment/long_grass/palette.pal.gbapal \
	graphics/battle_environment/long_grass/tiles.png.4bpp \
	graphics/battle_environment/plain/palette.pal.gbapal \
	graphics/battle_environment/pond_water/anim_tiles.png.4bpp \
	graphics/battle_environment/pond_water/palette.pal.gbapal \
	graphics/battle_environment/pond_water/tiles.png.4bpp \
	graphics/battle_environment/rock/anim_tiles.png.4bpp \
	graphics/battle_environment/rock/palette.pal.gbapal \
	graphics/battle_environment/rock/tiles.png.4bpp \
	graphics/battle_environment/sand/anim_tiles.png.4bpp \
	graphics/battle_environment/sand/palette.pal.gbapal \
	graphics/battle_environment/sand/tiles.png.4bpp \
	graphics/battle_environment/sky/anim_tiles.png.4bpp \
	graphics/battle_environment/sky/palette.pal.gbapal \
	graphics/battle_environment/sky/tiles.png.4bpp \
	graphics/battle_environment/stadium/aqua.pal.gbapal \
	graphics/battle_environment/stadium/battle_frontier.pal.gbapal \
	graphics/battle_environment/stadium/drake.pal.gbapal \
	graphics/battle_environment/stadium/glacia.pal.gbapal \
	graphics/battle_environment/stadium/magma.pal.gbapal \
	graphics/battle_environment/stadium/phoebe.pal.gbapal \
	graphics/battle_environment/stadium/sidney.pal.gbapal \
	graphics/battle_environment/stadium/tiles.png.4bpp \
	graphics/battle_environment/stadium/wallace.pal.gbapal \
	graphics/battle_environment/tall_grass/anim_tiles.png.4bpp \
	graphics/battle_environment/tall_grass/palette.pal.gbapal \
	graphics/battle_environment/tall_grass/tiles.png.4bpp \
	graphics/battle_environment/underwater/anim_tiles.png.4bpp \
	graphics/battle_environment/underwater/palette.pal.gbapal \
	graphics/battle_environment/underwater/tiles.png.4bpp \
	graphics/battle_environment/water/anim_tiles.png.4bpp \
	graphics/battle_environment/water/kyogre.pal.gbapal \
	graphics/battle_environment/water/palette.pal.gbapal \
	graphics/battle_environment/water/tiles.png.4bpp \
	graphics/battle_transitions/vs.png.4bpp \
	graphics/battle_transitions/vs_frame.png.gbapal \
	graphics/battle_transitions/vs_frame.png_num_tiles_16__Wnum_tiles.4bpp

graphics/battle_environment/building/anim_tiles.png.4bpp graphics/battle_environment/building/tiles.png.4bpp graphics/battle_environment/cave/anim_tiles.png.4bpp graphics/battle_environment/cave/tiles.png.4bpp graphics/battle_environment/long_grass/anim_tiles.png.4bpp graphics/battle_environment/long_grass/tiles.png.4bpp graphics/battle_environment/pond_water/anim_tiles.png.4bpp graphics/battle_environment/pond_water/tiles.png.4bpp graphics/battle_environment/rock/anim_tiles.png.4bpp graphics/battle_environment/rock/tiles.png.4bpp graphics/battle_environment/sand/anim_tiles.png.4bpp graphics/battle_environment/sand/tiles.png.4bpp graphics/battle_environment/sky/anim_tiles.png.4bpp graphics/battle_environment/sky/tiles.png.4bpp graphics/battle_environment/stadium/tiles.png.4bpp graphics/battle_environment/tall_grass/anim_tiles.png.4bpp graphics/battle_environment/tall_grass/tiles.png.4bpp graphics/battle_environment/underwater/anim_tiles.png.4bpp graphics/battle_environment/underwater/tiles.png.4bpp graphics/battle_environment/water/anim_tiles.png.4bpp graphics/battle_environment/water/tiles.png.4bpp graphics/battle_transitions/vs.png.4bpp: %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/battle_transitions/vs_frame.png.gbapal: %.png.gbapal: %.png Makefile | tools
	$(GFX) $< $@

graphics/battle_environment/building/gym.pal.gbapal graphics/battle_environment/building/leader.pal.gbapal graphics/battle_environment/building/palette.pal.gbapal graphics/battle_environment/cave/groudon.pal.gbapal graphics/battle_environment/cave/palette.pal.gbapal graphics/battle_environment/long_grass/palette.pal.gbapal graphics/battle_environment/plain/palette.pal.gbapal graphics/battle_environment/pond_water/palette.pal.gbapal graphics/battle_environment/rock/palette.pal.gbapal graphics/battle_environment/sand/palette.pal.gbapal graphics/battle_environment/sky/palette.pal.gbapal graphics/battle_environment/stadium/aqua.pal.gbapal graphics/battle_environment/stadium/battle_frontier.pal.gbapal graphics/battle_environment/stadium/drake.pal.gbapal graphics/battle_environment/stadium/glacia.pal.gbapal graphics/battle_environment/stadium/magma.pal.gbapal graphics/battle_environment/stadium/phoebe.pal.gbapal graphics/battle_environment/stadium/sidney.pal.gbapal graphics/battle_environment/stadium/wallace.pal.gbapal graphics/battle_environment/tall_grass/palette.pal.gbapal graphics/battle_environment/underwater/palette.pal.gbapal graphics/battle_environment/water/kyogre.pal.gbapal graphics/battle_environment/water/palette.pal.gbapal: %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

graphics/battle_transitions/vs_frame.png_num_tiles_16__Wnum_tiles.4bpp: graphics/battle_transitions/vs_frame.png Makefile | tools
	$(GFX) $< $@ -num_tiles 16 -Wnum_tiles

$(JP_BATTLE_ENTRY_ASSETS): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: src/data/graphics/battle_environment.h $(JP_BATTLE_ENTRY_ASSETS)

JP_BATTLE_ANIM_REMAINING_ASSETS := graphics/battle_anims/backgrounds/attract.bin.lz \
	graphics/battle_anims/backgrounds/attract.png.4bpp.lz \
	graphics/battle_anims/backgrounds/attract.png.gbapal.lz \
	graphics/battle_anims/backgrounds/aurora.bin.lz \
	graphics/battle_anims/backgrounds/aurora.png.4bpp.lz \
	graphics/battle_anims/backgrounds/aurora.png.gbapal.lz \
	graphics/battle_anims/backgrounds/bug.pal.gbapal.lz \
	graphics/battle_anims/backgrounds/cosmic.bin.lz \
	graphics/battle_anims/backgrounds/cosmic.png.4bpp.lz \
	graphics/battle_anims/backgrounds/cosmic.png.gbapal.lz \
	graphics/battle_anims/backgrounds/dark.bin.lz \
	graphics/battle_anims/backgrounds/dark.png.4bpp.lz \
	graphics/battle_anims/backgrounds/dark.png.gbapal.lz \
	graphics/battle_anims/backgrounds/drill.bin.lz \
	graphics/battle_anims/backgrounds/drill.png.4bpp.lz \
	graphics/battle_anims/backgrounds/drill.png.gbapal.lz \
	graphics/battle_anims/backgrounds/drill_contests.bin.lz \
	graphics/battle_anims/backgrounds/fissure.bin.lz \
	graphics/battle_anims/backgrounds/fissure.png.4bpp.lz \
	graphics/battle_anims/backgrounds/fissure.png.gbapal.lz \
	graphics/battle_anims/backgrounds/fog.bin.lz \
	graphics/battle_anims/backgrounds/ghost.bin.lz \
	graphics/battle_anims/backgrounds/ghost.png.4bpp.lz \
	graphics/battle_anims/backgrounds/ghost.png.gbapal.lz \
	graphics/battle_anims/backgrounds/guillotine.png.4bpp.lz \
	graphics/battle_anims/backgrounds/guillotine.png.gbapal.lz \
	graphics/battle_anims/backgrounds/guillotine_contests.bin.lz \
	graphics/battle_anims/backgrounds/guillotine_opponent.bin.lz \
	graphics/battle_anims/backgrounds/guillotine_player.bin.lz \
	graphics/battle_anims/backgrounds/highspeed.png.4bpp.lz \
	graphics/battle_anims/backgrounds/highspeed.png.gbapal.lz \
	graphics/battle_anims/backgrounds/highspeed_opponent.bin.lz \
	graphics/battle_anims/backgrounds/highspeed_player.bin.lz \
	graphics/battle_anims/backgrounds/ice.bin.lz \
	graphics/battle_anims/backgrounds/ice.png.4bpp.lz \
	graphics/battle_anims/backgrounds/ice.png.gbapal.lz \
	graphics/battle_anims/backgrounds/impact.png.4bpp.lz \
	graphics/battle_anims/backgrounds/impact.png.gbapal.lz \
	graphics/battle_anims/backgrounds/impact_contests.bin.lz \
	graphics/battle_anims/backgrounds/impact_opponent.bin.lz \
	graphics/battle_anims/backgrounds/impact_player.bin.lz \
	graphics/battle_anims/backgrounds/in_air.bin.lz \
	graphics/battle_anims/backgrounds/in_air.png.4bpp.lz \
	graphics/battle_anims/backgrounds/in_air.png.gbapal.lz \
	graphics/battle_anims/backgrounds/psychic.bin.lz \
	graphics/battle_anims/backgrounds/psychic.png.4bpp.lz \
	graphics/battle_anims/backgrounds/psychic.png.gbapal.lz \
	graphics/battle_anims/backgrounds/sandstorm_brew.bin.lz \
	graphics/battle_anims/backgrounds/sandstorm_brew.png.4bpp.lz \
	graphics/battle_anims/backgrounds/scary_face.png.4bpp.lz \
	graphics/battle_anims/backgrounds/scary_face.png.gbapal.lz \
	graphics/battle_anims/backgrounds/scary_face_contest.bin.lz \
	graphics/battle_anims/backgrounds/scary_face_opponent.bin.lz \
	graphics/battle_anims/backgrounds/scary_face_player.bin.lz \
	graphics/battle_anims/backgrounds/sky.pal.gbapal.lz \
	graphics/battle_anims/backgrounds/solarbeam.bin.lz \
	graphics/battle_anims/backgrounds/solarbeam.pal.gbapal.lz \
	graphics/battle_anims/backgrounds/thunder.bin.lz \
	graphics/battle_anims/backgrounds/thunder.png.4bpp.lz \
	graphics/battle_anims/backgrounds/thunder.png.gbapal.lz \
	graphics/battle_anims/backgrounds/water.png.4bpp.lz \
	graphics/battle_anims/backgrounds/water.png.gbapal.lz \
	graphics/battle_anims/backgrounds/water_contest.bin.lz \
	graphics/battle_anims/backgrounds/water_muddy.pal.gbapal.lz \
	graphics/battle_anims/backgrounds/water_opponent.bin.lz \
	graphics/battle_anims/backgrounds/water_player.bin.lz \
	graphics/battle_anims/masks/cure_bubbles.bin.lz \
	graphics/battle_anims/masks/cure_bubbles.png.4bpp.lz \
	graphics/battle_anims/masks/cure_bubbles.png.gbapal.lz \
	graphics/battle_anims/masks/curse.bin.lz \
	graphics/battle_anims/masks/curse.png.4bpp.lz \
	graphics/battle_anims/masks/light_beam.bin.lz \
	graphics/battle_anims/masks/light_beam.png.4bpp.lz \
	graphics/battle_anims/masks/light_beam.png.gbapal.lz \
	graphics/battle_anims/masks/metal_shine.bin.lz \
	graphics/battle_anims/masks/metal_shine.png.4bpp.lz \
	graphics/battle_anims/masks/metal_shine.png.gbapal.lz \
	graphics/battle_anims/masks/unused_level_up.bin.lz \
	graphics/battle_anims/masks/unused_level_up.png_num_tiles_14__Wnum_tiles.4bpp.lz \
	graphics/battle_anims/sprites/air_wave_2.png.4bpp.lz \
	graphics/battle_anims/sprites/air_wave_2.png.gbapal.lz \
	graphics/battle_anims/sprites/angel.png.4bpp.lz \
	graphics/battle_anims/sprites/angel.png.gbapal.lz \
	graphics/battle_anims/sprites/anger.png.4bpp.lz \
	graphics/battle_anims/sprites/anger.png.gbapal.lz \
	graphics/battle_anims/sprites/bell.png.4bpp.lz \
	graphics/battle_anims/sprites/bell.png.gbapal.lz \
	graphics/battle_anims/sprites/bird.png.4bpp.lz \
	graphics/battle_anims/sprites/bird.png.gbapal.lz \
	graphics/battle_anims/sprites/black_ball_2.png.4bpp.lz \
	graphics/battle_anims/sprites/black_ball_2.png.gbapal.lz \
	graphics/battle_anims/sprites/blue_light_wall.pal.gbapal.lz \
	graphics/battle_anims/sprites/blue_orb.pal.gbapal.lz \
	graphics/battle_anims/sprites/blue_ring.pal.gbapal.lz \
	graphics/battle_anims/sprites/blue_ring_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/bluegreen_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/bluegreen_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/breaking_egg.png.4bpp.lz \
	graphics/battle_anims/sprites/breaking_egg.png.gbapal.lz \
	graphics/battle_anims/sprites/brown_orb.pal.gbapal.lz \
	graphics/battle_anims/sprites/circle_impact.png.4bpp.lz \
	graphics/battle_anims/sprites/circle_impact.png.gbapal.lz \
	graphics/battle_anims/sprites/circle_of_light.png.4bpp.lz \
	graphics/battle_anims/sprites/clamp.png.4bpp.lz \
	graphics/battle_anims/sprites/confetti.png.4bpp.lz \
	graphics/battle_anims/sprites/confetti.png.gbapal.lz \
	graphics/battle_anims/sprites/conversion.png.4bpp.lz \
	graphics/battle_anims/sprites/conversion.png.gbapal.lz \
	graphics/battle_anims/sprites/cross_impact.png.4bpp.lz \
	graphics/battle_anims/sprites/cross_impact.png.gbapal.lz \
	graphics/battle_anims/sprites/cut.png.4bpp.lz \
	graphics/battle_anims/sprites/devil.png.4bpp.lz \
	graphics/battle_anims/sprites/devil.png.gbapal.lz \
	graphics/battle_anims/sprites/dirt_mound.png.4bpp.lz \
	graphics/battle_anims/sprites/dirt_mound.png.gbapal.lz \
	graphics/battle_anims/sprites/eclipsing_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/eclipsing_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/electric_orbs.png.4bpp.lz \
	graphics/battle_anims/sprites/electric_orbs.png.gbapal.lz \
	graphics/battle_anims/sprites/electricity.png.4bpp.lz \
	graphics/battle_anims/sprites/explosion.png.4bpp.lz \
	graphics/battle_anims/sprites/explosion.png.gbapal.lz \
	graphics/battle_anims/sprites/eye.png.4bpp.lz \
	graphics/battle_anims/sprites/eye.png.gbapal.lz \
	graphics/battle_anims/sprites/eye_sparkle.png.4bpp.lz \
	graphics/battle_anims/sprites/eye_sparkle.png.gbapal.lz \
	graphics/battle_anims/sprites/fang_attack.png.4bpp.lz \
	graphics/battle_anims/sprites/fang_attack.png.gbapal.lz \
	graphics/battle_anims/sprites/finger.png.4bpp.lz \
	graphics/battle_anims/sprites/finger.png.gbapal.lz \
	graphics/battle_anims/sprites/finger_2.png.4bpp.lz \
	graphics/battle_anims/sprites/flat_rock.png.4bpp.lz \
	graphics/battle_anims/sprites/flat_rock.png.gbapal.lz \
	graphics/battle_anims/sprites/flower.4bpp.lz \
	graphics/battle_anims/sprites/flower.pal.gbapal.lz \
	graphics/battle_anims/sprites/flying_dirt.png.4bpp.lz \
	graphics/battle_anims/sprites/flying_dirt.png.gbapal.lz \
	graphics/battle_anims/sprites/focus_energy.png.4bpp.lz \
	graphics/battle_anims/sprites/focus_energy.png.gbapal.lz \
	graphics/battle_anims/sprites/gem_1.png.4bpp.lz \
	graphics/battle_anims/sprites/gem_1.png.gbapal.lz \
	graphics/battle_anims/sprites/gem_2.png.4bpp.lz \
	graphics/battle_anims/sprites/gem_3.png.4bpp.lz \
	graphics/battle_anims/sprites/ghostly_spirit.png.4bpp.lz \
	graphics/battle_anims/sprites/ghostly_spirit.png.gbapal.lz \
	graphics/battle_anims/sprites/glowy_blue_orb.pal.gbapal.lz \
	graphics/battle_anims/sprites/glowy_green_orb.pal.gbapal.lz \
	graphics/battle_anims/sprites/glowy_red_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/glowy_red_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/gold_ring.png.4bpp.lz \
	graphics/battle_anims/sprites/gold_ring.png.gbapal.lz \
	graphics/battle_anims/sprites/gold_stars.png.4bpp.lz \
	graphics/battle_anims/sprites/gold_stars.png.gbapal.lz \
	graphics/battle_anims/sprites/gray_light_wall.pal.gbapal.lz \
	graphics/battle_anims/sprites/gray_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/gray_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/green_light_wall.png.4bpp.lz \
	graphics/battle_anims/sprites/green_light_wall.png.gbapal.lz \
	graphics/battle_anims/sprites/green_sparkle.png.4bpp.lz \
	graphics/battle_anims/sprites/green_sparkle.png.gbapal.lz \
	graphics/battle_anims/sprites/green_spike.png.4bpp.lz \
	graphics/battle_anims/sprites/green_spike.png.gbapal.lz \
	graphics/battle_anims/sprites/green_star.png.4bpp.lz \
	graphics/battle_anims/sprites/green_star.png.gbapal.lz \
	graphics/battle_anims/sprites/guard_ring.png.4bpp.lz \
	graphics/battle_anims/sprites/guard_ring.png.gbapal.lz \
	graphics/battle_anims/sprites/hail.png.4bpp.lz \
	graphics/battle_anims/sprites/hail.png.gbapal.lz \
	graphics/battle_anims/sprites/hands_and_feet.png.4bpp.lz \
	graphics/battle_anims/sprites/hands_and_feet.png.gbapal.lz \
	graphics/battle_anims/sprites/hollow_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/hollow_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/horn_hit_2.png.4bpp.lz \
	graphics/battle_anims/sprites/horn_hit_2.png.gbapal.lz \
	graphics/battle_anims/sprites/ice_crystals.4bpp.lz \
	graphics/battle_anims/sprites/ice_crystals.pal.gbapal.lz \
	graphics/battle_anims/sprites/ice_spikes.png.4bpp.lz \
	graphics/battle_anims/sprites/icicle_spear.png.4bpp.lz \
	graphics/battle_anims/sprites/icicle_spear.png.gbapal.lz \
	graphics/battle_anims/sprites/impact.png.4bpp.lz \
	graphics/battle_anims/sprites/impact.png.gbapal.lz \
	graphics/battle_anims/sprites/item_bag.png.4bpp.lz \
	graphics/battle_anims/sprites/item_bag.png.gbapal.lz \
	graphics/battle_anims/sprites/jagged_music_note.png.4bpp.lz \
	graphics/battle_anims/sprites/jagged_music_note.png.gbapal.lz \
	graphics/battle_anims/sprites/large_fresh_egg.png.4bpp.lz \
	graphics/battle_anims/sprites/large_fresh_egg.png.gbapal.lz \
	graphics/battle_anims/sprites/letter_z.png.4bpp.lz \
	graphics/battle_anims/sprites/letter_z.png.gbapal.lz \
	graphics/battle_anims/sprites/lick.png.4bpp.lz \
	graphics/battle_anims/sprites/lick.png.gbapal.lz \
	graphics/battle_anims/sprites/lightbulb.png.4bpp.lz \
	graphics/battle_anims/sprites/lightbulb.png.gbapal.lz \
	graphics/battle_anims/sprites/lock_on.png.4bpp.lz \
	graphics/battle_anims/sprites/lock_on.png.gbapal.lz \
	graphics/battle_anims/sprites/magenta_heart.png.4bpp.lz \
	graphics/battle_anims/sprites/magenta_heart.png.gbapal.lz \
	graphics/battle_anims/sprites/magnifying_glass.png.4bpp.lz \
	graphics/battle_anims/sprites/magnifying_glass.png.gbapal.lz \
	graphics/battle_anims/sprites/metal_sound_waves.png.4bpp.lz \
	graphics/battle_anims/sprites/metal_sound_waves.png.gbapal.lz \
	graphics/battle_anims/sprites/meteor.png.4bpp.lz \
	graphics/battle_anims/sprites/meteor.png.gbapal.lz \
	graphics/battle_anims/sprites/milk_bottle.png.4bpp.lz \
	graphics/battle_anims/sprites/milk_bottle.png.gbapal.lz \
	graphics/battle_anims/sprites/mist_cloud.png.4bpp.lz \
	graphics/battle_anims/sprites/mist_cloud.png.gbapal.lz \
	graphics/battle_anims/sprites/moon.png.4bpp.lz \
	graphics/battle_anims/sprites/moon.png.gbapal.lz \
	graphics/battle_anims/sprites/movement_waves.png.4bpp.lz \
	graphics/battle_anims/sprites/movement_waves.png.gbapal.lz \
	graphics/battle_anims/sprites/mud_sand.4bpp.lz \
	graphics/battle_anims/sprites/mud_sand.pal.gbapal.lz \
	graphics/battle_anims/sprites/music_notes_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/music_notes_2.png.4bpp.lz \
	graphics/battle_anims/sprites/nail.png.4bpp.lz \
	graphics/battle_anims/sprites/nail.png.gbapal.lz \
	graphics/battle_anims/sprites/noise_line.png.4bpp.lz \
	graphics/battle_anims/sprites/opening_eye.png.4bpp.lz \
	graphics/battle_anims/sprites/opening_eye.png.gbapal.lz \
	graphics/battle_anims/sprites/orange_light_wall.pal.gbapal.lz \
	graphics/battle_anims/sprites/orbs.png.4bpp.lz \
	graphics/battle_anims/sprites/orbs.png.gbapal.lz \
	graphics/battle_anims/sprites/pain_split.png.4bpp.lz \
	graphics/battle_anims/sprites/pain_split.png.gbapal.lz \
	graphics/battle_anims/sprites/particles.png.4bpp.lz \
	graphics/battle_anims/sprites/paw_print.png.4bpp.lz \
	graphics/battle_anims/sprites/paw_print.png.gbapal.lz \
	graphics/battle_anims/sprites/pencil.png.4bpp.lz \
	graphics/battle_anims/sprites/pencil.png.gbapal.lz \
	graphics/battle_anims/sprites/pink_cloud.png.4bpp.lz \
	graphics/battle_anims/sprites/pink_cloud.png.gbapal.lz \
	graphics/battle_anims/sprites/pink_heart.pal.gbapal.lz \
	graphics/battle_anims/sprites/pink_petal.png.4bpp.lz \
	graphics/battle_anims/sprites/pink_petal.png.gbapal.lz \
	graphics/battle_anims/sprites/poison_bubble.png.4bpp.lz \
	graphics/battle_anims/sprites/poison_bubble.png.gbapal.lz \
	graphics/battle_anims/sprites/pokeball.png.4bpp.lz \
	graphics/battle_anims/sprites/pokeball.png.gbapal.lz \
	graphics/battle_anims/sprites/pokeblock.png.4bpp.lz \
	graphics/battle_anims/sprites/pokeblock.png.gbapal.lz \
	graphics/battle_anims/sprites/protect.png.4bpp.lz \
	graphics/battle_anims/sprites/protect.png.gbapal.lz \
	graphics/battle_anims/sprites/punch_impact.png.4bpp.lz \
	graphics/battle_anims/sprites/punch_impact.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_flame.png.4bpp.lz \
	graphics/battle_anims/sprites/purple_flame.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_gas_cloud.pal.gbapal.lz \
	graphics/battle_anims/sprites/purple_hand_outline.png.4bpp.lz \
	graphics/battle_anims/sprites/purple_hand_outline.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_ring.pal.gbapal.lz \
	graphics/battle_anims/sprites/purple_scratch.png.4bpp.lz \
	graphics/battle_anims/sprites/purple_scratch.png.gbapal.lz \
	graphics/battle_anims/sprites/purple_swipe.png.4bpp.lz \
	graphics/battle_anims/sprites/rainbow_rings.png.4bpp.lz \
	graphics/battle_anims/sprites/rainbow_rings.png.gbapal.lz \
	graphics/battle_anims/sprites/rapid_spin.png.4bpp.lz \
	graphics/battle_anims/sprites/rapid_spin.png.gbapal.lz \
	graphics/battle_anims/sprites/razor_leaf.png.4bpp.lz \
	graphics/battle_anims/sprites/razor_leaf.png.gbapal.lz \
	graphics/battle_anims/sprites/recycle.png.4bpp.lz \
	graphics/battle_anims/sprites/recycle.png.gbapal.lz \
	graphics/battle_anims/sprites/red_ball.png.4bpp.lz \
	graphics/battle_anims/sprites/red_ball.png.gbapal.lz \
	graphics/battle_anims/sprites/red_heart.pal.gbapal.lz \
	graphics/battle_anims/sprites/red_light_wall.pal.gbapal.lz \
	graphics/battle_anims/sprites/red_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/red_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/red_orb_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/red_particles.png.4bpp.lz \
	graphics/battle_anims/sprites/red_particles.png.gbapal.lz \
	graphics/battle_anims/sprites/roots.png.4bpp.lz \
	graphics/battle_anims/sprites/roots.png.gbapal.lz \
	graphics/battle_anims/sprites/round_shadow.png.4bpp.lz \
	graphics/battle_anims/sprites/round_shadow.png.gbapal.lz \
	graphics/battle_anims/sprites/round_white_halo.png.4bpp.lz \
	graphics/battle_anims/sprites/round_white_halo.png.gbapal.lz \
	graphics/battle_anims/sprites/scratch.png.4bpp.lz \
	graphics/battle_anims/sprites/shadow_ball.png.4bpp.lz \
	graphics/battle_anims/sprites/shadow_ball.png.gbapal.lz \
	graphics/battle_anims/sprites/sharp_teeth.png.4bpp.lz \
	graphics/battle_anims/sprites/sharp_teeth.png.gbapal.lz \
	graphics/battle_anims/sprites/shock_3.png.4bpp.lz \
	graphics/battle_anims/sprites/shock_3.png.gbapal.lz \
	graphics/battle_anims/sprites/slam_hit_2.png.4bpp.lz \
	graphics/battle_anims/sprites/slam_hit_2.png.gbapal.lz \
	graphics/battle_anims/sprites/slash.png.4bpp.lz \
	graphics/battle_anims/sprites/slash.png.gbapal.lz \
	graphics/battle_anims/sprites/slash_2.pal.gbapal.lz \
	graphics/battle_anims/sprites/sleep_powder.pal.gbapal.lz \
	graphics/battle_anims/sprites/small_bubbles.png.4bpp.lz \
	graphics/battle_anims/sprites/small_bubbles.png.gbapal.lz \
	graphics/battle_anims/sprites/small_red_eye.png.4bpp.lz \
	graphics/battle_anims/sprites/small_red_eye.png.gbapal.lz \
	graphics/battle_anims/sprites/smellingsalt_effect.png.4bpp.lz \
	graphics/battle_anims/sprites/smellingsalt_effect.png.gbapal.lz \
	graphics/battle_anims/sprites/smokescreen_impact.png.4bpp.lz \
	graphics/battle_anims/sprites/smokescreen_impact.png.gbapal.lz \
	graphics/battle_anims/sprites/snore_z.png.4bpp.lz \
	graphics/battle_anims/sprites/snore_z.png.gbapal.lz \
	graphics/battle_anims/sprites/spark.4bpp.lz \
	graphics/battle_anims/sprites/spark.pal.gbapal.lz \
	graphics/battle_anims/sprites/spark_h.png.4bpp.lz \
	graphics/battle_anims/sprites/sparkle_6.png.4bpp.lz \
	graphics/battle_anims/sprites/sparkle_6.png.gbapal.lz \
	graphics/battle_anims/sprites/speed_dust.png.4bpp.lz \
	graphics/battle_anims/sprites/speed_dust.png.gbapal.lz \
	graphics/battle_anims/sprites/sphere_to_cube.png.4bpp.lz \
	graphics/battle_anims/sprites/sphere_to_cube.png.gbapal.lz \
	graphics/battle_anims/sprites/spider_web.png.4bpp.lz \
	graphics/battle_anims/sprites/spiral.png.4bpp.lz \
	graphics/battle_anims/sprites/spiral.png.gbapal.lz \
	graphics/battle_anims/sprites/splash.png.4bpp.lz \
	graphics/battle_anims/sprites/splash.png.gbapal.lz \
	graphics/battle_anims/sprites/spore.png.4bpp.lz \
	graphics/battle_anims/sprites/spore.png.gbapal.lz \
	graphics/battle_anims/sprites/spotlight.png.4bpp.lz \
	graphics/battle_anims/sprites/string.png.4bpp.lz \
	graphics/battle_anims/sprites/string.png.gbapal.lz \
	graphics/battle_anims/sprites/stun_spore.pal.gbapal.lz \
	graphics/battle_anims/sprites/substitute.png.4bpp.lz \
	graphics/battle_anims/sprites/substitute.png.gbapal.lz \
	graphics/battle_anims/sprites/substitute_back.png.4bpp.lz \
	graphics/battle_anims/sprites/sunlight.png.4bpp.lz \
	graphics/battle_anims/sprites/sunlight.png.gbapal.lz \
	graphics/battle_anims/sprites/sweat_bead.png.4bpp.lz \
	graphics/battle_anims/sprites/sweat_drop.png.4bpp.lz \
	graphics/battle_anims/sprites/sweat_drop.png.gbapal.lz \
	graphics/battle_anims/sprites/swipe.png.4bpp.lz \
	graphics/battle_anims/sprites/swipe.png.gbapal.lz \
	graphics/battle_anims/sprites/tag_hand.png.4bpp.lz \
	graphics/battle_anims/sprites/teal_alert.png.4bpp.lz \
	graphics/battle_anims/sprites/teal_alert.png.gbapal.lz \
	graphics/battle_anims/sprites/tendrils.png.4bpp.lz \
	graphics/battle_anims/sprites/tendrils.png.gbapal.lz \
	graphics/battle_anims/sprites/thin_ring.png.4bpp.lz \
	graphics/battle_anims/sprites/thin_ring.png.gbapal.lz \
	graphics/battle_anims/sprites/thought_bubble.png.4bpp.lz \
	graphics/battle_anims/sprites/thought_bubble.png.gbapal.lz \
	graphics/battle_anims/sprites/torn_metal.png.4bpp.lz \
	graphics/battle_anims/sprites/toxic_bubble.png.4bpp.lz \
	graphics/battle_anims/sprites/tri_attack_triangle.png.4bpp.lz \
	graphics/battle_anims/sprites/tri_attack_triangle.png.gbapal.lz \
	graphics/battle_anims/sprites/void_lines.png.4bpp.lz \
	graphics/battle_anims/sprites/void_lines.png.gbapal.lz \
	graphics/battle_anims/sprites/warm_rock.png.4bpp.lz \
	graphics/battle_anims/sprites/warm_rock.png.gbapal.lz \
	graphics/battle_anims/sprites/water_impact.png.4bpp.lz \
	graphics/battle_anims/sprites/water_impact.png.gbapal.lz \
	graphics/battle_anims/sprites/water_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/weather_ball.png.4bpp.lz \
	graphics/battle_anims/sprites/weather_ball.png.gbapal.lz \
	graphics/battle_anims/sprites/web_thread.png.4bpp.lz \
	graphics/battle_anims/sprites/whip_hit.pal.gbapal.lz \
	graphics/battle_anims/sprites/whirlwind_lines.png.4bpp.lz \
	graphics/battle_anims/sprites/whirlwind_lines.png.gbapal.lz \
	graphics/battle_anims/sprites/white_circle_of_light.pal.gbapal.lz \
	graphics/battle_anims/sprites/white_feather.png.4bpp.lz \
	graphics/battle_anims/sprites/white_feather.png.gbapal.lz \
	graphics/battle_anims/sprites/white_shadow.png.4bpp.lz \
	graphics/battle_anims/sprites/white_shadow.png.gbapal.lz \
	graphics/battle_anims/sprites/wisp_fire.png.4bpp.lz \
	graphics/battle_anims/sprites/wisp_orb.png.4bpp.lz \
	graphics/battle_anims/sprites/wisp_orb.png.gbapal.lz \
	graphics/battle_anims/sprites/x_sign.png.4bpp.lz \
	graphics/battle_anims/sprites/yellow_star.png.4bpp.lz \
	graphics/battle_anims/sprites/yellow_star.png.gbapal.lz \
	graphics/battle_anims/stat_change/accuracy.pal.gbapal.lz \
	graphics/battle_anims/stat_change/attack.pal.gbapal.lz \
	graphics/battle_anims/stat_change/decrease.bin.lz \
	graphics/battle_anims/stat_change/defense.pal.gbapal.lz \
	graphics/battle_anims/stat_change/evasion.pal.gbapal.lz \
	graphics/battle_anims/stat_change/increase.bin.lz \
	graphics/battle_anims/stat_change/multiple.pal.gbapal.lz \
	graphics/battle_anims/stat_change/sp_attack.pal.gbapal.lz \
	graphics/battle_anims/stat_change/sp_defense.pal.gbapal.lz \
	graphics/battle_anims/stat_change/speed.pal.gbapal.lz \
	graphics/battle_anims/stat_change/tiles.png.4bpp.lz \
	graphics/battle_anims/unused/goosuto.bin.lz \
	graphics/battle_anims/unused/goosuto.png.4bpp.lz \
	graphics/battle_anims/unused/goosuto.png.gbapal.lz \
	graphics/battle_anims/unused/lights.bin.lz \
	graphics/battle_anims/unused/lights.png.4bpp.lz \
	graphics/battle_anims/unused/lights.png.gbapal.lz \
	graphics/battle_anims/unused/old_beatup.png.4bpp.lz \
	graphics/battle_anims/unused/old_beatup.png.gbapal.lz \
	graphics/battle_anims/unused/unknown_2.pal.gbapal.lz

JP_BATTLE_ANIM_REMAINING_INTERMEDIATES := graphics/battle_anims/backgrounds/attract.png.4bpp \
	graphics/battle_anims/backgrounds/attract.png.gbapal \
	graphics/battle_anims/backgrounds/aurora.png.4bpp \
	graphics/battle_anims/backgrounds/aurora.png.gbapal \
	graphics/battle_anims/backgrounds/bug.pal.gbapal \
	graphics/battle_anims/backgrounds/cosmic.png.4bpp \
	graphics/battle_anims/backgrounds/cosmic.png.gbapal \
	graphics/battle_anims/backgrounds/dark.png.4bpp \
	graphics/battle_anims/backgrounds/dark.png.gbapal \
	graphics/battle_anims/backgrounds/drill.png.4bpp \
	graphics/battle_anims/backgrounds/drill.png.gbapal \
	graphics/battle_anims/backgrounds/fissure.png.4bpp \
	graphics/battle_anims/backgrounds/fissure.png.gbapal \
	graphics/battle_anims/backgrounds/ghost.png.4bpp \
	graphics/battle_anims/backgrounds/ghost.png.gbapal \
	graphics/battle_anims/backgrounds/guillotine.png.4bpp \
	graphics/battle_anims/backgrounds/guillotine.png.gbapal \
	graphics/battle_anims/backgrounds/highspeed.png.4bpp \
	graphics/battle_anims/backgrounds/highspeed.png.gbapal \
	graphics/battle_anims/backgrounds/ice.png.4bpp \
	graphics/battle_anims/backgrounds/ice.png.gbapal \
	graphics/battle_anims/backgrounds/impact.png.4bpp \
	graphics/battle_anims/backgrounds/impact.png.gbapal \
	graphics/battle_anims/backgrounds/in_air.png.4bpp \
	graphics/battle_anims/backgrounds/in_air.png.gbapal \
	graphics/battle_anims/backgrounds/psychic.png.4bpp \
	graphics/battle_anims/backgrounds/psychic.png.gbapal \
	graphics/battle_anims/backgrounds/sandstorm_brew.png.4bpp \
	graphics/battle_anims/backgrounds/scary_face.png.4bpp \
	graphics/battle_anims/backgrounds/scary_face.png.gbapal \
	graphics/battle_anims/backgrounds/sky.pal.gbapal \
	graphics/battle_anims/backgrounds/solarbeam.pal.gbapal \
	graphics/battle_anims/backgrounds/thunder.png.4bpp \
	graphics/battle_anims/backgrounds/thunder.png.gbapal \
	graphics/battle_anims/backgrounds/water.png.4bpp \
	graphics/battle_anims/backgrounds/water.png.gbapal \
	graphics/battle_anims/backgrounds/water_muddy.pal.gbapal \
	graphics/battle_anims/masks/cure_bubbles.png.4bpp \
	graphics/battle_anims/masks/cure_bubbles.png.gbapal \
	graphics/battle_anims/masks/curse.png.4bpp \
	graphics/battle_anims/masks/light_beam.png.4bpp \
	graphics/battle_anims/masks/light_beam.png.gbapal \
	graphics/battle_anims/masks/metal_shine.png.4bpp \
	graphics/battle_anims/masks/metal_shine.png.gbapal \
	graphics/battle_anims/masks/unused_level_up.png_num_tiles_14__Wnum_tiles.4bpp \
	graphics/battle_anims/sprites/air_wave_2.png.4bpp \
	graphics/battle_anims/sprites/air_wave_2.png.gbapal \
	graphics/battle_anims/sprites/angel.png.4bpp \
	graphics/battle_anims/sprites/angel.png.gbapal \
	graphics/battle_anims/sprites/anger.png.4bpp \
	graphics/battle_anims/sprites/anger.png.gbapal \
	graphics/battle_anims/sprites/bell.png.4bpp \
	graphics/battle_anims/sprites/bell.png.gbapal \
	graphics/battle_anims/sprites/bird.png.4bpp \
	graphics/battle_anims/sprites/bird.png.gbapal \
	graphics/battle_anims/sprites/black_ball_2.png.4bpp \
	graphics/battle_anims/sprites/black_ball_2.png.gbapal \
	graphics/battle_anims/sprites/blue_light_wall.pal.gbapal \
	graphics/battle_anims/sprites/blue_orb.pal.gbapal \
	graphics/battle_anims/sprites/blue_ring.pal.gbapal \
	graphics/battle_anims/sprites/blue_ring_2.pal.gbapal \
	graphics/battle_anims/sprites/bluegreen_orb.png.4bpp \
	graphics/battle_anims/sprites/bluegreen_orb.png.gbapal \
	graphics/battle_anims/sprites/breaking_egg.png.4bpp \
	graphics/battle_anims/sprites/breaking_egg.png.gbapal \
	graphics/battle_anims/sprites/brown_orb.pal.gbapal \
	graphics/battle_anims/sprites/circle_impact.png.4bpp \
	graphics/battle_anims/sprites/circle_impact.png.gbapal \
	graphics/battle_anims/sprites/circle_of_light.png.4bpp \
	graphics/battle_anims/sprites/clamp.png.4bpp \
	graphics/battle_anims/sprites/confetti.png.4bpp \
	graphics/battle_anims/sprites/confetti.png.gbapal \
	graphics/battle_anims/sprites/conversion.png.4bpp \
	graphics/battle_anims/sprites/conversion.png.gbapal \
	graphics/battle_anims/sprites/cross_impact.png.4bpp \
	graphics/battle_anims/sprites/cross_impact.png.gbapal \
	graphics/battle_anims/sprites/cut.png.4bpp \
	graphics/battle_anims/sprites/devil.png.4bpp \
	graphics/battle_anims/sprites/devil.png.gbapal \
	graphics/battle_anims/sprites/dirt_mound.png.4bpp \
	graphics/battle_anims/sprites/dirt_mound.png.gbapal \
	graphics/battle_anims/sprites/eclipsing_orb.png.4bpp \
	graphics/battle_anims/sprites/eclipsing_orb.png.gbapal \
	graphics/battle_anims/sprites/electric_orbs.png.4bpp \
	graphics/battle_anims/sprites/electric_orbs.png.gbapal \
	graphics/battle_anims/sprites/electricity.png.4bpp \
	graphics/battle_anims/sprites/explosion.png.4bpp \
	graphics/battle_anims/sprites/explosion.png.gbapal \
	graphics/battle_anims/sprites/eye.png.4bpp \
	graphics/battle_anims/sprites/eye.png.gbapal \
	graphics/battle_anims/sprites/eye_sparkle.png.4bpp \
	graphics/battle_anims/sprites/eye_sparkle.png.gbapal \
	graphics/battle_anims/sprites/fang_attack.png.4bpp \
	graphics/battle_anims/sprites/fang_attack.png.gbapal \
	graphics/battle_anims/sprites/finger.png.4bpp \
	graphics/battle_anims/sprites/finger.png.gbapal \
	graphics/battle_anims/sprites/finger_2.png.4bpp \
	graphics/battle_anims/sprites/flat_rock.png.4bpp \
	graphics/battle_anims/sprites/flat_rock.png.gbapal \
	graphics/battle_anims/sprites/flower.4bpp \
	graphics/battle_anims/sprites/flower.pal.gbapal \
	graphics/battle_anims/sprites/flower_0.png.4bpp \
	graphics/battle_anims/sprites/flower_1.png.4bpp \
	graphics/battle_anims/sprites/flying_dirt.png.4bpp \
	graphics/battle_anims/sprites/flying_dirt.png.gbapal \
	graphics/battle_anims/sprites/focus_energy.png.4bpp \
	graphics/battle_anims/sprites/focus_energy.png.gbapal \
	graphics/battle_anims/sprites/gem_1.png.4bpp \
	graphics/battle_anims/sprites/gem_1.png.gbapal \
	graphics/battle_anims/sprites/gem_2.png.4bpp \
	graphics/battle_anims/sprites/gem_3.png.4bpp \
	graphics/battle_anims/sprites/ghostly_spirit.png.4bpp \
	graphics/battle_anims/sprites/ghostly_spirit.png.gbapal \
	graphics/battle_anims/sprites/glowy_blue_orb.pal.gbapal \
	graphics/battle_anims/sprites/glowy_green_orb.pal.gbapal \
	graphics/battle_anims/sprites/glowy_red_orb.png.4bpp \
	graphics/battle_anims/sprites/glowy_red_orb.png.gbapal \
	graphics/battle_anims/sprites/gold_ring.png.4bpp \
	graphics/battle_anims/sprites/gold_ring.png.gbapal \
	graphics/battle_anims/sprites/gold_stars.png.4bpp \
	graphics/battle_anims/sprites/gold_stars.png.gbapal \
	graphics/battle_anims/sprites/gray_light_wall.pal.gbapal \
	graphics/battle_anims/sprites/gray_orb.png.4bpp \
	graphics/battle_anims/sprites/gray_orb.png.gbapal \
	graphics/battle_anims/sprites/green_light_wall.png.4bpp \
	graphics/battle_anims/sprites/green_light_wall.png.gbapal \
	graphics/battle_anims/sprites/green_sparkle.png.4bpp \
	graphics/battle_anims/sprites/green_sparkle.png.gbapal \
	graphics/battle_anims/sprites/green_spike.png.4bpp \
	graphics/battle_anims/sprites/green_spike.png.gbapal \
	graphics/battle_anims/sprites/green_star.png.4bpp \
	graphics/battle_anims/sprites/green_star.png.gbapal \
	graphics/battle_anims/sprites/guard_ring.png.4bpp \
	graphics/battle_anims/sprites/guard_ring.png.gbapal \
	graphics/battle_anims/sprites/hail.png.4bpp \
	graphics/battle_anims/sprites/hail.png.gbapal \
	graphics/battle_anims/sprites/hands_and_feet.png.4bpp \
	graphics/battle_anims/sprites/hands_and_feet.png.gbapal \
	graphics/battle_anims/sprites/hollow_orb.png.4bpp \
	graphics/battle_anims/sprites/hollow_orb.png.gbapal \
	graphics/battle_anims/sprites/horn_hit_2.png.4bpp \
	graphics/battle_anims/sprites/horn_hit_2.png.gbapal \
	graphics/battle_anims/sprites/ice_crystals.4bpp \
	graphics/battle_anims/sprites/ice_crystals.pal.gbapal \
	graphics/battle_anims/sprites/ice_crystals_0.png.4bpp \
	graphics/battle_anims/sprites/ice_crystals_1.png.4bpp \
	graphics/battle_anims/sprites/ice_crystals_2.png.4bpp \
	graphics/battle_anims/sprites/ice_crystals_3.png.4bpp \
	graphics/battle_anims/sprites/ice_crystals_4.png.4bpp \
	graphics/battle_anims/sprites/ice_spikes.png.4bpp \
	graphics/battle_anims/sprites/icicle_spear.png.4bpp \
	graphics/battle_anims/sprites/icicle_spear.png.gbapal \
	graphics/battle_anims/sprites/impact.png.4bpp \
	graphics/battle_anims/sprites/impact.png.gbapal \
	graphics/battle_anims/sprites/item_bag.png.4bpp \
	graphics/battle_anims/sprites/item_bag.png.gbapal \
	graphics/battle_anims/sprites/jagged_music_note.png.4bpp \
	graphics/battle_anims/sprites/jagged_music_note.png.gbapal \
	graphics/battle_anims/sprites/large_fresh_egg.png.4bpp \
	graphics/battle_anims/sprites/large_fresh_egg.png.gbapal \
	graphics/battle_anims/sprites/letter_z.png.4bpp \
	graphics/battle_anims/sprites/letter_z.png.gbapal \
	graphics/battle_anims/sprites/lick.png.4bpp \
	graphics/battle_anims/sprites/lick.png.gbapal \
	graphics/battle_anims/sprites/lightbulb.png.4bpp \
	graphics/battle_anims/sprites/lightbulb.png.gbapal \
	graphics/battle_anims/sprites/lock_on.png.4bpp \
	graphics/battle_anims/sprites/lock_on.png.gbapal \
	graphics/battle_anims/sprites/magenta_heart.png.4bpp \
	graphics/battle_anims/sprites/magenta_heart.png.gbapal \
	graphics/battle_anims/sprites/magnifying_glass.png.4bpp \
	graphics/battle_anims/sprites/magnifying_glass.png.gbapal \
	graphics/battle_anims/sprites/metal_sound_waves.png.4bpp \
	graphics/battle_anims/sprites/metal_sound_waves.png.gbapal \
	graphics/battle_anims/sprites/meteor.png.4bpp \
	graphics/battle_anims/sprites/meteor.png.gbapal \
	graphics/battle_anims/sprites/milk_bottle.png.4bpp \
	graphics/battle_anims/sprites/milk_bottle.png.gbapal \
	graphics/battle_anims/sprites/mist_cloud.png.4bpp \
	graphics/battle_anims/sprites/mist_cloud.png.gbapal \
	graphics/battle_anims/sprites/moon.png.4bpp \
	graphics/battle_anims/sprites/moon.png.gbapal \
	graphics/battle_anims/sprites/movement_waves.png.4bpp \
	graphics/battle_anims/sprites/movement_waves.png.gbapal \
	graphics/battle_anims/sprites/mud_sand.4bpp \
	graphics/battle_anims/sprites/mud_sand.pal.gbapal \
	graphics/battle_anims/sprites/mud_sand_0.png.4bpp \
	graphics/battle_anims/sprites/mud_sand_1.png.4bpp \
	graphics/battle_anims/sprites/music_notes_2.pal.gbapal \
	graphics/battle_anims/sprites/music_notes_2.png.4bpp \
	graphics/battle_anims/sprites/nail.png.4bpp \
	graphics/battle_anims/sprites/nail.png.gbapal \
	graphics/battle_anims/sprites/noise_line.png.4bpp \
	graphics/battle_anims/sprites/opening_eye.png.4bpp \
	graphics/battle_anims/sprites/opening_eye.png.gbapal \
	graphics/battle_anims/sprites/orange_light_wall.pal.gbapal \
	graphics/battle_anims/sprites/orbs.png.4bpp \
	graphics/battle_anims/sprites/orbs.png.gbapal \
	graphics/battle_anims/sprites/pain_split.png.4bpp \
	graphics/battle_anims/sprites/pain_split.png.gbapal \
	graphics/battle_anims/sprites/particles.png.4bpp \
	graphics/battle_anims/sprites/paw_print.png.4bpp \
	graphics/battle_anims/sprites/paw_print.png.gbapal \
	graphics/battle_anims/sprites/pencil.png.4bpp \
	graphics/battle_anims/sprites/pencil.png.gbapal \
	graphics/battle_anims/sprites/pink_cloud.png.4bpp \
	graphics/battle_anims/sprites/pink_cloud.png.gbapal \
	graphics/battle_anims/sprites/pink_heart.pal.gbapal \
	graphics/battle_anims/sprites/pink_petal.png.4bpp \
	graphics/battle_anims/sprites/pink_petal.png.gbapal \
	graphics/battle_anims/sprites/poison_bubble.png.4bpp \
	graphics/battle_anims/sprites/poison_bubble.png.gbapal \
	graphics/battle_anims/sprites/pokeball.png.4bpp \
	graphics/battle_anims/sprites/pokeball.png.gbapal \
	graphics/battle_anims/sprites/pokeblock.png.4bpp \
	graphics/battle_anims/sprites/pokeblock.png.gbapal \
	graphics/battle_anims/sprites/protect.png.4bpp \
	graphics/battle_anims/sprites/protect.png.gbapal \
	graphics/battle_anims/sprites/punch_impact.png.4bpp \
	graphics/battle_anims/sprites/punch_impact.png.gbapal \
	graphics/battle_anims/sprites/purple_flame.png.4bpp \
	graphics/battle_anims/sprites/purple_flame.png.gbapal \
	graphics/battle_anims/sprites/purple_gas_cloud.pal.gbapal \
	graphics/battle_anims/sprites/purple_hand_outline.png.4bpp \
	graphics/battle_anims/sprites/purple_hand_outline.png.gbapal \
	graphics/battle_anims/sprites/purple_ring.pal.gbapal \
	graphics/battle_anims/sprites/purple_scratch.png.4bpp \
	graphics/battle_anims/sprites/purple_scratch.png.gbapal \
	graphics/battle_anims/sprites/purple_swipe.png.4bpp \
	graphics/battle_anims/sprites/rainbow_rings.png.4bpp \
	graphics/battle_anims/sprites/rainbow_rings.png.gbapal \
	graphics/battle_anims/sprites/rapid_spin.png.4bpp \
	graphics/battle_anims/sprites/rapid_spin.png.gbapal \
	graphics/battle_anims/sprites/razor_leaf.png.4bpp \
	graphics/battle_anims/sprites/razor_leaf.png.gbapal \
	graphics/battle_anims/sprites/recycle.png.4bpp \
	graphics/battle_anims/sprites/recycle.png.gbapal \
	graphics/battle_anims/sprites/red_ball.png.4bpp \
	graphics/battle_anims/sprites/red_ball.png.gbapal \
	graphics/battle_anims/sprites/red_heart.pal.gbapal \
	graphics/battle_anims/sprites/red_light_wall.pal.gbapal \
	graphics/battle_anims/sprites/red_orb.png.4bpp \
	graphics/battle_anims/sprites/red_orb.png.gbapal \
	graphics/battle_anims/sprites/red_orb_2.pal.gbapal \
	graphics/battle_anims/sprites/red_particles.png.4bpp \
	graphics/battle_anims/sprites/red_particles.png.gbapal \
	graphics/battle_anims/sprites/roots.png.4bpp \
	graphics/battle_anims/sprites/roots.png.gbapal \
	graphics/battle_anims/sprites/round_shadow.png.4bpp \
	graphics/battle_anims/sprites/round_shadow.png.gbapal \
	graphics/battle_anims/sprites/round_white_halo.png.4bpp \
	graphics/battle_anims/sprites/round_white_halo.png.gbapal \
	graphics/battle_anims/sprites/scratch.png.4bpp \
	graphics/battle_anims/sprites/shadow_ball.png.4bpp \
	graphics/battle_anims/sprites/shadow_ball.png.gbapal \
	graphics/battle_anims/sprites/sharp_teeth.png.4bpp \
	graphics/battle_anims/sprites/sharp_teeth.png.gbapal \
	graphics/battle_anims/sprites/shock_3.png.4bpp \
	graphics/battle_anims/sprites/shock_3.png.gbapal \
	graphics/battle_anims/sprites/slam_hit_2.png.4bpp \
	graphics/battle_anims/sprites/slam_hit_2.png.gbapal \
	graphics/battle_anims/sprites/slash.png.4bpp \
	graphics/battle_anims/sprites/slash.png.gbapal \
	graphics/battle_anims/sprites/slash_2.pal.gbapal \
	graphics/battle_anims/sprites/sleep_powder.pal.gbapal \
	graphics/battle_anims/sprites/small_bubbles.png.4bpp \
	graphics/battle_anims/sprites/small_bubbles.png.gbapal \
	graphics/battle_anims/sprites/small_red_eye.png.4bpp \
	graphics/battle_anims/sprites/small_red_eye.png.gbapal \
	graphics/battle_anims/sprites/smellingsalt_effect.png.4bpp \
	graphics/battle_anims/sprites/smellingsalt_effect.png.gbapal \
	graphics/battle_anims/sprites/smokescreen_impact.png.4bpp \
	graphics/battle_anims/sprites/smokescreen_impact.png.gbapal \
	graphics/battle_anims/sprites/snore_z.png.4bpp \
	graphics/battle_anims/sprites/snore_z.png.gbapal \
	graphics/battle_anims/sprites/spark.4bpp \
	graphics/battle_anims/sprites/spark.pal.gbapal \
	graphics/battle_anims/sprites/spark_0.png.4bpp \
	graphics/battle_anims/sprites/spark_1.png.4bpp \
	graphics/battle_anims/sprites/spark_h.png.4bpp \
	graphics/battle_anims/sprites/sparkle_6.png.4bpp \
	graphics/battle_anims/sprites/sparkle_6.png.gbapal \
	graphics/battle_anims/sprites/speed_dust.png.4bpp \
	graphics/battle_anims/sprites/speed_dust.png.gbapal \
	graphics/battle_anims/sprites/sphere_to_cube.png.4bpp \
	graphics/battle_anims/sprites/sphere_to_cube.png.gbapal \
	graphics/battle_anims/sprites/spider_web.png.4bpp \
	graphics/battle_anims/sprites/spiral.png.4bpp \
	graphics/battle_anims/sprites/spiral.png.gbapal \
	graphics/battle_anims/sprites/splash.png.4bpp \
	graphics/battle_anims/sprites/splash.png.gbapal \
	graphics/battle_anims/sprites/spore.png.4bpp \
	graphics/battle_anims/sprites/spore.png.gbapal \
	graphics/battle_anims/sprites/spotlight.png.4bpp \
	graphics/battle_anims/sprites/string.png.4bpp \
	graphics/battle_anims/sprites/string.png.gbapal \
	graphics/battle_anims/sprites/stun_spore.pal.gbapal \
	graphics/battle_anims/sprites/substitute.png.4bpp \
	graphics/battle_anims/sprites/substitute.png.gbapal \
	graphics/battle_anims/sprites/substitute_back.png.4bpp \
	graphics/battle_anims/sprites/sunlight.png.4bpp \
	graphics/battle_anims/sprites/sunlight.png.gbapal \
	graphics/battle_anims/sprites/sweat_bead.png.4bpp \
	graphics/battle_anims/sprites/sweat_drop.png.4bpp \
	graphics/battle_anims/sprites/sweat_drop.png.gbapal \
	graphics/battle_anims/sprites/swipe.png.4bpp \
	graphics/battle_anims/sprites/swipe.png.gbapal \
	graphics/battle_anims/sprites/tag_hand.png.4bpp \
	graphics/battle_anims/sprites/teal_alert.png.4bpp \
	graphics/battle_anims/sprites/teal_alert.png.gbapal \
	graphics/battle_anims/sprites/tendrils.png.4bpp \
	graphics/battle_anims/sprites/tendrils.png.gbapal \
	graphics/battle_anims/sprites/thin_ring.png.4bpp \
	graphics/battle_anims/sprites/thin_ring.png.gbapal \
	graphics/battle_anims/sprites/thought_bubble.png.4bpp \
	graphics/battle_anims/sprites/thought_bubble.png.gbapal \
	graphics/battle_anims/sprites/torn_metal.png.4bpp \
	graphics/battle_anims/sprites/toxic_bubble.png.4bpp \
	graphics/battle_anims/sprites/tri_attack_triangle.png.4bpp \
	graphics/battle_anims/sprites/tri_attack_triangle.png.gbapal \
	graphics/battle_anims/sprites/void_lines.png.4bpp \
	graphics/battle_anims/sprites/void_lines.png.gbapal \
	graphics/battle_anims/sprites/warm_rock.png.4bpp \
	graphics/battle_anims/sprites/warm_rock.png.gbapal \
	graphics/battle_anims/sprites/water_impact.png.4bpp \
	graphics/battle_anims/sprites/water_impact.png.gbapal \
	graphics/battle_anims/sprites/water_orb.png.4bpp \
	graphics/battle_anims/sprites/weather_ball.png.4bpp \
	graphics/battle_anims/sprites/weather_ball.png.gbapal \
	graphics/battle_anims/sprites/web_thread.png.4bpp \
	graphics/battle_anims/sprites/whip_hit.pal.gbapal \
	graphics/battle_anims/sprites/whirlwind_lines.png.4bpp \
	graphics/battle_anims/sprites/whirlwind_lines.png.gbapal \
	graphics/battle_anims/sprites/white_circle_of_light.pal.gbapal \
	graphics/battle_anims/sprites/white_feather.png.4bpp \
	graphics/battle_anims/sprites/white_feather.png.gbapal \
	graphics/battle_anims/sprites/white_shadow.png.4bpp \
	graphics/battle_anims/sprites/white_shadow.png.gbapal \
	graphics/battle_anims/sprites/wisp_fire.png.4bpp \
	graphics/battle_anims/sprites/wisp_orb.png.4bpp \
	graphics/battle_anims/sprites/wisp_orb.png.gbapal \
	graphics/battle_anims/sprites/x_sign.png.4bpp \
	graphics/battle_anims/sprites/yellow_star.png.4bpp \
	graphics/battle_anims/sprites/yellow_star.png.gbapal \
	graphics/battle_anims/stat_change/accuracy.pal.gbapal \
	graphics/battle_anims/stat_change/attack.pal.gbapal \
	graphics/battle_anims/stat_change/defense.pal.gbapal \
	graphics/battle_anims/stat_change/evasion.pal.gbapal \
	graphics/battle_anims/stat_change/multiple.pal.gbapal \
	graphics/battle_anims/stat_change/sp_attack.pal.gbapal \
	graphics/battle_anims/stat_change/sp_defense.pal.gbapal \
	graphics/battle_anims/stat_change/speed.pal.gbapal \
	graphics/battle_anims/stat_change/tiles.png.4bpp \
	graphics/battle_anims/unused/goosuto.png.4bpp \
	graphics/battle_anims/unused/goosuto.png.gbapal \
	graphics/battle_anims/unused/lights.png.4bpp \
	graphics/battle_anims/unused/lights.png.gbapal \
	graphics/battle_anims/unused/old_beatup.png.4bpp \
	graphics/battle_anims/unused/old_beatup.png.gbapal \
	graphics/battle_anims/unused/unknown_2.pal.gbapal

$(filter %.png.4bpp,$(JP_BATTLE_ANIM_REMAINING_INTERMEDIATES)): %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

$(filter %.png.gbapal,$(JP_BATTLE_ANIM_REMAINING_INTERMEDIATES)): %.png.gbapal: %.png Makefile | tools
	$(GFX) $< $@

$(filter %.pal.gbapal,$(JP_BATTLE_ANIM_REMAINING_INTERMEDIATES)): %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

graphics/battle_anims/masks/unused_level_up.png_num_tiles_14__Wnum_tiles.4bpp: graphics/battle_anims/masks/unused_level_up.png Makefile | tools
	$(GFX) $< $@ -num_tiles 14 -Wnum_tiles

graphics/battle_anims/sprites/ice_crystals.4bpp: graphics/battle_anims/sprites/ice_crystals_0.png.4bpp graphics/battle_anims/sprites/ice_crystals_1.png.4bpp graphics/battle_anims/sprites/ice_crystals_2.png.4bpp graphics/battle_anims/sprites/ice_crystals_3.png.4bpp graphics/battle_anims/sprites/ice_crystals_4.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

graphics/battle_anims/sprites/mud_sand.4bpp: graphics/battle_anims/sprites/mud_sand_0.png.4bpp graphics/battle_anims/sprites/mud_sand_1.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

graphics/battle_anims/sprites/flower.4bpp: graphics/battle_anims/sprites/flower_0.png.4bpp graphics/battle_anims/sprites/flower_1.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

graphics/battle_anims/sprites/spark.4bpp: graphics/battle_anims/sprites/spark_0.png.4bpp graphics/battle_anims/sprites/spark_1.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

$(JP_BATTLE_ANIM_REMAINING_ASSETS): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_BATTLE_ANIM_REMAINING_ASSETS)

JP_CONTEST_ASSETS := graphics/contest/applause.png.4bpp.lz \
	graphics/contest/applause_meter.png.4bpp \
	graphics/contest/audience.bin.lz \
	graphics/contest/audience.png.4bpp.lz \
	graphics/contest/curtain.bin.lz \
	graphics/contest/faces.png.4bpp.lz \
	graphics/contest/interface.bin.lz \
	graphics/contest/interface.png.4bpp.lz \
	graphics/contest/interface.png.gbapal.lz \
	graphics/contest/japanese/audience.bin.lz \
	graphics/contest/japanese/bg.bin.lz \
	graphics/contest/japanese/composite_1.4bpp.lz \
	graphics/contest/japanese/composite_2.4bpp.lz \
	graphics/contest/japanese/interface.bin.lz \
	graphics/contest/japanese/palette.pal.gbapal.lz \
	graphics/contest/japanese/voltage.png.gbapal.lz \
	graphics/contest/japanese/voltage.png_num_tiles_36__Wnum_tiles.4bpp.lz \
	graphics/contest/japanese/windows.bin.lz \
	graphics/contest/judge.png.4bpp.lz \
	graphics/contest/judge.png.gbapal.lz \
	graphics/contest/judge_symbols.png.4bpp.lz \
	graphics/contest/judge_symbols.png.gbapal.lz \
	graphics/contest/nextturn.png.4bpp.lz \
	graphics/contest/nextturn.png.gbapal \
	graphics/contest/nextturn_numbers.png.4bpp \
	graphics/contest/nextturn_random.png.4bpp \
	graphics/contest/results_screen/bg.bin.lz \
	graphics/contest/results_screen/interface.bin.lz \
	graphics/contest/results_screen/tiles.png.4bpp.lz \
	graphics/contest/results_screen/tiles.png.gbapal.lz \
	graphics/contest/results_screen/winner_banner.bin.lz \
	graphics/contest/slider_heart.png.4bpp

JP_CONTEST_INTERMEDIATES := graphics/contest/applause.png.4bpp \
	graphics/contest/audience.png.4bpp \
	graphics/contest/faces.png.4bpp \
	graphics/contest/interface.png.4bpp \
	graphics/contest/interface.png.gbapal \
	graphics/contest/japanese/audience.png.4bpp \
	graphics/contest/japanese/composite_1.4bpp \
	graphics/contest/japanese/composite_2.4bpp \
	graphics/contest/japanese/floor.png.4bpp \
	graphics/contest/japanese/frame_1.png.4bpp \
	graphics/contest/japanese/frame_2.png.4bpp \
	graphics/contest/japanese/interface.png.4bpp \
	graphics/contest/japanese/letters.png.4bpp \
	graphics/contest/japanese/meter.png.4bpp \
	graphics/contest/japanese/numbers.png.4bpp \
	graphics/contest/japanese/palette.pal.gbapal \
	graphics/contest/japanese/symbols.png.4bpp \
	graphics/contest/japanese/voltage.png.gbapal \
	graphics/contest/japanese/voltage.png_num_tiles_36__Wnum_tiles.4bpp \
	graphics/contest/judge.png.4bpp \
	graphics/contest/judge.png.gbapal \
	graphics/contest/judge_symbols.png.4bpp \
	graphics/contest/judge_symbols.png.gbapal \
	graphics/contest/nextturn.png.4bpp \
	graphics/contest/results_screen/tiles.png.4bpp \
	graphics/contest/results_screen/tiles.png.gbapal

graphics/contest/applause.png.4bpp graphics/contest/applause_meter.png.4bpp graphics/contest/audience.png.4bpp graphics/contest/faces.png.4bpp graphics/contest/interface.png.4bpp graphics/contest/japanese/audience.png.4bpp graphics/contest/japanese/floor.png.4bpp graphics/contest/japanese/frame_1.png.4bpp graphics/contest/japanese/frame_2.png.4bpp graphics/contest/japanese/interface.png.4bpp graphics/contest/japanese/letters.png.4bpp graphics/contest/japanese/meter.png.4bpp graphics/contest/japanese/numbers.png.4bpp graphics/contest/japanese/symbols.png.4bpp graphics/contest/judge.png.4bpp graphics/contest/judge_symbols.png.4bpp graphics/contest/nextturn.png.4bpp graphics/contest/nextturn_numbers.png.4bpp graphics/contest/nextturn_random.png.4bpp graphics/contest/results_screen/tiles.png.4bpp graphics/contest/slider_heart.png.4bpp: %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/contest/interface.png.gbapal graphics/contest/japanese/voltage.png.gbapal graphics/contest/judge.png.gbapal graphics/contest/judge_symbols.png.gbapal graphics/contest/nextturn.png.gbapal graphics/contest/results_screen/tiles.png.gbapal: %.png.gbapal: %.png Makefile | tools
	$(GFX) $< $@

graphics/contest/japanese/palette.pal.gbapal: %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

graphics/contest/japanese/voltage.png_num_tiles_36__Wnum_tiles.4bpp: graphics/contest/japanese/voltage.png Makefile | tools
	$(GFX) $< $@ -num_tiles 36 -Wnum_tiles

graphics/contest/japanese/composite_1.4bpp: graphics/contest/japanese/frame_1.png.4bpp graphics/contest/japanese/floor.png.4bpp graphics/contest/japanese/frame_2.png.4bpp graphics/contest/japanese/symbols.png.4bpp graphics/contest/japanese/meter.png.4bpp graphics/contest/japanese/letters.png.4bpp graphics/contest/japanese/numbers.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

graphics/contest/japanese/composite_2.4bpp: graphics/contest/japanese/interface.png.4bpp graphics/contest/japanese/audience.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

$(filter %.lz,$(JP_CONTEST_ASSETS)): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_CONTEST_ASSETS)

JP_CONTEST_RESULTS_ASSETS := graphics/contest/results_screen/text_window.pal.gbapal graphics/contest/results_screen/text_window.png.4bpp graphics/interface/blank.pal.gbapal

graphics/contest/results_screen/text_window.png.4bpp: %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/contest/results_screen/text_window.pal.gbapal graphics/interface/blank.pal.gbapal: %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/contest_util.o: src/contest_util.c charmap.txt include/graphics.h include/sprite.h include/bg.h include/window.h include/util.h $(JP_CONTEST_RESULTS_ASSETS)
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/contest_util.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/contest_util.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/contest_util.gen.s

JP_ITEM_ICON_ASSETS := graphics/items/icon_palettes/acro_bike.pal.gbapal.lz \
	graphics/items/icon_palettes/aguav_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/amulet_coin.pal.gbapal.lz \
	graphics/items/icon_palettes/antidote.pal.gbapal.lz \
	graphics/items/icon_palettes/apicot_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/aspear_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/aurora_ticket.pal.gbapal.lz \
	graphics/items/icon_palettes/awakening.pal.gbapal.lz \
	graphics/items/icon_palettes/bead_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/belue_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/berry_juice.pal.gbapal.lz \
	graphics/items/icon_palettes/berry_pouch.pal.gbapal.lz \
	graphics/items/icon_palettes/bicycle.pal.gbapal.lz \
	graphics/items/icon_palettes/bike_voucher.pal.gbapal.lz \
	graphics/items/icon_palettes/black_flute.pal.gbapal.lz \
	graphics/items/icon_palettes/black_type_enhancing_item.pal.gbapal.lz \
	graphics/items/icon_palettes/blue_flute.pal.gbapal.lz \
	graphics/items/icon_palettes/blue_orb.pal.gbapal.lz \
	graphics/items/icon_palettes/blue_scarf.pal.gbapal.lz \
	graphics/items/icon_palettes/blue_shard.pal.gbapal.lz \
	graphics/items/icon_palettes/bluk_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/bright_powder.pal.gbapal.lz \
	graphics/items/icon_palettes/burn_heal.pal.gbapal.lz \
	graphics/items/icon_palettes/calcium.pal.gbapal.lz \
	graphics/items/icon_palettes/carbos.pal.gbapal.lz \
	graphics/items/icon_palettes/card_key.pal.gbapal.lz \
	graphics/items/icon_palettes/charcoal.pal.gbapal.lz \
	graphics/items/icon_palettes/cheri_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/chesto_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/choice_band.pal.gbapal.lz \
	graphics/items/icon_palettes/cleanse_tag.pal.gbapal.lz \
	graphics/items/icon_palettes/coin_case.pal.gbapal.lz \
	graphics/items/icon_palettes/contest_pass.pal.gbapal.lz \
	graphics/items/icon_palettes/cornn_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/dark_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/deep_sea_scale.pal.gbapal.lz \
	graphics/items/icon_palettes/deep_sea_tooth.pal.gbapal.lz \
	graphics/items/icon_palettes/devon_goods.pal.gbapal.lz \
	graphics/items/icon_palettes/devon_scope.pal.gbapal.lz \
	graphics/items/icon_palettes/dire_hit.pal.gbapal.lz \
	graphics/items/icon_palettes/dive_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/dragon_fang.pal.gbapal.lz \
	graphics/items/icon_palettes/dragon_scale.pal.gbapal.lz \
	graphics/items/icon_palettes/dragon_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/dream_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/durin_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/electric_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/elixir.pal.gbapal.lz \
	graphics/items/icon_palettes/energy_powder.pal.gbapal.lz \
	graphics/items/icon_palettes/energy_root.pal.gbapal.lz \
	graphics/items/icon_palettes/enigma_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/eon_ticket.pal.gbapal.lz \
	graphics/items/icon_palettes/escape_rope.pal.gbapal.lz \
	graphics/items/icon_palettes/ether.pal.gbapal.lz \
	graphics/items/icon_palettes/everstone.pal.gbapal.lz \
	graphics/items/icon_palettes/exp_share.pal.gbapal.lz \
	graphics/items/icon_palettes/fab_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/fame_checker.pal.gbapal.lz \
	graphics/items/icon_palettes/fighting_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/figy_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/fire_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/fire_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/fluffy_tail.pal.gbapal.lz \
	graphics/items/icon_palettes/flying_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/focus_band.pal.gbapal.lz \
	graphics/items/icon_palettes/fresh_water.pal.gbapal.lz \
	graphics/items/icon_palettes/full_heal.pal.gbapal.lz \
	graphics/items/icon_palettes/full_restore.pal.gbapal.lz \
	graphics/items/icon_palettes/ganlon_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/ghost_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/glitter_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/go_goggles.pal.gbapal.lz \
	graphics/items/icon_palettes/gold_teeth.pal.gbapal.lz \
	graphics/items/icon_palettes/good_rod.pal.gbapal.lz \
	graphics/items/icon_palettes/grass_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/great_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/green_scarf.pal.gbapal.lz \
	graphics/items/icon_palettes/green_shard.pal.gbapal.lz \
	graphics/items/icon_palettes/grepa_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/ground_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/guard_spec.pal.gbapal.lz \
	graphics/items/icon_palettes/harbor_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/hard_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/heal_powder.pal.gbapal.lz \
	graphics/items/icon_palettes/heart_scale.pal.gbapal.lz \
	graphics/items/icon_palettes/hoenn_fossil.pal.gbapal.lz \
	graphics/items/icon_palettes/hondew_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/hp_up.pal.gbapal.lz \
	graphics/items/icon_palettes/hyper_potion.pal.gbapal.lz \
	graphics/items/icon_palettes/iapapa_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/ice_heal.pal.gbapal.lz \
	graphics/items/icon_palettes/ice_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/iron.pal.gbapal.lz \
	graphics/items/icon_palettes/itemfinder.pal.gbapal.lz \
	graphics/items/icon_palettes/kanto_fossil.pal.gbapal.lz \
	graphics/items/icon_palettes/kelpsy_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/key.pal.gbapal.lz \
	graphics/items/icon_palettes/kings_rock.pal.gbapal.lz \
	graphics/items/icon_palettes/lansat_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/lava_cookie_and_letter.pal.gbapal.lz \
	graphics/items/icon_palettes/lax_incense.pal.gbapal.lz \
	graphics/items/icon_palettes/leaf_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/leftovers.pal.gbapal.lz \
	graphics/items/icon_palettes/lemonade.pal.gbapal.lz \
	graphics/items/icon_palettes/leppa_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/liechi_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/light_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/lucky_egg.pal.gbapal.lz \
	graphics/items/icon_palettes/lucky_punch.pal.gbapal.lz \
	graphics/items/icon_palettes/lum_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/luxury_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/mach_bike.pal.gbapal.lz \
	graphics/items/icon_palettes/macho_brace.pal.gbapal.lz \
	graphics/items/icon_palettes/magma_emblem.pal.gbapal.lz \
	graphics/items/icon_palettes/magnet.pal.gbapal.lz \
	graphics/items/icon_palettes/mago_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/magost_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/master_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/max_elixir.pal.gbapal.lz \
	graphics/items/icon_palettes/max_ether.pal.gbapal.lz \
	graphics/items/icon_palettes/max_potion.pal.gbapal.lz \
	graphics/items/icon_palettes/max_repel.pal.gbapal.lz \
	graphics/items/icon_palettes/mech_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/mental_herb.pal.gbapal.lz \
	graphics/items/icon_palettes/metal_coat.pal.gbapal.lz \
	graphics/items/icon_palettes/metal_powder.pal.gbapal.lz \
	graphics/items/icon_palettes/meteorite.pal.gbapal.lz \
	graphics/items/icon_palettes/miracle_seed.pal.gbapal.lz \
	graphics/items/icon_palettes/moomoo_milk.pal.gbapal.lz \
	graphics/items/icon_palettes/moon_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/mushroom.pal.gbapal.lz \
	graphics/items/icon_palettes/mystic_ticket.pal.gbapal.lz \
	graphics/items/icon_palettes/mystic_water.pal.gbapal.lz \
	graphics/items/icon_palettes/nanab_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/nest_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/net_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/never_melt_ice.pal.gbapal.lz \
	graphics/items/icon_palettes/nomel_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/normal_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/nugget.pal.gbapal.lz \
	graphics/items/icon_palettes/oaks_parcel.pal.gbapal.lz \
	graphics/items/icon_palettes/old_amber.pal.gbapal.lz \
	graphics/items/icon_palettes/old_key.pal.gbapal.lz \
	graphics/items/icon_palettes/old_rod.pal.gbapal.lz \
	graphics/items/icon_palettes/old_sea_map.pal.gbapal.lz \
	graphics/items/icon_palettes/oran_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/orange_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/pamtre_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/paralyze_heal.pal.gbapal.lz \
	graphics/items/icon_palettes/pearl.pal.gbapal.lz \
	graphics/items/icon_palettes/pecha_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/persim_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/petaya_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/pinap_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/pink_scarf.pal.gbapal.lz \
	graphics/items/icon_palettes/poison_barb.pal.gbapal.lz \
	graphics/items/icon_palettes/poison_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/poke_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/poke_doll.pal.gbapal.lz \
	graphics/items/icon_palettes/poke_flute.pal.gbapal.lz \
	graphics/items/icon_palettes/pokeblock_case.pal.gbapal.lz \
	graphics/items/icon_palettes/pomeg_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/potion.pal.gbapal.lz \
	graphics/items/icon_palettes/powder_jar.pal.gbapal.lz \
	graphics/items/icon_palettes/pp_max.pal.gbapal.lz \
	graphics/items/icon_palettes/pp_up.pal.gbapal.lz \
	graphics/items/icon_palettes/protein.pal.gbapal.lz \
	graphics/items/icon_palettes/psychic_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/qualot_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/question_mark.pal.gbapal.lz \
	graphics/items/icon_palettes/quick_claw.pal.gbapal.lz \
	graphics/items/icon_palettes/rabuta_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/rainbow_pass.pal.gbapal.lz \
	graphics/items/icon_palettes/rare_candy.pal.gbapal.lz \
	graphics/items/icon_palettes/rawst_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/razz_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/red_flute.pal.gbapal.lz \
	graphics/items/icon_palettes/red_orb.pal.gbapal.lz \
	graphics/items/icon_palettes/red_scarf.pal.gbapal.lz \
	graphics/items/icon_palettes/red_shard.pal.gbapal.lz \
	graphics/items/icon_palettes/repeat_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/repel.pal.gbapal.lz \
	graphics/items/icon_palettes/retro_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/return_to_field_arrow.pal.gbapal.lz \
	graphics/items/icon_palettes/revival_herb.pal.gbapal.lz \
	graphics/items/icon_palettes/revive.pal.gbapal.lz \
	graphics/items/icon_palettes/rock_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/ruby.pal.gbapal.lz \
	graphics/items/icon_palettes/sacred_ash.pal.gbapal.lz \
	graphics/items/icon_palettes/safari_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/salac_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/sapphire.pal.gbapal.lz \
	graphics/items/icon_palettes/scanner.pal.gbapal.lz \
	graphics/items/icon_palettes/scope_lens.pal.gbapal.lz \
	graphics/items/icon_palettes/sea_incense.pal.gbapal.lz \
	graphics/items/icon_palettes/secret_key.pal.gbapal.lz \
	graphics/items/icon_palettes/shadow_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/sharp_beak.pal.gbapal.lz \
	graphics/items/icon_palettes/shell.pal.gbapal.lz \
	graphics/items/icon_palettes/shoal_salt.pal.gbapal.lz \
	graphics/items/icon_palettes/silk_scarf.pal.gbapal.lz \
	graphics/items/icon_palettes/silph_scope.pal.gbapal.lz \
	graphics/items/icon_palettes/silver_powder.pal.gbapal.lz \
	graphics/items/icon_palettes/sitrus_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/smoke_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/soda_pop.pal.gbapal.lz \
	graphics/items/icon_palettes/soft_sand.pal.gbapal.lz \
	graphics/items/icon_palettes/soot_sack.pal.gbapal.lz \
	graphics/items/icon_palettes/soothe_bell.pal.gbapal.lz \
	graphics/items/icon_palettes/soul_dew.pal.gbapal.lz \
	graphics/items/icon_palettes/spell_tag.pal.gbapal.lz \
	graphics/items/icon_palettes/spelon_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/ss_ticket.pal.gbapal.lz \
	graphics/items/icon_palettes/star.pal.gbapal.lz \
	graphics/items/icon_palettes/starf_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/steel_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/stick.pal.gbapal.lz \
	graphics/items/icon_palettes/sun_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/super_potion.pal.gbapal.lz \
	graphics/items/icon_palettes/super_repel.pal.gbapal.lz \
	graphics/items/icon_palettes/super_rod.pal.gbapal.lz \
	graphics/items/icon_palettes/tamato_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/tea.pal.gbapal.lz \
	graphics/items/icon_palettes/teachy_tv.pal.gbapal.lz \
	graphics/items/icon_palettes/thick_club.pal.gbapal.lz \
	graphics/items/icon_palettes/thunder_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/tm_case.pal.gbapal.lz \
	graphics/items/icon_palettes/town_map.pal.gbapal.lz \
	graphics/items/icon_palettes/tri_pass.pal.gbapal.lz \
	graphics/items/icon_palettes/tropic_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/twisted_spoon.pal.gbapal.lz \
	graphics/items/icon_palettes/ultra_ball.pal.gbapal.lz \
	graphics/items/icon_palettes/up_grade.pal.gbapal.lz \
	graphics/items/icon_palettes/vs_seeker.pal.gbapal.lz \
	graphics/items/icon_palettes/wailmer_pail.pal.gbapal.lz \
	graphics/items/icon_palettes/water_stone.pal.gbapal.lz \
	graphics/items/icon_palettes/water_tm_hm.pal.gbapal.lz \
	graphics/items/icon_palettes/watmel_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/wave_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/wepear_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/white_flute.pal.gbapal.lz \
	graphics/items/icon_palettes/white_herb.pal.gbapal.lz \
	graphics/items/icon_palettes/wiki_berry.pal.gbapal.lz \
	graphics/items/icon_palettes/wood_mail.pal.gbapal.lz \
	graphics/items/icon_palettes/x_accuracy.pal.gbapal.lz \
	graphics/items/icon_palettes/x_attack.pal.gbapal.lz \
	graphics/items/icon_palettes/x_defend.pal.gbapal.lz \
	graphics/items/icon_palettes/x_special.pal.gbapal.lz \
	graphics/items/icon_palettes/x_speed.pal.gbapal.lz \
	graphics/items/icon_palettes/yellow_flute.pal.gbapal.lz \
	graphics/items/icon_palettes/yellow_scarf.pal.gbapal.lz \
	graphics/items/icon_palettes/yellow_shard.pal.gbapal.lz \
	graphics/items/icon_palettes/zinc.pal.gbapal.lz \
	graphics/items/icons/acro_bike.png.4bpp.lz \
	graphics/items/icons/aguav_berry.png.4bpp.lz \
	graphics/items/icons/amulet_coin.png.4bpp.lz \
	graphics/items/icons/antidote.png.4bpp.lz \
	graphics/items/icons/apicot_berry.png.4bpp.lz \
	graphics/items/icons/aspear_berry.png.4bpp.lz \
	graphics/items/icons/aurora_ticket.png.4bpp.lz \
	graphics/items/icons/basement_key.png.4bpp.lz \
	graphics/items/icons/battle_stat_item.png.4bpp.lz \
	graphics/items/icons/bead_mail.png.4bpp.lz \
	graphics/items/icons/belue_berry.png.4bpp.lz \
	graphics/items/icons/berry_juice.png.4bpp.lz \
	graphics/items/icons/berry_pouch.png.4bpp.lz \
	graphics/items/icons/bicycle.png.4bpp.lz \
	graphics/items/icons/big_mushroom.png.4bpp.lz \
	graphics/items/icons/big_pearl.png.4bpp.lz \
	graphics/items/icons/bike_voucher.png.4bpp.lz \
	graphics/items/icons/black_belt.png.4bpp.lz \
	graphics/items/icons/black_glasses.png.4bpp.lz \
	graphics/items/icons/bluk_berry.png.4bpp.lz \
	graphics/items/icons/bright_powder.png.4bpp.lz \
	graphics/items/icons/card_key.png.4bpp.lz \
	graphics/items/icons/charcoal.png.4bpp.lz \
	graphics/items/icons/cheri_berry.png.4bpp.lz \
	graphics/items/icons/chesto_berry.png.4bpp.lz \
	graphics/items/icons/choice_band.png.4bpp.lz \
	graphics/items/icons/claw_fossil.png.4bpp.lz \
	graphics/items/icons/cleanse_tag.png.4bpp.lz \
	graphics/items/icons/coin_case.png.4bpp.lz \
	graphics/items/icons/contest_pass.png.4bpp.lz \
	graphics/items/icons/cornn_berry.png.4bpp.lz \
	graphics/items/icons/deep_sea_scale.png.4bpp.lz \
	graphics/items/icons/deep_sea_tooth.png.4bpp.lz \
	graphics/items/icons/devon_goods.png.4bpp.lz \
	graphics/items/icons/devon_scope.png.4bpp.lz \
	graphics/items/icons/dive_ball.png.4bpp.lz \
	graphics/items/icons/dome_fossil.png.4bpp.lz \
	graphics/items/icons/dragon_fang.png.4bpp.lz \
	graphics/items/icons/dragon_scale.png.4bpp.lz \
	graphics/items/icons/dream_mail.png.4bpp.lz \
	graphics/items/icons/durin_berry.png.4bpp.lz \
	graphics/items/icons/energy_root.png.4bpp.lz \
	graphics/items/icons/enigma_berry.png.4bpp.lz \
	graphics/items/icons/eon_ticket.png.4bpp.lz \
	graphics/items/icons/escape_rope.png.4bpp.lz \
	graphics/items/icons/ether.png.4bpp.lz \
	graphics/items/icons/everstone.png.4bpp.lz \
	graphics/items/icons/exp_share.png.4bpp.lz \
	graphics/items/icons/fab_mail.png.4bpp.lz \
	graphics/items/icons/fame_checker.png.4bpp.lz \
	graphics/items/icons/figy_berry.png.4bpp.lz \
	graphics/items/icons/fire_stone.png.4bpp.lz \
	graphics/items/icons/fluffy_tail.png.4bpp.lz \
	graphics/items/icons/flute.png.4bpp.lz \
	graphics/items/icons/focus_band.png.4bpp.lz \
	graphics/items/icons/fresh_water.png.4bpp.lz \
	graphics/items/icons/full_heal.png.4bpp.lz \
	graphics/items/icons/ganlon_berry.png.4bpp.lz \
	graphics/items/icons/gem.png.4bpp.lz \
	graphics/items/icons/glitter_mail.png.4bpp.lz \
	graphics/items/icons/go_goggles.png.4bpp.lz \
	graphics/items/icons/gold_teeth.png.4bpp.lz \
	graphics/items/icons/good_rod.png.4bpp.lz \
	graphics/items/icons/great_ball.png.4bpp.lz \
	graphics/items/icons/grepa_berry.png.4bpp.lz \
	graphics/items/icons/harbor_mail.png.4bpp.lz \
	graphics/items/icons/hard_stone.png.4bpp.lz \
	graphics/items/icons/heart_scale.png.4bpp.lz \
	graphics/items/icons/helix_fossil.png.4bpp.lz \
	graphics/items/icons/hm.png.4bpp.lz \
	graphics/items/icons/hondew_berry.png.4bpp.lz \
	graphics/items/icons/hp_up.png.4bpp.lz \
	graphics/items/icons/iapapa_berry.png.4bpp.lz \
	graphics/items/icons/in_battle_herb.png.4bpp.lz \
	graphics/items/icons/itemfinder.png.4bpp.lz \
	graphics/items/icons/kelpsy_berry.png.4bpp.lz \
	graphics/items/icons/kings_rock.png.4bpp.lz \
	graphics/items/icons/lansat_berry.png.4bpp.lz \
	graphics/items/icons/large_potion.png.4bpp.lz \
	graphics/items/icons/lava_cookie.png.4bpp.lz \
	graphics/items/icons/lax_incense.png.4bpp.lz \
	graphics/items/icons/leaf_stone.png.4bpp.lz \
	graphics/items/icons/leftovers.png.4bpp.lz \
	graphics/items/icons/lemonade.png.4bpp.lz \
	graphics/items/icons/leppa_berry.png.4bpp.lz \
	graphics/items/icons/letter.png.4bpp.lz \
	graphics/items/icons/liechi_berry.png.4bpp.lz \
	graphics/items/icons/lift_key.png.4bpp.lz \
	graphics/items/icons/light_ball.png.4bpp.lz \
	graphics/items/icons/lucky_egg.png.4bpp.lz \
	graphics/items/icons/lucky_punch.png.4bpp.lz \
	graphics/items/icons/lum_berry.png.4bpp.lz \
	graphics/items/icons/luxury_ball.png.4bpp.lz \
	graphics/items/icons/mach_bike.png.4bpp.lz \
	graphics/items/icons/macho_brace.png.4bpp.lz \
	graphics/items/icons/magma_emblem.png.4bpp.lz \
	graphics/items/icons/magnet.png.4bpp.lz \
	graphics/items/icons/mago_berry.png.4bpp.lz \
	graphics/items/icons/magost_berry.png.4bpp.lz \
	graphics/items/icons/master_ball.png.4bpp.lz \
	graphics/items/icons/max_revive.png.4bpp.lz \
	graphics/items/icons/mech_mail.png.4bpp.lz \
	graphics/items/icons/metal_coat.png.4bpp.lz \
	graphics/items/icons/metal_powder.png.4bpp.lz \
	graphics/items/icons/meteorite.png.4bpp.lz \
	graphics/items/icons/miracle_seed.png.4bpp.lz \
	graphics/items/icons/moomoo_milk.png.4bpp.lz \
	graphics/items/icons/moon_stone.png.4bpp.lz \
	graphics/items/icons/mystic_ticket.png.4bpp.lz \
	graphics/items/icons/mystic_water.png.4bpp.lz \
	graphics/items/icons/nanab_berry.png.4bpp.lz \
	graphics/items/icons/nest_ball.png.4bpp.lz \
	graphics/items/icons/net_ball.png.4bpp.lz \
	graphics/items/icons/never_melt_ice.png.4bpp.lz \
	graphics/items/icons/nomel_berry.png.4bpp.lz \
	graphics/items/icons/nugget.png.4bpp.lz \
	graphics/items/icons/oaks_parcel.png.4bpp.lz \
	graphics/items/icons/old_amber.png.4bpp.lz \
	graphics/items/icons/old_rod.png.4bpp.lz \
	graphics/items/icons/old_sea_map.png.4bpp.lz \
	graphics/items/icons/oran_berry.png.4bpp.lz \
	graphics/items/icons/orange_mail.png.4bpp.lz \
	graphics/items/icons/orb.png.4bpp.lz \
	graphics/items/icons/pamtre_berry.png.4bpp.lz \
	graphics/items/icons/pearl.png.4bpp.lz \
	graphics/items/icons/pecha_berry.png.4bpp.lz \
	graphics/items/icons/persim_berry.png.4bpp.lz \
	graphics/items/icons/petaya_berry.png.4bpp.lz \
	graphics/items/icons/pinap_berry.png.4bpp.lz \
	graphics/items/icons/poison_barb.png.4bpp.lz \
	graphics/items/icons/poke_ball.png.4bpp.lz \
	graphics/items/icons/poke_doll.png.4bpp.lz \
	graphics/items/icons/poke_flute.png.4bpp.lz \
	graphics/items/icons/pokeblock_case.png.4bpp.lz \
	graphics/items/icons/pomeg_berry.png.4bpp.lz \
	graphics/items/icons/potion.png.4bpp.lz \
	graphics/items/icons/powder.png.4bpp.lz \
	graphics/items/icons/powder_jar.png.4bpp.lz \
	graphics/items/icons/pp_max.png.4bpp.lz \
	graphics/items/icons/pp_up.png.4bpp.lz \
	graphics/items/icons/premier_ball.png.4bpp.lz \
	graphics/items/icons/qualot_berry.png.4bpp.lz \
	graphics/items/icons/question_mark.png.4bpp.lz \
	graphics/items/icons/quick_claw.png.4bpp.lz \
	graphics/items/icons/rabuta_berry.png.4bpp.lz \
	graphics/items/icons/rainbow_pass.png.4bpp.lz \
	graphics/items/icons/rare_candy.png.4bpp.lz \
	graphics/items/icons/rawst_berry.png.4bpp.lz \
	graphics/items/icons/razz_berry.png.4bpp.lz \
	graphics/items/icons/repeat_ball.png.4bpp.lz \
	graphics/items/icons/repel.png.4bpp.lz \
	graphics/items/icons/retro_mail.png.4bpp.lz \
	graphics/items/icons/return_to_field_arrow.png.4bpp.lz \
	graphics/items/icons/revival_herb.png.4bpp.lz \
	graphics/items/icons/revive.png.4bpp.lz \
	graphics/items/icons/room1_key.png.4bpp.lz \
	graphics/items/icons/room2_key.png.4bpp.lz \
	graphics/items/icons/room4_key.png.4bpp.lz \
	graphics/items/icons/room6_key.png.4bpp.lz \
	graphics/items/icons/root_fossil.png.4bpp.lz \
	graphics/items/icons/sacred_ash.png.4bpp.lz \
	graphics/items/icons/safari_ball.png.4bpp.lz \
	graphics/items/icons/salac_berry.png.4bpp.lz \
	graphics/items/icons/scanner.png.4bpp.lz \
	graphics/items/icons/scarf.png.4bpp.lz \
	graphics/items/icons/scope_lens.png.4bpp.lz \
	graphics/items/icons/sea_incense.png.4bpp.lz \
	graphics/items/icons/secret_key.png.4bpp.lz \
	graphics/items/icons/shadow_mail.png.4bpp.lz \
	graphics/items/icons/shard.png.4bpp.lz \
	graphics/items/icons/sharp_beak.png.4bpp.lz \
	graphics/items/icons/shell_bell.png.4bpp.lz \
	graphics/items/icons/shoal_shell.png.4bpp.lz \
	graphics/items/icons/silk_scarf.png.4bpp.lz \
	graphics/items/icons/silph_scope.png.4bpp.lz \
	graphics/items/icons/silver_powder.png.4bpp.lz \
	graphics/items/icons/sitrus_berry.png.4bpp.lz \
	graphics/items/icons/smoke_ball.png.4bpp.lz \
	graphics/items/icons/soda_pop.png.4bpp.lz \
	graphics/items/icons/soft_sand.png.4bpp.lz \
	graphics/items/icons/soot_sack.png.4bpp.lz \
	graphics/items/icons/soothe_bell.png.4bpp.lz \
	graphics/items/icons/soul_dew.png.4bpp.lz \
	graphics/items/icons/spell_tag.png.4bpp.lz \
	graphics/items/icons/spelon_berry.png.4bpp.lz \
	graphics/items/icons/ss_ticket.png.4bpp.lz \
	graphics/items/icons/star_piece.png.4bpp.lz \
	graphics/items/icons/stardust.png.4bpp.lz \
	graphics/items/icons/starf_berry.png.4bpp.lz \
	graphics/items/icons/status_heal.png.4bpp.lz \
	graphics/items/icons/stick.png.4bpp.lz \
	graphics/items/icons/storage_key.png.4bpp.lz \
	graphics/items/icons/sun_stone.png.4bpp.lz \
	graphics/items/icons/super_rod.png.4bpp.lz \
	graphics/items/icons/tamato_berry.png.4bpp.lz \
	graphics/items/icons/tea.png.4bpp.lz \
	graphics/items/icons/teachy_tv.png.4bpp.lz \
	graphics/items/icons/thick_club.png.4bpp.lz \
	graphics/items/icons/thunder_stone.png.4bpp.lz \
	graphics/items/icons/timer_ball.png.4bpp.lz \
	graphics/items/icons/tiny_mushroom.png.4bpp.lz \
	graphics/items/icons/tm.png.4bpp.lz \
	graphics/items/icons/tm_case.png.4bpp.lz \
	graphics/items/icons/town_map.png.4bpp.lz \
	graphics/items/icons/tri_pass.png.4bpp.lz \
	graphics/items/icons/tropic_mail.png.4bpp.lz \
	graphics/items/icons/twisted_spoon.png.4bpp.lz \
	graphics/items/icons/ultra_ball.png.4bpp.lz \
	graphics/items/icons/up_grade.png.4bpp.lz \
	graphics/items/icons/vitamin.png.4bpp.lz \
	graphics/items/icons/vs_seeker.png.4bpp.lz \
	graphics/items/icons/wailmer_pail.png.4bpp.lz \
	graphics/items/icons/water_stone.png.4bpp.lz \
	graphics/items/icons/watmel_berry.png.4bpp.lz \
	graphics/items/icons/wave_mail.png.4bpp.lz \
	graphics/items/icons/wepear_berry.png.4bpp.lz \
	graphics/items/icons/wiki_berry.png.4bpp.lz \
	graphics/items/icons/wood_mail.png.4bpp.lz

JP_ITEM_ICON_INTERMEDIATES := $(patsubst %.lz,%,$(JP_ITEM_ICON_ASSETS))

$(filter %.png.4bpp,$(JP_ITEM_ICON_INTERMEDIATES)): %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

$(filter %.pal.gbapal,$(JP_ITEM_ICON_INTERMEDIATES)): %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

$(JP_ITEM_ICON_ASSETS): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: src/data/graphics/items.h $(JP_ITEM_ICON_ASSETS)
$(C_BUILDDIR)/item_icon.o: src/data/item_icon_table.h include/graphics.h

JP_ROULETTE_ASSETS := graphics/roulette/azurill.png.gbapal \
	graphics/roulette/ball.png.4bpp.lz \
	graphics/roulette/ball.png.gbapal \
	graphics/roulette/ball_counter.png.4bpp.lz \
	graphics/roulette/ball_counter.png.gbapal \
	graphics/roulette/center.png.4bpp.lz \
	graphics/roulette/credit.png.4bpp.lz \
	graphics/roulette/credit.png.gbapal \
	graphics/roulette/cursor.png.4bpp.lz \
	graphics/roulette/cursor.png.gbapal \
	graphics/roulette/grid.bin.lz \
	graphics/roulette/grid_icons.png.4bpp.lz \
	graphics/roulette/grid_icons.png.gbapal \
	graphics/roulette/headers.png.4bpp.lz \
	graphics/roulette/makuhita.png.gbapal \
	graphics/roulette/multiplier.png.4bpp.lz \
	graphics/roulette/numbers.png.4bpp.lz \
	graphics/roulette/roulette_tilt.4bpp.lz \
	graphics/roulette/shadow.png.4bpp.lz \
	graphics/roulette/shadow.png.gbapal \
	graphics/roulette/shroomish.png.gbapal \
	graphics/roulette/skitty.png.gbapal \
	graphics/roulette/tailow.png.gbapal \
	graphics/roulette/unused_1.pal.gbapal \
	graphics/roulette/unused_2.pal.gbapal \
	graphics/roulette/unused_3.pal.gbapal \
	graphics/roulette/unused_4.pal.gbapal \
	graphics/roulette/wheel.bin.lz \
	graphics/roulette/wheel.png.8bpp.lz \
	graphics/roulette/wheel.png.gbapal \
	graphics/roulette/wheel_icons.4bpp.lz \
	graphics/roulette/window.png.4bpp.lz \
	graphics/roulette/wynaut.png.gbapal

JP_ROULETTE_INTERMEDIATES := graphics/roulette/azurill.png.4bpp \
	graphics/roulette/ball.png.4bpp \
	graphics/roulette/ball_counter.png.4bpp \
	graphics/roulette/center.png.4bpp \
	graphics/roulette/credit.png.4bpp \
	graphics/roulette/cursor.png.4bpp \
	graphics/roulette/grid_icons.png.4bpp \
	graphics/roulette/headers.png.4bpp \
	graphics/roulette/makuhita.png.4bpp \
	graphics/roulette/multiplier.png.4bpp \
	graphics/roulette/numbers.png.4bpp \
	graphics/roulette/roulette_tilt.4bpp \
	graphics/roulette/shadow.png.4bpp \
	graphics/roulette/shroomish.png.4bpp \
	graphics/roulette/skitty.png.4bpp \
	graphics/roulette/tailow.png.4bpp \
	graphics/roulette/wheel.png.8bpp \
	graphics/roulette/wheel_icons.4bpp \
	graphics/roulette/window.png.4bpp \
	graphics/roulette/wynaut.png.4bpp

graphics/roulette/azurill.png.4bpp graphics/roulette/ball.png.4bpp graphics/roulette/ball_counter.png.4bpp graphics/roulette/center.png.4bpp graphics/roulette/credit.png.4bpp graphics/roulette/cursor.png.4bpp graphics/roulette/grid_icons.png.4bpp graphics/roulette/headers.png.4bpp graphics/roulette/makuhita.png.4bpp graphics/roulette/multiplier.png.4bpp graphics/roulette/numbers.png.4bpp graphics/roulette/shadow.png.4bpp graphics/roulette/shroomish.png.4bpp graphics/roulette/skitty.png.4bpp graphics/roulette/tailow.png.4bpp graphics/roulette/window.png.4bpp graphics/roulette/wynaut.png.4bpp: %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/roulette/wheel.png.8bpp: %.png.8bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/roulette/azurill.png.gbapal graphics/roulette/ball.png.gbapal graphics/roulette/ball_counter.png.gbapal graphics/roulette/credit.png.gbapal graphics/roulette/cursor.png.gbapal graphics/roulette/grid_icons.png.gbapal graphics/roulette/makuhita.png.gbapal graphics/roulette/shadow.png.gbapal graphics/roulette/shroomish.png.gbapal graphics/roulette/skitty.png.gbapal graphics/roulette/tailow.png.gbapal graphics/roulette/wheel.png.gbapal graphics/roulette/wynaut.png.gbapal: %.png.gbapal: %.png Makefile | tools
	$(GFX) $< $@

graphics/roulette/unused_1.pal.gbapal graphics/roulette/unused_2.pal.gbapal graphics/roulette/unused_3.pal.gbapal graphics/roulette/unused_4.pal.gbapal: %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

graphics/roulette/roulette_tilt.4bpp: graphics/roulette/shroomish.png.4bpp graphics/roulette/tailow.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

graphics/roulette/wheel_icons.4bpp: graphics/roulette/wynaut.png.4bpp graphics/roulette/azurill.png.4bpp graphics/roulette/skitty.png.4bpp graphics/roulette/makuhita.png.4bpp Makefile
	cat $(filter %.4bpp,$^) >$@

$(filter %.lz,$(JP_ROULETTE_ASSETS)): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_ROULETTE_ASSETS)

$(C_BUILDDIR)/roulette.d: src/roulette.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/roulette.d

$(C_BUILDDIR)/roulette.o: src/roulette.c charmap.txt $(JP_ROULETTE_ASSETS) include/global.h include/malloc.h include/bg.h include/coins.h include/decompress.h include/event_data.h include/field_screen_effect.h include/gpu_regs.h include/graphics.h include/m4a.h include/main.h include/menu.h include/menu_helpers.h include/overworld.h include/palette.h include/palette_util.h include/random.h include/roulette.h include/rtc.h include/scanline_effect.h include/script.h include/sound.h include/sprite.h include/string_util.h include/strings.h include/task.h include/trig.h include/tv.h include/window.h include/constants/coins.h include/constants/rgb.h include/constants/roulette.h include/constants/songs.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/roulette.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/roulette.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/roulette.gen.s

JP_MAIL_ASSETS := graphics/mail/bead/map.bin.lz \
	graphics/mail/bead/palette.pal.gbapal \
	graphics/mail/bead/tiles.png.4bpp.lz \
	graphics/mail/dream/map.bin.lz \
	graphics/mail/dream/palette.pal.gbapal \
	graphics/mail/dream/tiles.png.4bpp.lz \
	graphics/mail/fab/map.bin.lz \
	graphics/mail/fab/palette.pal.gbapal \
	graphics/mail/fab/tiles.png.4bpp.lz \
	graphics/mail/glitter/map.bin.lz \
	graphics/mail/glitter/palette.pal.gbapal \
	graphics/mail/glitter/tiles.png.4bpp.lz \
	graphics/mail/harbor/map.bin.lz \
	graphics/mail/harbor/palette.pal.gbapal \
	graphics/mail/harbor/tiles.png.4bpp.lz \
	graphics/mail/mech/map.bin.lz \
	graphics/mail/mech/palette.pal.gbapal \
	graphics/mail/mech/tiles.png.4bpp.lz \
	graphics/mail/orange/map.bin.lz \
	graphics/mail/orange/palette.pal.gbapal \
	graphics/mail/orange/tiles.png.4bpp.lz \
	graphics/mail/retro/map.bin.lz \
	graphics/mail/retro/palette.pal.gbapal \
	graphics/mail/retro/tiles.png.4bpp.lz \
	graphics/mail/shadow/map.bin.lz \
	graphics/mail/shadow/palette.pal.gbapal \
	graphics/mail/shadow/tiles.png.4bpp.lz \
	graphics/mail/tropic/map.bin.lz \
	graphics/mail/tropic/palette.pal.gbapal \
	graphics/mail/tropic/tiles.png.4bpp.lz \
	graphics/mail/wave/map.bin.lz \
	graphics/mail/wave/palette.pal.gbapal \
	graphics/mail/wave/tiles.png.4bpp.lz \
	graphics/mail/wood/map.bin.lz \
	graphics/mail/wood/palette.pal.gbapal \
	graphics/mail/wood/tiles.png.4bpp.lz

JP_MAIL_INTERMEDIATES := graphics/mail/bead/tiles.png.4bpp \
	graphics/mail/dream/tiles.png.4bpp \
	graphics/mail/fab/tiles.png.4bpp \
	graphics/mail/glitter/tiles.png.4bpp \
	graphics/mail/harbor/tiles.png.4bpp \
	graphics/mail/mech/tiles.png.4bpp \
	graphics/mail/orange/tiles.png.4bpp \
	graphics/mail/retro/tiles.png.4bpp \
	graphics/mail/shadow/tiles.png.4bpp \
	graphics/mail/tropic/tiles.png.4bpp \
	graphics/mail/wave/tiles.png.4bpp \
	graphics/mail/wood/tiles.png.4bpp

graphics/mail/bead/tiles.png.4bpp graphics/mail/dream/tiles.png.4bpp graphics/mail/fab/tiles.png.4bpp graphics/mail/glitter/tiles.png.4bpp graphics/mail/harbor/tiles.png.4bpp graphics/mail/mech/tiles.png.4bpp graphics/mail/orange/tiles.png.4bpp graphics/mail/retro/tiles.png.4bpp graphics/mail/shadow/tiles.png.4bpp graphics/mail/tropic/tiles.png.4bpp graphics/mail/wave/tiles.png.4bpp graphics/mail/wood/tiles.png.4bpp: %.png.4bpp: %.png Makefile | tools
	$(GFX) $< $@

graphics/mail/bead/palette.pal.gbapal graphics/mail/dream/palette.pal.gbapal graphics/mail/fab/palette.pal.gbapal graphics/mail/glitter/palette.pal.gbapal graphics/mail/harbor/palette.pal.gbapal graphics/mail/mech/palette.pal.gbapal graphics/mail/orange/palette.pal.gbapal graphics/mail/retro/palette.pal.gbapal graphics/mail/shadow/palette.pal.gbapal graphics/mail/tropic/palette.pal.gbapal graphics/mail/wave/palette.pal.gbapal graphics/mail/wood/palette.pal.gbapal: %.pal.gbapal: %.pal Makefile | tools
	$(GFX) $< $@

$(filter %.lz,$(JP_MAIL_ASSETS)): %.lz: % Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: src/data/graphics/mail.h $(JP_MAIL_ASSETS)

$(C_BUILDDIR)/mail.d: src/mail.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/mail.d

$(C_BUILDDIR)/mail.o: src/mail.c charmap.txt include/graphics.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/mail.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/mail.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/mail.gen.s

$(C_BUILDDIR)/pokedex_cry_screen.d: src/pokedex_cry_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokedex_cry_screen.d

$(C_BUILDDIR)/pokedex_cry_screen.o: src/pokedex_cry_screen.c Makefile charmap.txt graphics/pokedex/cry_meter_map.bin
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokedex_cry_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokedex_cry_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokedex_cry_screen.gen.s

$(C_BUILDDIR)/give_gift_ribbon_to_party.d: src/give_gift_ribbon_to_party.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/give_gift_ribbon_to_party.d

$(C_BUILDDIR)/give_gift_ribbon_to_party.o: src/give_gift_ribbon_to_party.c Makefile

$(C_BUILDDIR)/field_special_scene.d: src/field_special_scene.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/field_special_scene.d

$(C_BUILDDIR)/field_special_scene.o: src/field_special_scene.c Makefile

JP_TILESET_GFX_ROOT := $(OBJ_DIR)/incgfx/

$(C_BUILDDIR)/pokedex_area_screen.d: src/pokedex_area_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokedex_area_screen.d

$(C_BUILDDIR)/pokedex_area_screen.o: src/pokedex_area_screen.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokedex_area_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokedex_area_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokedex_area_screen.gen.s

# Match the US two-bank textbox palette source chain. Only the aggregate
# keeps its canonical source pathname; encoded banks live in the build cache.

$(C_BUILDDIR)/tilesets.d: src/tilesets.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_TILESET_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/tilesets.d

$(C_BUILDDIR)/tilesets.o: src/tilesets.c src/data/tilesets/graphics.h src/data/tilesets/metatiles.h src/data/tilesets/headers.h Makefile
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_TILESET_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/tilesets.gen.s
	$(AS) $(ASFLAGS) -o $@ $(C_BUILDDIR)/tilesets.gen.s
	@rm -f $(C_BUILDDIR)/tilesets.gen.s

# Animated Pokemon front pictures use the same image inputs as pokeemerald.
JP_ANIM_MON_FRONT_PIC_PNGS := $(wildcard graphics/pokemon/*/anim_front.png graphics/pokemon/*/*/anim_front.png)
JP_ANIM_MON_FRONT_PIC_ASSETS := $(addsuffix .4bpp.lz,$(filter-out graphics/pokemon/castform/%,$(JP_ANIM_MON_FRONT_PIC_PNGS))) \
	graphics/pokemon/castform/anim_front.4bpp.lz
JP_ANIM_MON_FRONT_PIC_INTERMEDIATES := $(patsubst %.lz,%,$(JP_ANIM_MON_FRONT_PIC_ASSETS)) \
	$(patsubst %.png,%.4bpp,$(filter graphics/pokemon/castform/%,$(JP_ANIM_MON_FRONT_PIC_PNGS)))

graphics/pokemon/%.png.4bpp: graphics/pokemon/%.png | tools
	$(GFX) $< $@

$(C_BUILDDIR)/anim_mon_front_pics.o: src/anim_mon_front_pics.c $(JP_ANIM_MON_FRONT_PIC_ASSETS)
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/anim_mon_front_pics.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/anim_mon_front_pics.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/anim_mon_front_pics.gen.s

# Trainer pictures and palettes are generated from their editable inputs.
JP_TRAINER_GRAPHICS_ASSETS := \
	graphics/trainers/back_pics/brendan.png.4bpp \
	graphics/trainers/back_pics/brendan_rs.png.4bpp \
	graphics/trainers/back_pics/leaf.png.4bpp \
	graphics/trainers/back_pics/leaf.png.gbapal.lz \
	graphics/trainers/back_pics/may.png.4bpp \
	graphics/trainers/back_pics/may_rs.png.4bpp \
	graphics/trainers/back_pics/red.png.4bpp \
	graphics/trainers/back_pics/red.png.gbapal.lz \
	graphics/trainers/back_pics/steven.png.4bpp \
	graphics/trainers/back_pics/wally.png.4bpp \
	graphics/trainers/front_pics/aqua_admin_f.png.4bpp.lz \
	graphics/trainers/front_pics/aqua_admin_f.png.gbapal.lz \
	graphics/trainers/front_pics/aqua_admin_m.png.4bpp.lz \
	graphics/trainers/front_pics/aqua_admin_m.png.gbapal.lz \
	graphics/trainers/front_pics/aqua_grunt_f.png.4bpp.lz \
	graphics/trainers/front_pics/aqua_grunt_f.png.gbapal.lz \
	graphics/trainers/front_pics/aqua_grunt_m.png.4bpp.lz \
	graphics/trainers/front_pics/aqua_grunt_m.png.gbapal.lz \
	graphics/trainers/front_pics/aqua_leader_archie.png.4bpp.lz \
	graphics/trainers/front_pics/aqua_leader_archie.png.gbapal.lz \
	graphics/trainers/front_pics/arena_tycoon_greta.png.4bpp.lz \
	graphics/trainers/front_pics/arena_tycoon_greta.png.gbapal.lz \
	graphics/trainers/front_pics/aroma_lady.png.4bpp.lz \
	graphics/trainers/front_pics/aroma_lady.png.gbapal.lz \
	graphics/trainers/front_pics/battle_girl.png.4bpp.lz \
	graphics/trainers/front_pics/battle_girl.png.gbapal.lz \
	graphics/trainers/front_pics/beauty.png.4bpp.lz \
	graphics/trainers/front_pics/beauty.png.gbapal.lz \
	graphics/trainers/front_pics/bird_keeper.png.4bpp.lz \
	graphics/trainers/front_pics/bird_keeper.png.gbapal.lz \
	graphics/trainers/front_pics/black_belt.png.4bpp.lz \
	graphics/trainers/front_pics/black_belt.png.gbapal.lz \
	graphics/trainers/front_pics/brendan.png.4bpp.lz \
	graphics/trainers/front_pics/brendan_rs.png.4bpp.lz \
	graphics/trainers/front_pics/bug_catcher.png.4bpp.lz \
	graphics/trainers/front_pics/bug_catcher.png.gbapal.lz \
	graphics/trainers/front_pics/bug_maniac.png.4bpp.lz \
	graphics/trainers/front_pics/bug_maniac.png.gbapal.lz \
	graphics/trainers/front_pics/camper.png.4bpp.lz \
	graphics/trainers/front_pics/camper.png.gbapal.lz \
	graphics/trainers/front_pics/champion_wallace.png.4bpp.lz \
	graphics/trainers/front_pics/champion_wallace.png.gbapal.lz \
	graphics/trainers/front_pics/collector.png.4bpp.lz \
	graphics/trainers/front_pics/collector.png.gbapal.lz \
	graphics/trainers/front_pics/cooltrainer_f.png.4bpp.lz \
	graphics/trainers/front_pics/cooltrainer_f.png.gbapal.lz \
	graphics/trainers/front_pics/cooltrainer_m.png.4bpp.lz \
	graphics/trainers/front_pics/cooltrainer_m.png.gbapal.lz \
	graphics/trainers/front_pics/cycling_triathlete_f.png.4bpp.lz \
	graphics/trainers/front_pics/cycling_triathlete_f.png.gbapal.lz \
	graphics/trainers/front_pics/cycling_triathlete_m.png.4bpp.lz \
	graphics/trainers/front_pics/cycling_triathlete_m.png.gbapal.lz \
	graphics/trainers/front_pics/dome_ace_tucker.png.4bpp.lz \
	graphics/trainers/front_pics/dome_ace_tucker.png.gbapal.lz \
	graphics/trainers/front_pics/dragon_tamer.png.4bpp.lz \
	graphics/trainers/front_pics/dragon_tamer.png.gbapal.lz \
	graphics/trainers/front_pics/elite_four_drake.png.4bpp.lz \
	graphics/trainers/front_pics/elite_four_drake.png.gbapal.lz \
	graphics/trainers/front_pics/elite_four_glacia.png.4bpp.lz \
	graphics/trainers/front_pics/elite_four_glacia.png.gbapal.lz \
	graphics/trainers/front_pics/elite_four_phoebe.png.4bpp.lz \
	graphics/trainers/front_pics/elite_four_phoebe.png.gbapal.lz \
	graphics/trainers/front_pics/elite_four_sidney.png.4bpp.lz \
	graphics/trainers/front_pics/elite_four_sidney.png.gbapal.lz \
	graphics/trainers/front_pics/expert_f.png.4bpp.lz \
	graphics/trainers/front_pics/expert_f.png.gbapal.lz \
	graphics/trainers/front_pics/expert_m.png.4bpp.lz \
	graphics/trainers/front_pics/expert_m.png.gbapal.lz \
	graphics/trainers/front_pics/factory_head_noland.png.4bpp.lz \
	graphics/trainers/front_pics/factory_head_noland.png.gbapal.lz \
	graphics/trainers/front_pics/fisherman.png.4bpp.lz \
	graphics/trainers/front_pics/fisherman.png.gbapal.lz \
	graphics/trainers/front_pics/gentleman.png.4bpp.lz \
	graphics/trainers/front_pics/gentleman.png.gbapal.lz \
	graphics/trainers/front_pics/guitarist.png.4bpp.lz \
	graphics/trainers/front_pics/guitarist.png.gbapal.lz \
	graphics/trainers/front_pics/hex_maniac.png.4bpp.lz \
	graphics/trainers/front_pics/hex_maniac.png.gbapal.lz \
	graphics/trainers/front_pics/hiker.png.4bpp.lz \
	graphics/trainers/front_pics/hiker.png.gbapal.lz \
	graphics/trainers/front_pics/interviewer.png.4bpp.lz \
	graphics/trainers/front_pics/interviewer.png.gbapal.lz \
	graphics/trainers/front_pics/kindler.png.4bpp.lz \
	graphics/trainers/front_pics/kindler.png.gbapal.lz \
	graphics/trainers/front_pics/lady.png.4bpp.lz \
	graphics/trainers/front_pics/lady.png.gbapal.lz \
	graphics/trainers/front_pics/lass.png.4bpp.lz \
	graphics/trainers/front_pics/lass.png.gbapal.lz \
	graphics/trainers/front_pics/leader_brawly.png.4bpp.lz \
	graphics/trainers/front_pics/leader_brawly.png.gbapal.lz \
	graphics/trainers/front_pics/leader_flannery.png.4bpp.lz \
	graphics/trainers/front_pics/leader_flannery.png.gbapal.lz \
	graphics/trainers/front_pics/leader_juan.png.4bpp.lz \
	graphics/trainers/front_pics/leader_juan.png.gbapal.lz \
	graphics/trainers/front_pics/leader_norman.png.4bpp.lz \
	graphics/trainers/front_pics/leader_norman.png.gbapal.lz \
	graphics/trainers/front_pics/leader_roxanne.png.4bpp.lz \
	graphics/trainers/front_pics/leader_roxanne.png.gbapal.lz \
	graphics/trainers/front_pics/leader_tate_and_liza.png.4bpp.lz \
	graphics/trainers/front_pics/leader_tate_and_liza.png.gbapal.lz \
	graphics/trainers/front_pics/leader_wattson.png.4bpp.lz \
	graphics/trainers/front_pics/leader_wattson.png.gbapal.lz \
	graphics/trainers/front_pics/leader_winona.png.4bpp.lz \
	graphics/trainers/front_pics/leader_winona.png.gbapal.lz \
	graphics/trainers/front_pics/leaf.png.4bpp.lz \
	graphics/trainers/front_pics/leaf.png.gbapal.lz \
	graphics/trainers/front_pics/magma_admin.png.4bpp.lz \
	graphics/trainers/front_pics/magma_admin.png.gbapal.lz \
	graphics/trainers/front_pics/magma_grunt_f.png.4bpp.lz \
	graphics/trainers/front_pics/magma_grunt_f.png.gbapal.lz \
	graphics/trainers/front_pics/magma_grunt_m.png.4bpp.lz \
	graphics/trainers/front_pics/magma_grunt_m.png.gbapal.lz \
	graphics/trainers/front_pics/magma_leader_maxie.png.4bpp.lz \
	graphics/trainers/front_pics/magma_leader_maxie.png.gbapal.lz \
	graphics/trainers/front_pics/may.png.4bpp.lz \
	graphics/trainers/front_pics/may_rs.png.4bpp.lz \
	graphics/trainers/front_pics/ninja_boy.png.4bpp.lz \
	graphics/trainers/front_pics/ninja_boy.png.gbapal.lz \
	graphics/trainers/front_pics/old_couple.png.4bpp.lz \
	graphics/trainers/front_pics/old_couple.png.gbapal.lz \
	graphics/trainers/front_pics/palace_maven_spenser.png.4bpp.lz \
	graphics/trainers/front_pics/palace_maven_spenser.png.gbapal.lz \
	graphics/trainers/front_pics/parasol_lady.png.4bpp.lz \
	graphics/trainers/front_pics/parasol_lady.png.gbapal.lz \
	graphics/trainers/front_pics/picnicker.png.4bpp.lz \
	graphics/trainers/front_pics/picnicker.png.gbapal.lz \
	graphics/trainers/front_pics/pike_queen_lucy.png.4bpp.lz \
	graphics/trainers/front_pics/pike_queen_lucy.png.gbapal.lz \
	graphics/trainers/front_pics/pokefan_f.png.4bpp.lz \
	graphics/trainers/front_pics/pokefan_f.png.gbapal.lz \
	graphics/trainers/front_pics/pokefan_m.png.4bpp.lz \
	graphics/trainers/front_pics/pokefan_m.png.gbapal.lz \
	graphics/trainers/front_pics/pokemaniac.png.4bpp.lz \
	graphics/trainers/front_pics/pokemaniac.png.gbapal.lz \
	graphics/trainers/front_pics/pokemon_breeder_f.png.4bpp.lz \
	graphics/trainers/front_pics/pokemon_breeder_f.png.gbapal.lz \
	graphics/trainers/front_pics/pokemon_breeder_m.png.4bpp.lz \
	graphics/trainers/front_pics/pokemon_breeder_m.png.gbapal.lz \
	graphics/trainers/front_pics/pokemon_ranger_f.png.4bpp.lz \
	graphics/trainers/front_pics/pokemon_ranger_f.png.gbapal.lz \
	graphics/trainers/front_pics/pokemon_ranger_m.png.4bpp.lz \
	graphics/trainers/front_pics/pokemon_ranger_m.png.gbapal.lz \
	graphics/trainers/front_pics/psychic_f.png.4bpp.lz \
	graphics/trainers/front_pics/psychic_f.png.gbapal.lz \
	graphics/trainers/front_pics/psychic_m.png.4bpp.lz \
	graphics/trainers/front_pics/psychic_m.png.gbapal.lz \
	graphics/trainers/front_pics/pyramid_king_brandon.png.4bpp.lz \
	graphics/trainers/front_pics/pyramid_king_brandon.png.gbapal.lz \
	graphics/trainers/front_pics/red.png.4bpp.lz \
	graphics/trainers/front_pics/red.png.gbapal.lz \
	graphics/trainers/front_pics/rich_boy.png.4bpp.lz \
	graphics/trainers/front_pics/rich_boy.png.gbapal.lz \
	graphics/trainers/front_pics/ruin_maniac.png.4bpp.lz \
	graphics/trainers/front_pics/ruin_maniac.png.gbapal.lz \
	graphics/trainers/front_pics/running_triathlete_f.png.4bpp.lz \
	graphics/trainers/front_pics/running_triathlete_f.png.gbapal.lz \
	graphics/trainers/front_pics/running_triathlete_m.png.4bpp.lz \
	graphics/trainers/front_pics/running_triathlete_m.png.gbapal.lz \
	graphics/trainers/front_pics/sailor.png.4bpp.lz \
	graphics/trainers/front_pics/sailor.png.gbapal.lz \
	graphics/trainers/front_pics/salon_maiden_anabel.png.4bpp.lz \
	graphics/trainers/front_pics/salon_maiden_anabel.png.gbapal.lz \
	graphics/trainers/front_pics/school_kid_f.png.4bpp.lz \
	graphics/trainers/front_pics/school_kid_f.png.gbapal.lz \
	graphics/trainers/front_pics/school_kid_m.png.4bpp.lz \
	graphics/trainers/front_pics/school_kid_m.png.gbapal.lz \
	graphics/trainers/front_pics/sis_and_bro.png.4bpp.lz \
	graphics/trainers/front_pics/sis_and_bro.png.gbapal.lz \
	graphics/trainers/front_pics/sr_and_jr.png.4bpp.lz \
	graphics/trainers/front_pics/sr_and_jr.png.gbapal.lz \
	graphics/trainers/front_pics/steven.png.4bpp.lz \
	graphics/trainers/front_pics/steven.png.gbapal.lz \
	graphics/trainers/front_pics/swimmer_f.png.4bpp.lz \
	graphics/trainers/front_pics/swimmer_f.png.gbapal.lz \
	graphics/trainers/front_pics/swimmer_m.png.4bpp.lz \
	graphics/trainers/front_pics/swimmer_m.png.gbapal.lz \
	graphics/trainers/front_pics/swimming_triathlete_f.png.4bpp.lz \
	graphics/trainers/front_pics/swimming_triathlete_f.png.gbapal.lz \
	graphics/trainers/front_pics/swimming_triathlete_m.png.4bpp.lz \
	graphics/trainers/front_pics/swimming_triathlete_m.png.gbapal.lz \
	graphics/trainers/front_pics/tuber_f.png.4bpp.lz \
	graphics/trainers/front_pics/tuber_f.png.gbapal.lz \
	graphics/trainers/front_pics/tuber_m.png.4bpp.lz \
	graphics/trainers/front_pics/tuber_m.png.gbapal.lz \
	graphics/trainers/front_pics/twins.png.4bpp.lz \
	graphics/trainers/front_pics/twins.png.gbapal.lz \
	graphics/trainers/front_pics/wally.png.4bpp.lz \
	graphics/trainers/front_pics/young_couple.png.4bpp.lz \
	graphics/trainers/front_pics/young_couple.png.gbapal.lz \
	graphics/trainers/front_pics/youngster.png.4bpp.lz \
	graphics/trainers/front_pics/youngster.png.gbapal.lz \
	graphics/trainers/palettes/brendan.pal.gbapal.lz \
	graphics/trainers/palettes/brendan_rs.pal.gbapal.lz \
	graphics/trainers/palettes/may.pal.gbapal.lz \
	graphics/trainers/palettes/may_rs.pal.gbapal.lz \
	graphics/trainers/palettes/wally.pal.gbapal.lz
JP_TRAINER_GRAPHICS_INTERMEDIATES := $(patsubst %.lz,%,$(filter %.lz,$(JP_TRAINER_GRAPHICS_ASSETS)))

graphics/trainers/%.png.4bpp: graphics/trainers/%.png | tools
	$(GFX) $< $@

graphics/trainers/%.png.gbapal: graphics/trainers/%.png | tools
	$(GFX) $< $@

graphics/trainers/%.pal.gbapal: graphics/trainers/%.pal | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: src/data/graphics/trainers.h $(JP_TRAINER_GRAPHICS_ASSETS)

# Complete question-mark pictures and the adjacent unused character-map resources.
JP_QUESTION_MARK_AND_OLD_CHARMAP_ASSETS := \
	graphics/pokemon/question_mark/circled/back.png.4bpp.lz \
	graphics/pokemon/question_mark/circled/front.png.4bpp.lz \
	graphics/pokemon/question_mark/circled/normal.pal.gbapal.lz \
	graphics/pokemon/question_mark/circled/shiny.pal.gbapal.lz \
	graphics/pokemon/question_mark/double/back.png.4bpp.lz \
	graphics/pokemon/question_mark/double/front.png.4bpp.lz \
	graphics/pokemon/question_mark/double/normal.pal.gbapal.lz \
	graphics/pokemon/question_mark/double/shiny.pal.gbapal.lz \
	graphics/unused/old_charmap.bin.lz \
	graphics/unused/old_charmap.png.4bpp.lz \
	graphics/unused/old_charmap.png.gbapal.lz
JP_QUESTION_MARK_AND_OLD_CHARMAP_INTERMEDIATES := $(filter %.4bpp %.gbapal,$(patsubst %.lz,%,$(JP_QUESTION_MARK_AND_OLD_CHARMAP_ASSETS)))

graphics/pokemon/question_mark/%.pal.gbapal: graphics/pokemon/question_mark/%.pal | tools
	$(GFX) $< $@

graphics/unused/old_charmap.png.4bpp: graphics/unused/old_charmap.png | tools
	$(GFX) $< $@

graphics/unused/old_charmap.png.gbapal: graphics/unused/old_charmap.png | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: src/data/graphics/pokemon.h $(JP_QUESTION_MARK_AND_OLD_CHARMAP_ASSETS)

# Still pictures, palettes and footprints use the same editable inputs as pokeemerald.
JP_POKEMON_STILL_PNGS := $(wildcard graphics/pokemon/*/front.png graphics/pokemon/*/back.png graphics/pokemon/*/*/front.png graphics/pokemon/*/*/back.png)
JP_POKEMON_PALETTE_INPUTS := $(wildcard graphics/pokemon/*/normal.pal graphics/pokemon/*/shiny.pal graphics/pokemon/*/*/normal.pal graphics/pokemon/*/*/shiny.pal)
JP_POKEMON_FOOTPRINT_PNGS := $(filter-out graphics/pokemon/question_mark/footprint.png,$(wildcard graphics/pokemon/*/footprint.png))
JP_POKEMON_STILL_ASSETS := $(addsuffix .4bpp.lz,$(filter-out graphics/pokemon/castform/% graphics/pokemon/question_mark/%,$(JP_POKEMON_STILL_PNGS))) \
	$(addsuffix .gbapal.lz,$(filter-out graphics/pokemon/castform/% graphics/pokemon/question_mark/%,$(JP_POKEMON_PALETTE_INPUTS))) \
	$(addsuffix .1bpp,$(JP_POKEMON_FOOTPRINT_PNGS)) \
	graphics/pokemon/castform/front.4bpp.lz graphics/pokemon/castform/back.4bpp.lz \
	graphics/pokemon/castform/normal.gbapal.lz graphics/pokemon/castform/shiny.gbapal.lz
JP_CASTFORM_STILL_COMPONENTS := $(foreach form,normal sunny rainy snowy,$(addprefix graphics/pokemon/castform/$(form)/,front.4bpp back.4bpp normal.gbapal shiny.gbapal))
JP_POKEMON_STILL_INTERMEDIATES := $(patsubst %.lz,%,$(filter %.lz,$(JP_POKEMON_STILL_ASSETS))) $(JP_CASTFORM_STILL_COMPONENTS)

graphics/pokemon/%.pal.gbapal: graphics/pokemon/%.pal | tools
	$(GFX) $< $@

graphics/pokemon/%.png.1bpp: graphics/pokemon/%.png | tools
	$(GFX) $< $@

$(C_BUILDDIR)/graphics.o: $(JP_POKEMON_STILL_ASSETS) graphics_file_rules.mk

# PokeNav option labels follow the US thirteen-image order.
$(JP_POKENAV_OPTIONS_TILES): $(JP_POKENAV_OPTIONS_DIR)/%.4bpp: graphics/pokenav/options/%.png Makefile | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_POKENAV_OPTIONS_DIR)/options.4bpp: $(JP_POKENAV_OPTIONS_TILES) Makefile
	@mkdir -p $(dir $@)
	@cat $(filter %.4bpp,$^) >$@

$(JP_POKENAV_OPTIONS_GFX): $(JP_POKENAV_OPTIONS_DIR)/options.4bpp Makefile | tools
	$(GFX) $< $@

$(C_BUILDDIR)/pokenav_main_menu.d: src/pokenav_main_menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_main_menu.d

$(C_BUILDDIR)/pokenav_main_menu.o: src/pokenav_main_menu.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_main_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_main_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_main_menu.gen.s

$(C_BUILDDIR)/pokenav_conditions_search_results.d: src/pokenav_conditions_search_results.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_conditions_search_results.d

$(C_BUILDDIR)/pokenav_conditions_search_results.o: src/pokenav_conditions_search_results.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_conditions_search_results.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_conditions_search_results.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_conditions_search_results.gen.s

$(C_BUILDDIR)/pokenav_ribbons_list.d: src/pokenav_ribbons_list.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_ribbons_list.d

$(C_BUILDDIR)/pokenav_ribbons_list.o: src/pokenav_ribbons_list.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokenav_ribbons_list.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokenav_ribbons_list.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokenav_ribbons_list.gen.s

$(C_BUILDDIR)/pokedex_area_region_map.d: src/pokedex_area_region_map.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokedex_area_region_map.d

$(C_BUILDDIR)/pokedex_area_region_map.o: src/pokedex_area_region_map.c Makefile charmap.txt

$(C_BUILDDIR)/pokemon_summary_screen.d: src/pokemon_summary_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokemon_summary_screen.d

$(C_BUILDDIR)/trainer_card.d: src/trainer_card.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/trainer_card.d

$(C_BUILDDIR)/frontier_pass.d: src/frontier_pass.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/frontier_pass.d

$(C_BUILDDIR)/pokemon_storage_system.d: src/pokemon_storage_system.c src/data/wallpapers.h Makefile graphics_file_rules.mk | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokemon_storage_system.d

$(C_BUILDDIR)/berry_blender.d: src/berry_blender.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/berry_blender.d

$(C_BUILDDIR)/field_effect.d: src/field_effect.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/field_effect.d

$(C_BUILDDIR)/intro.d: src/intro.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/intro.d

$(C_BUILDDIR)/intro_credits_graphics.d: src/intro_credits_graphics.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/intro_credits_graphics.d

$(C_BUILDDIR)/title_screen.o: src/title_screen.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/title_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/title_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/title_screen.gen.s

$(C_BUILDDIR)/title_screen.d: src/title_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/title_screen.d

$(JP_GRAPHICS_GFX_ROOT)graphics/title_screen/pokemon_logo.pal.gbapal: graphics/title_screen/pokemon_logo.pal Makefile | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/title_screen/rayquaza_and_clouds.pal.gbapal: graphics/title_screen/rayquaza_and_clouds.pal Makefile | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/naming_screen.d: src/naming_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/naming_screen.d

$(C_BUILDDIR)/berry_crush.d: src/berry_crush.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/berry_crush.d

$(C_BUILDDIR)/dodrio_berry_picking.d: src/dodrio_berry_picking.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/dodrio_berry_picking.d

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/tree_border.png.gbapal: graphics/dodrio_berry_picking/tree_border.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/bg.png.gbapal: graphics/dodrio_berry_picking/bg.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/dodrio.png.gbapal: graphics/dodrio_berry_picking/dodrio.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/shiny.pal.gbapal: graphics/dodrio_berry_picking/shiny.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/status.png.gbapal: graphics/dodrio_berry_picking/status.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/berries.png.gbapal: graphics/dodrio_berry_picking/berries.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/berries.png.4bpp: graphics/dodrio_berry_picking/berries.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/berries.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/berries.png.4bpp $(GFX)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/cloud.png.gbapal: graphics/dodrio_berry_picking/cloud.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/bg.png.4bpp: graphics/dodrio_berry_picking/bg.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/bg.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/bg.png.4bpp $(GFX)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/tree_border.png.4bpp: graphics/dodrio_berry_picking/tree_border.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/tree_border.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/tree_border.png.4bpp $(GFX)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/status.png.4bpp: graphics/dodrio_berry_picking/status.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/status.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/status.png.4bpp $(GFX)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/cloud.png.4bpp: graphics/dodrio_berry_picking/cloud.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/cloud.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/cloud.png.4bpp $(GFX)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/dodrio.png.4bpp: graphics/dodrio_berry_picking/dodrio.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/dodrio.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/dodrio.png.4bpp $(GFX)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/bg.bin.lz: graphics/dodrio_berry_picking/bg.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/tree_border_right.bin.lz: graphics/dodrio_berry_picking/tree_border_right.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/dodrio_berry_picking/tree_border_left.bin.lz: graphics/dodrio_berry_picking/tree_border_left.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/pokemon_jump.o: src/pokemon_jump.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/pokemon_jump.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/pokemon_jump.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/pokemon_jump.gen.s

$(C_BUILDDIR)/pokemon_jump.d: src/pokemon_jump.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokemon_jump.d

$(C_BUILDDIR)/data.o: src/data.c src/data/pokemon_graphics/unused_anims.h src/data/pokemon_graphics/front_pic_coordinates.h src/data/pokemon_graphics/still_front_pic_table.h src/data/pokemon_graphics/back_pic_coordinates.h src/data/pokemon_graphics/back_pic_table.h src/data/pokemon_graphics/palette_table.h src/data/pokemon_graphics/shiny_palette_table.h src/data/trainer_graphics/front_pic_anims.h src/data/trainer_graphics/front_pic_tables.h src/data/trainer_graphics/back_pic_anims.h src/data/trainer_graphics/back_pic_tables.h src/data/pokemon_graphics/enemy_mon_elevation.h src/data/pokemon_graphics/front_pic_anims.h src/data/pokemon_graphics/front_pic_table.h src/data/pokemon_graphics/unknown_table.h src/data/trainer_parties.h src/data/text/trainer_class_names.h src/data/trainers.h src/data/text/species_names.h src/data/text/move_names.h charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/data.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/data.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/data.gen.s

$(C_BUILDDIR)/data.d: src/data.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/data.d

$(C_BUILDDIR)/minigame_countdown.o: src/minigame_countdown.c
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/minigame_countdown.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/minigame_countdown.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/minigame_countdown.gen.s

$(C_BUILDDIR)/minigame_countdown.d: src/minigame_countdown.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/minigame_countdown.d

$(C_BUILDDIR)/battle_factory_screen.o: src/battle_factory_screen.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_factory_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_factory_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_factory_screen.gen.s

$(C_BUILDDIR)/battle_factory_screen.d: src/battle_factory_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_factory_screen.d

$(C_BUILDDIR)/contest_painting.o: src/contest_painting.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/contest_painting.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/contest_painting.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/contest_painting.gen.s

$(C_BUILDDIR)/contest_painting.d: src/contest_painting.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/contest_painting.d

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/bg.pal.gbapal: graphics/picture_frame/bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cool.png.4bpp: graphics/picture_frame/cool.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cool.png.4bpp.rl: $(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cool.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/beauty.png.4bpp: graphics/picture_frame/beauty.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/beauty.png.4bpp.rl: $(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/beauty.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cute.png.4bpp: graphics/picture_frame/cute.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cute.png.4bpp.rl: $(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cute.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/smart.png.4bpp: graphics/picture_frame/smart.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/smart.png.4bpp.rl: $(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/smart.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/tough.png.4bpp: graphics/picture_frame/tough.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/tough.png.4bpp.rl: $(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/tough.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/lobby.png_num_tiles_86__Wnum_tiles.4bpp: graphics/picture_frame/lobby.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -num_tiles 86 -Wnum_tiles

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/lobby.png_num_tiles_86__Wnum_tiles.4bpp.rl: $(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/lobby.png_num_tiles_86__Wnum_tiles.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cool_map.bin.rl: graphics/picture_frame/cool_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/beauty_map.bin.rl: graphics/picture_frame/beauty_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/cute_map.bin.rl: graphics/picture_frame/cute_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/smart_map.bin.rl: graphics/picture_frame/smart_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/tough_map.bin.rl: graphics/picture_frame/tough_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/picture_frame/lobby_map.bin.rl: graphics/picture_frame/lobby_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/starter_choose.d: src/starter_choose.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/starter_choose.d

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/tiles.png.gbapal: graphics/starter_choose/tiles.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/pokeball_selection.png.gbapal: graphics/starter_choose/pokeball_selection.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/starter_circle.png.gbapal: graphics/starter_choose/starter_circle.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/birch_bag.bin.lz: graphics/starter_choose/birch_bag.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/birch_grass.bin.lz: graphics/starter_choose/birch_grass.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/tiles.png.4bpp: graphics/starter_choose/tiles.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/tiles.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/tiles.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/pokeball_selection.png.4bpp: graphics/starter_choose/pokeball_selection.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/pokeball_selection.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/pokeball_selection.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/starter_circle.png.4bpp: graphics/starter_choose/starter_circle.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/starter_circle.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/starter_choose/starter_circle.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/field_weather.d: src/field_weather.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/field_weather.d

$(C_BUILDDIR)/field_weather_effect.d: src/field_weather_effect.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/field_weather_effect.d

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/fog.pal.gbapal: graphics/weather/fog.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/cloud.png.gbapal: graphics/weather/cloud.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/sandstorm.png.gbapal: graphics/weather/sandstorm.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/fog_diagonal.png.4bpp: graphics/weather/fog_diagonal.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/fog_horizontal.png.4bpp: graphics/weather/fog_horizontal.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/cloud.png.4bpp: graphics/weather/cloud.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/snow0.png.4bpp: graphics/weather/snow0.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/snow1.png.4bpp: graphics/weather/snow1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/bubble.png.4bpp: graphics/weather/bubble.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/ash.png.4bpp: graphics/weather/ash.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/rain.png.4bpp: graphics/weather/rain.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/weather/sandstorm.png.4bpp: graphics/weather/sandstorm.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/wallclock.d: src/wallclock.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/wallclock.d

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/male.pal.gbapal: graphics/wallclock/male.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/female.pal.gbapal: graphics/wallclock/female.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/clock_start.bin.lz: graphics/wallclock/clock_start.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/clock_view.bin.lz: graphics/wallclock/clock_view.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/clock.png.4bpp: graphics/wallclock/clock.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/clock.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/clock.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/hand.png.4bpp: graphics/wallclock/hand.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/hand.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/hand.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/wallclock/text_prompt.pal.gbapal: graphics/wallclock/text_prompt.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/reset_rtc_screen.d: src/reset_rtc_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/reset_rtc_screen.d

$(JP_GRAPHICS_GFX_ROOT)graphics/reset_rtc_screen/arrow_down.png.4bpp: graphics/reset_rtc_screen/arrow_down.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/reset_rtc_screen/arrow_right.png.4bpp: graphics/reset_rtc_screen/arrow_right.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/reset_rtc_screen/arrow.pal.gbapal: graphics/reset_rtc_screen/arrow.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/battle_transition.o: src/battle_transition.c charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_transition.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_transition.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_transition.gen.s

$(C_BUILDDIR)/battle_transition.d: src/battle_transition.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_transition.d

$(C_BUILDDIR)/battle_transition_frontier.d: src/battle_transition_frontier.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_transition_frontier.d

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_blanktiles.png.4bpp: graphics/battle_transitions/frontier_squares_blanktiles.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_1.png.4bpp: graphics/battle_transitions/frontier_squares_1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_1.4bpp: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_blanktiles.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_1.png.4bpp
	@mkdir -p $(dir $@)
	@cat $^ > $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_2.png.4bpp: graphics/battle_transitions/frontier_squares_2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_2.4bpp: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_blanktiles.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_2.png.4bpp
	@mkdir -p $(dir $@)
	@cat $^ > $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_3.png.4bpp: graphics/battle_transitions/frontier_squares_3.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_3.4bpp: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_blanktiles.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_3.png.4bpp
	@mkdir -p $(dir $@)
	@cat $^ > $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_4.png.4bpp: graphics/battle_transitions/frontier_squares_4.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_4.4bpp: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_blanktiles.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_4.png.4bpp
	@mkdir -p $(dir $@)
	@cat $^ > $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo.png.gbapal: graphics/battle_transitions/frontier_logo.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo.png.4bpp: graphics/battle_transitions/frontier_logo.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo.bin.lz: graphics/battle_transitions/frontier_logo.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_squares_blanktiles.png.gbapal: graphics/battle_transitions/frontier_squares_blanktiles.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_1.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_1.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_2.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_2.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_3.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_3.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_4.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_square_4.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/kyogre.png.4bpp: graphics/battle_transitions/kyogre.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/kyogre.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/kyogre.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/kyogre.bin.lz: graphics/battle_transitions/kyogre.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/groudon.png.4bpp: graphics/battle_transitions/groudon.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/groudon.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/groudon.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/groudon.bin.lz: graphics/battle_transitions/groudon.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/kyogre_pt1.pal.gbapal: graphics/battle_transitions/kyogre_pt1.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/kyogre_pt2.pal.gbapal: graphics/battle_transitions/kyogre_pt2.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/groudon_pt1.pal.gbapal: graphics/battle_transitions/groudon_pt1.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/groudon_pt2.pal.gbapal: graphics/battle_transitions/groudon_pt2.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/rayquaza.pal.gbapal: graphics/battle_transitions/rayquaza.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/rayquaza.png_num_tiles_938__Wnum_tiles.4bpp: graphics/battle_transitions/rayquaza.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -num_tiles 938 -Wnum_tiles

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/big_pokeball.png.4bpp: graphics/battle_transitions/big_pokeball.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/pokeball_trail.png.4bpp: graphics/battle_transitions/pokeball_trail.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/pokeball.png.4bpp: graphics/battle_transitions/pokeball.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/elite_four_bg.png.4bpp: graphics/battle_transitions/elite_four_bg.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/unused_brendan.png.4bpp: graphics/battle_transitions/unused_brendan.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/unused_lass.png.4bpp: graphics/battle_transitions/unused_lass.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/shrinking_box.png.4bpp: graphics/battle_transitions/shrinking_box.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/evil_team.pal.gbapal: graphics/battle_transitions/evil_team.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_aqua.png.4bpp: graphics/battle_transitions/team_aqua.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_aqua.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_aqua.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_aqua.bin.lz: graphics/battle_transitions/team_aqua.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_magma.png.4bpp: graphics/battle_transitions/team_magma.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_magma.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_magma.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/team_magma.bin.lz: graphics/battle_transitions/team_magma.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/regis.png_num_tiles_53__Wnum_tiles.4bpp: graphics/battle_transitions/regis.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -num_tiles 53 -Wnum_tiles

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/regice.pal.gbapal: graphics/battle_transitions/regice.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/registeel.pal.gbapal: graphics/battle_transitions/registeel.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/regirock.pal.gbapal: graphics/battle_transitions/regirock.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/unused.pal.gbapal: graphics/battle_transitions/unused.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/field_effects/palettes/pokeball.pal.gbapal: graphics/field_effects/palettes/pokeball.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/sidney_bg.pal.gbapal: graphics/battle_transitions/sidney_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/phoebe_bg.pal.gbapal: graphics/battle_transitions/phoebe_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/glacia_bg.pal.gbapal: graphics/battle_transitions/glacia_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/drake_bg.pal.gbapal: graphics/battle_transitions/drake_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/wallace_bg.pal.gbapal: graphics/battle_transitions/wallace_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/brendan_bg.pal.gbapal: graphics/battle_transitions/brendan_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/may_bg.pal.gbapal: graphics/battle_transitions/may_bg.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/unused_trainer.pal.gbapal: graphics/battle_transitions/unused_trainer.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_center.png_num_tiles_43__Wnum_tiles.4bpp: graphics/battle_transitions/frontier_logo_center.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -num_tiles 43 -Wnum_tiles

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_center.png_num_tiles_43__Wnum_tiles.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_center.png_num_tiles_43__Wnum_tiles.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_center.bin.lz: graphics/battle_transitions/frontier_logo_center.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_circles.png.4bpp: graphics/battle_transitions/frontier_logo_circles.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_circles.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_circles.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_transitions/frontier_logo_circles.png.gbapal: graphics/battle_transitions/frontier_logo_circles.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/battle_script_commands.d: src/battle_script_commands.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_script_commands.d

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox_0.pal.gbapal: graphics/battle_interface/textbox_0.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox_1.pal.gbapal: graphics/battle_interface/textbox_1.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.gbapal: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox_0.pal.gbapal $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox_1.pal.gbapal
	@mkdir -p $(dir $@)
	@cat $^ > $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar_anim_unused.png.4bpp: graphics/battle_interface/hpbar_anim_unused.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/numbers1.png.4bpp: graphics/battle_interface/numbers1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/numbers2.png.4bpp: graphics/battle_interface/numbers2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/battle_bar.4bpp: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar_anim_unused.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/numbers1.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/numbers2.png.4bpp
	@mkdir -p $(dir $@)
	@cat $^ > $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/level_up_banner.png.gbapal: graphics/battle_interface/level_up_banner.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/level_up_banner.png.4bpp: graphics/battle_interface/level_up_banner.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/level_up_banner.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/level_up_banner.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.png.4bpp: graphics/battle_interface/textbox.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.gbapal.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox.gbapal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/textbox_map.bin.lz: graphics/battle_interface/textbox_map.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar_unused.png.4bpp: graphics/battle_interface/hpbar_unused.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar_unused.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar_unused.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window.png.4bpp: graphics/battle_interface/unused_window.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window.png.gbapal: graphics/battle_interface/unused_window.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window.png.gbapal.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window.png.gbapal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/battle_bar.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/battle_bar.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window2.png.4bpp: graphics/battle_interface/unused_window2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window2.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window2.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window2bar.png_num_tiles_5__Wnum_tiles.4bpp: graphics/battle_interface/unused_window2bar.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -num_tiles 5 -Wnum_tiles

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window2bar.png_num_tiles_5__Wnum_tiles.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window2bar.png_num_tiles_5__Wnum_tiles.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_status_bar.png.gbapal: graphics/battle_interface/ball_status_bar.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_display.png.gbapal: graphics/battle_interface/ball_display.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar.png.4bpp: graphics/battle_interface/hpbar.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/expbar.png.4bpp: graphics/battle_interface/expbar.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/status.png.4bpp: graphics/battle_interface/status.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/misc.png.4bpp: graphics/battle_interface/misc.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/hpbar_anim.png.4bpp: graphics/battle_interface/hpbar_anim.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/misc_frameend.png.4bpp: graphics/battle_interface/misc_frameend.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_display.png.4bpp: graphics/battle_interface/ball_display.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_caught_indicator.png.4bpp: graphics/battle_interface/ball_caught_indicator.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/status2.png.4bpp: graphics/battle_interface/status2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/status3.png.4bpp: graphics/battle_interface/status3.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/status4.png.4bpp: graphics/battle_interface/status4.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_frameend.png.4bpp: graphics/battle_interface/healthbox_doubles_frameend.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_frameend_bar.png.4bpp: graphics/battle_interface/healthbox_doubles_frameend_bar.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window3.png.4bpp: graphics/battle_interface/unused_window3.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window3.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window3.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window4.png.4bpp: graphics/battle_interface/unused_window4.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window4.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_window4.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/text.pal.gbapal: graphics/battle_interface/text.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/text.pal.gbapal.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/text.pal.gbapal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/text_pp.pal.gbapal: graphics/battle_interface/text_pp.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_status_bar.png.4bpp: graphics/battle_interface/ball_status_bar.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_status_bar.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/ball_status_bar.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/enemy_mon_shadow.png.4bpp: graphics/battle_interface/enemy_mon_shadow.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/enemy_mon_shadow.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/enemy_mon_shadow.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_singles_player.png_mwidth_8__mheight_8.4bpp: graphics/battle_interface/healthbox_singles_player.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -mwidth 8 -mheight 8

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_singles_player.png_mwidth_8__mheight_8.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_singles_player.png_mwidth_8__mheight_8.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_singles_opponent.png_mwidth_8__mheight_4.4bpp: graphics/battle_interface/healthbox_singles_opponent.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -mwidth 8 -mheight 4

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_singles_opponent.png_mwidth_8__mheight_4.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_singles_opponent.png_mwidth_8__mheight_4.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_player.png_mwidth_8__mheight_4.4bpp: graphics/battle_interface/healthbox_doubles_player.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -mwidth 8 -mheight 4

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_player.png_mwidth_8__mheight_4.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_player.png_mwidth_8__mheight_4.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_opponent.png_mwidth_8__mheight_4.4bpp: graphics/battle_interface/healthbox_doubles_opponent.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -mwidth 8 -mheight 4

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_opponent.png_mwidth_8__mheight_4.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_doubles_opponent.png_mwidth_8__mheight_4.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_safari.png_mwidth_8__mheight_8.4bpp: graphics/battle_interface/healthbox_safari.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -mwidth 8 -mheight 8

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_safari.png_mwidth_8__mheight_8.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/healthbox_safari.png_mwidth_8__mheight_8.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/battle_interface/unused_status_summary.png.4bpp: graphics/battle_interface/unused_status_summary.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/battle_interface.d: src/battle_interface.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_interface.d

$(C_BUILDDIR)/easy_chat.d: src/easy_chat.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/easy_chat.d

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/scroll_indicator.png.4bpp: graphics/easy_chat/scroll_indicator.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/start_select_buttons.png.4bpp: graphics/easy_chat/start_select_buttons.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/interview_frame.png.gbapal: graphics/easy_chat/interview_frame.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/interview_frame.png.4bpp: graphics/easy_chat/interview_frame.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/interview_frame.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/interview_frame.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/text_input_frame_orange.pal.gbapal: graphics/easy_chat/text_input_frame_orange.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/text_input_frame_green.pal.gbapal: graphics/easy_chat/text_input_frame_green.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/text_input_frame.png.4bpp: graphics/easy_chat/text_input_frame.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/text_input_frame.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/text_input_frame.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/title_text.pal.gbapal: graphics/easy_chat/title_text.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/text.pal.gbapal: graphics/easy_chat/text.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/rectangle_cursor.png.gbapal: graphics/easy_chat/rectangle_cursor.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/rectangle_cursor.png.4bpp: graphics/easy_chat/rectangle_cursor.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/rectangle_cursor.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/rectangle_cursor.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/button_window.png.gbapal: graphics/easy_chat/button_window.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/mode.png.4bpp: graphics/easy_chat/mode.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/mode.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/mode.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/mode.png.gbapal: graphics/easy_chat/mode.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/window.png.4bpp: graphics/easy_chat/window.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/window.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/window.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/window.bin.lz: graphics/easy_chat/window.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/button_window.png.4bpp: graphics/easy_chat/button_window.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/button_window.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/button_window.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/triangle_cursor.png.gbapal: graphics/easy_chat/triangle_cursor.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/easy_chat/triangle_cursor.png.4bpp: graphics/easy_chat/triangle_cursor.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/cable_car.d: src/cable_car.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/cable_car.d

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/ground.bin.lz: graphics/cable_car/ground.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/trees.bin.lz: graphics/cable_car/trees.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/bg_mountains.bin.lz: graphics/cable_car/bg_mountains.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/pylon_pole.bin.lz: graphics/cable_car/pylon_pole.bin $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/bg.png.gbapal: graphics/cable_car/bg.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable_car.png.gbapal: graphics/cable_car/cable_car.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/bg.png.4bpp: graphics/cable_car/bg.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/bg.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/bg.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable_car.png.4bpp: graphics/cable_car/cable_car.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable_car.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable_car.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/door.png.4bpp: graphics/cable_car/door.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/door.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/door.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable.png.4bpp: graphics/cable_car/cable.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/cable_car/cable.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_pikachu.png.4bpp: graphics/slot_machine/reel_time_pikachu.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_machine.png.4bpp: graphics/slot_machine/reel_time_machine.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp: $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_pikachu.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_machine.png.4bpp
	@mkdir -p $(dir $@)
	@cat $^ >$@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_gfx.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.gbapal: graphics/slot_machine/menu.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.4bpp: graphics/slot_machine/menu.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/menu.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/1.png.gbapal: graphics/slot_machine/reel_symbols/1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_pikachu.png.gbapal: graphics/slot_machine/reel_time_pikachu.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/shadow.png.gbapal: graphics/slot_machine/shadow.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_machine.png.gbapal: graphics/slot_machine/reel_time_machine.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/smoke.png.gbapal: graphics/slot_machine/smoke.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_explosion/0.png.gbapal: graphics/slot_machine/reel_time_explosion/0.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.gbapal: graphics/slot_machine/digital_display.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/1.png.4bpp: graphics/slot_machine/reel_symbols/1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/2.png.4bpp: graphics/slot_machine/reel_symbols/2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/3.png.4bpp: graphics/slot_machine/reel_symbols/3.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/4.png.4bpp: graphics/slot_machine/reel_symbols/4.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/5.png.4bpp: graphics/slot_machine/reel_symbols/5.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/6.png.4bpp: graphics/slot_machine/reel_symbols/6.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_symbols/7.png.4bpp: graphics/slot_machine/reel_symbols/7.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.4bpp: graphics/slot_machine/digital_display.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/digital_display.png.4bpp $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/0.png.4bpp: graphics/slot_machine/numbers/0.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/1.png.4bpp: graphics/slot_machine/numbers/1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/2.png.4bpp: graphics/slot_machine/numbers/2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/3.png.4bpp: graphics/slot_machine/numbers/3.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/4.png.4bpp: graphics/slot_machine/numbers/4.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/5.png.4bpp: graphics/slot_machine/numbers/5.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/6.png.4bpp: graphics/slot_machine/numbers/6.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/7.png.4bpp: graphics/slot_machine/numbers/7.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/8.png.4bpp: graphics/slot_machine/numbers/8.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/numbers/9.png.4bpp: graphics/slot_machine/numbers/9.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/bolt.png.4bpp: graphics/slot_machine/bolt.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/duck.png.4bpp: graphics/slot_machine/duck.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/smoke.png.4bpp: graphics/slot_machine/smoke.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/0.png.4bpp: graphics/slot_machine/reel_time_numbers/0.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/1.png.4bpp: graphics/slot_machine/reel_time_numbers/1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/2.png.4bpp: graphics/slot_machine/reel_time_numbers/2.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/3.png.4bpp: graphics/slot_machine/reel_time_numbers/3.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/4.png.4bpp: graphics/slot_machine/reel_time_numbers/4.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_numbers/5.png.4bpp: graphics/slot_machine/reel_time_numbers/5.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/large_bolt/0.png.4bpp: graphics/slot_machine/large_bolt/0.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/large_bolt/1.png.4bpp: graphics/slot_machine/large_bolt/1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_explosion/0.png.4bpp: graphics/slot_machine/reel_time_explosion/0.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_explosion/1.png.4bpp: graphics/slot_machine/reel_time_explosion/1.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/shadow.png.4bpp: graphics/slot_machine/shadow.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pika_aura.png.4bpp: graphics/slot_machine/pika_aura.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/reel_time_number_gap.png.4bpp: graphics/slot_machine/reel_time_number_gap.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/flashing_lights_inside.pal.gbapal: graphics/slot_machine/flashing_lights_inside.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/flashing_lights_middle.pal.gbapal: graphics/slot_machine/flashing_lights_middle.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/flashing_lights_outside.pal.gbapal: graphics/slot_machine/flashing_lights_outside.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pokeball_shining_0.pal.gbapal: graphics/slot_machine/pokeball_shining_0.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pokeball_shining_1.pal.gbapal: graphics/slot_machine/pokeball_shining_1.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/slot_machine/pokeball_shining_2.pal.gbapal: graphics/slot_machine/pokeball_shining_2.pal $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

# Generate the complete Trade source family in the build cache.

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/text.pal.gbapal: graphics/trade/text.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/pokeball.png.gbapal: graphics/trade/pokeball.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/pokeball.png.4bpp: graphics/trade/pokeball.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/pokeball_symbol.png.8bpp: graphics/trade/pokeball_symbol.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/unused1.pal.gbapal: graphics/trade/unused1.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba.pal.gbapal: graphics/trade/gba.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/unused2.pal.gbapal: graphics/trade/unused2.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal_none.pal.gbapal: graphics/trade/wireless_signal_none.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon.pal.gbapal: graphics/trade/link_mon.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon_glow.png.4bpp: graphics/trade/link_mon_glow.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon_shadow.png.4bpp: graphics/trade/link_mon_shadow.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/cable_end.png.4bpp: graphics/trade/cable_end.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba_screen.png.4bpp: graphics/trade/gba_screen.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba_affine.png.8bpp: graphics/trade/gba_affine.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/crossing_highlight_wireless.bin.lz: graphics/trade/crossing_highlight_wireless.bin | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal_send.pal.gbapal: graphics/trade/wireless_signal_send.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal_receive.pal.gbapal: graphics/trade/wireless_signal_receive.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.png.4bpp: graphics/trade/wireless_signal.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.png.4bpp | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/wireless_signal.bin.lz: graphics/trade/wireless_signal.bin | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/link_mon_shadow.pal.gbapal: graphics/trade/link_mon_shadow.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba_pal2.pal.gbapal: graphics/trade/gba_pal2.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/gba.png.4bpp: graphics/trade/gba.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/menu.pal.gbapal: graphics/trade/menu.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/cursor.pal.gbapal: graphics/trade/cursor.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/menu.png.4bpp: graphics/trade/menu.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/trade/cursor.png.4bpp: graphics/trade/cursor.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

# Evolution scene and sparkle outputs remain in the build cache.

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_1.pal.gbapal: graphics/evolution_scene/unused_1.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg.png.4bpp: graphics/evolution_scene/bg.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg.png.4bpp | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_inner.bin.lz: graphics/evolution_scene/bg_inner.bin | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_outer.bin.lz: graphics/evolution_scene/bg_outer.bin | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_anim_intro.pal.gbapal: graphics/evolution_scene/bg_anim_intro.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_2.pal.gbapal: graphics/evolution_scene/unused_2.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_3.pal.gbapal: graphics/evolution_scene/unused_3.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/unused_4.pal.gbapal: graphics/evolution_scene/unused_4.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/evolution_scene/bg_anim.pal.gbapal: graphics/evolution_scene/bg_anim.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.gbapal: graphics/misc/evo_sparkle.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.4bpp: graphics/misc/evo_sparkle.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/misc/evo_sparkle.png.4bpp | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

# Generate the complete Berry Blender source family in the build cache.

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.gbapal: graphics/berry_blender/center.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.gbapal: graphics/berry_blender/outer.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/unused.pal.gbapal: graphics/berry_blender/unused.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.8bpp: graphics/berry_blender/center.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.8bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/center.png.8bpp | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.4bpp: graphics/berry_blender/outer.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer.png.4bpp | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/outer_map.bin.lz: graphics/berry_blender/outer_map.bin | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/misc.pal.gbapal: graphics/berry_blender/misc.pal | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/arrow.png.gbapal: graphics/berry_blender/arrow.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/arrow_old.png.4bpp: graphics/berry_blender/arrow_old.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/score_symbols.png.4bpp: graphics/berry_blender/score_symbols.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/particles.png.4bpp: graphics/berry_blender/particles.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/countdown_numbers.png.4bpp: graphics/berry_blender/countdown_numbers.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/start.png.4bpp: graphics/berry_blender/start.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/berry_blender/arrow.png.4bpp: graphics/berry_blender/arrow.png | tools
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/wireless_communication_status_screen.d: src/wireless_communication_status_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/wireless_communication_status_screen.d

$(C_BUILDDIR)/mystery_gift_menu.d: src/mystery_gift_menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/mystery_gift_menu.d

$(C_BUILDDIR)/mystery_gift_view.d: src/mystery_gift_view.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/mystery_gift_view.d

$(C_BUILDDIR)/mystery_gift_scripts.d: src/mystery_gift_scripts.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/mystery_gift_scripts.d

$(C_BUILDDIR)/union_room_chat.d: src/union_room_chat.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/union_room_chat.d

$(C_BUILDDIR)/union_room.d: src/union_room.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/union_room.d

$(C_BUILDDIR)/battle_main.o: src/battle_main.c include/constants/abilities.h include/constants/battle.h include/global.h src/data/text/abilities.h Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_main.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_main.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_main.gen.s

$(C_BUILDDIR)/battle_main.d: src/battle_main.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_main.d

$(C_BUILDDIR)/daycare.o: src/daycare.c include/constants/moves.h include/constants/pokemon.h include/constants/species.h include/global.h include/pokemon.h src/data/pokemon/egg_moves.h Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/daycare.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/daycare.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/daycare.gen.s

$(C_BUILDDIR)/daycare.d: src/daycare.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/daycare.d

$(C_BUILDDIR)/pokemon.d: src/pokemon.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokemon.d

$(C_BUILDDIR)/digit_obj_util.o: src/digit_obj_util.c charmap.txt $(PREPROC) | tools
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/digit_obj_util.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/digit_obj_util.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/digit_obj_util.gen.s

$(C_BUILDDIR)/digit_obj_util.d: src/digit_obj_util.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/digit_obj_util.d

$(C_BUILDDIR)/item_menu.o: src/item_menu.c charmap.txt $(PREPROC) | tools
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/item_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/item_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/item_menu.gen.s

$(C_BUILDDIR)/item_menu.d: src/item_menu.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/item_menu.d

$(C_BUILDDIR)/list_menu.o: src/list_menu.c charmap.txt $(PREPROC) | tools
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/list_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/list_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/list_menu.gen.s

$(C_BUILDDIR)/list_menu.d: src/list_menu.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/list_menu.d

$(C_BUILDDIR)/main_menu.o: src/main_menu.c charmap.txt $(PREPROC) | tools
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(CC) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/main_menu.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/main_menu.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/main_menu.gen.s

$(C_BUILDDIR)/main_menu.d: src/main_menu.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/main_menu.d

$(JP_GRAPHICS_GFX_ROOT)graphics/bag/select_button.png.4bpp: graphics/bag/select_button.png $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/red.pal.gbapal: graphics/interface/red.pal $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/scroll_indicator.png.4bpp: graphics/interface/scroll_indicator.png $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/scroll_indicator.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/interface/scroll_indicator.png.4bpp $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/outline_cursor.png_num_tiles_8__Wnum_tiles.4bpp: graphics/interface/outline_cursor.png $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@ -num_tiles 8 -Wnum_tiles

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/outline_cursor.png_num_tiles_8__Wnum_tiles.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/interface/outline_cursor.png_num_tiles_8__Wnum_tiles.4bpp $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/arrow_cursor.png.4bpp: graphics/interface/arrow_cursor.png $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/arrow_cursor.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/interface/arrow_cursor.png.4bpp $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/main_menu_bg.pal.gbapal: graphics/interface/main_menu_bg.pal $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/interface/main_menu_text.pal.gbapal: graphics/interface/main_menu_text.pal $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/bg0.pal.gbapal: graphics/birch_speech/bg0.pal $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/bg1.pal.gbapal: graphics/birch_speech/bg1.pal $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/bg2.pal.gbapal: graphics/birch_speech/bg2.pal $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/shadow.png.4bpp: graphics/birch_speech/shadow.png $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/shadow.png.4bpp.lz: $(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/shadow.png.4bpp $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/birch_speech/map.bin.lz: graphics/birch_speech/map.bin $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/bag/hm_icon.png.4bpp: graphics/bag/hm_icon.png $(GFX) | tools
	@mkdir -p $(dir $@)
	@$(GFX) $< $@

$(C_BUILDDIR)/ereader_helpers.o: src/ereader_helpers.c Makefile charmap.txt include/trainer_hill.h \
	include/global.h \
	include/constants/easy_chat.h \
	include/constants/items.h \
	include/constants/moves.h \
	include/constants/pokemon.h \
	include/constants/species.h \
	include/constants/trainer_hill.h \
	include/constants/trainers.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/ereader_helpers.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/ereader_helpers.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/ereader_helpers.gen.s

$(C_BUILDDIR)/ereader_helpers.d: src/ereader_helpers.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/ereader_helpers.d

$(C_BUILDDIR)/rtc.o: src/rtc.c Makefile include/rtc.h include/siirtc.h charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/rtc.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/rtc.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/rtc.gen.s

$(C_BUILDDIR)/rtc.d: src/rtc.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/rtc.d

$(C_BUILDDIR)/strings.d: src/strings.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/strings.d

$(C_BUILDDIR)/battle_interface.o: src/battle_interface.c include/strings.h

$(C_BUILDDIR)/tv.o: src/tv.c Makefile charmap.txt include/tv.h include/strings.h
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/tv.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/tv.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/tv.gen.s

$(C_BUILDDIR)/tv.d: src/tv.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/tv.d

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/littleroot.png.4bpp: graphics/door_anims/littleroot.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/birchs_lab.png.4bpp: graphics/door_anims/birchs_lab.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/fallarbor_light_roof.png.4bpp: graphics/door_anims/fallarbor_light_roof.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove.png.4bpp: graphics/door_anims/lilycove.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove_wooden.png.4bpp: graphics/door_anims/lilycove_wooden.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/general.png.4bpp: graphics/door_anims/general.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/poke_center.png.4bpp: graphics/door_anims/poke_center.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/gym.png.4bpp: graphics/door_anims/gym.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/poke_mart.png.4bpp: graphics/door_anims/poke_mart.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/rustboro_tan.png.4bpp: graphics/door_anims/rustboro_tan.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/rustboro_gray.png.4bpp: graphics/door_anims/rustboro_gray.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/oldale.png.4bpp: graphics/door_anims/oldale.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/unused_top.png.4bpp: graphics/door_anims/unused_top.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/unused_bottom.png.4bpp: graphics/door_anims/unused_bottom.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/mauville.png.4bpp: graphics/door_anims/mauville.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/verdanturf.png.4bpp: graphics/door_anims/verdanturf.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/slateport.png.4bpp: graphics/door_anims/slateport.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/dewford.png.4bpp: graphics/door_anims/dewford.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/contest.png.4bpp: graphics/door_anims/contest.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/mossdeep.png.4bpp: graphics/door_anims/mossdeep.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/sootopolis_peaked_roof.png.4bpp: graphics/door_anims/sootopolis_peaked_roof.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/sootopolis.png.4bpp: graphics/door_anims/sootopolis.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/pokemon_league.png.4bpp: graphics/door_anims/pokemon_league.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/pacifidlog.png.4bpp: graphics/door_anims/pacifidlog.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/petalburg_gym.png.4bpp: graphics/door_anims/petalburg_gym.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/cycling_road.png.4bpp: graphics/door_anims/cycling_road.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove_dept_store.png.4bpp: graphics/door_anims/lilycove_dept_store.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/safari_zone.png.4bpp: graphics/door_anims/safari_zone.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/mossdeep_space_center.png.4bpp: graphics/door_anims/mossdeep_space_center.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/cable_club.png.4bpp: graphics/door_anims/cable_club.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/abandoned_ship.png.4bpp: graphics/door_anims/abandoned_ship.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/fallarbor_dark_roof.png.4bpp: graphics/door_anims/fallarbor_dark_roof.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/abandoned_ship_room.png.4bpp: graphics/door_anims/abandoned_ship_room.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove_dept_store_elevator.png.4bpp: graphics/door_anims/lilycove_dept_store_elevator.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower_old.png.4bpp: graphics/door_anims/battle_tower_old.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower_elevator.png.4bpp: graphics/door_anims/battle_tower_elevator.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/unused_battle_frontier.png.4bpp: graphics/door_anims/unused_battle_frontier.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome.png.4bpp: graphics/door_anims/battle_dome.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_factory.png.4bpp: graphics/door_anims/battle_factory.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower.png.4bpp: graphics/door_anims/battle_tower.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_arena.png.4bpp: graphics/door_anims/battle_arena.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_arena_lobby.png.4bpp: graphics/door_anims/battle_arena_lobby.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome_lobby.png.4bpp: graphics/door_anims/battle_dome_lobby.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_palace_lobby.png.4bpp: graphics/door_anims/battle_palace_lobby.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tent.png.4bpp: graphics/door_anims/battle_tent.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome_corridor.png.4bpp: graphics/door_anims/battle_dome_corridor.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower_multi_corridor.png_mwidth_2__mheight_4.4bpp: graphics/door_anims/battle_tower_multi_corridor.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@ -mwidth 2 -mheight 4

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_frontier.png.4bpp: graphics/door_anims/battle_frontier.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_frontier_sliding.png.4bpp: graphics/door_anims/battle_frontier_sliding.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome_pre_battle_room.png.4bpp: graphics/door_anims/battle_dome_pre_battle_room.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tent_interior.png.4bpp: graphics/door_anims/battle_tent_interior.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/trainer_hill_lobby_elevator.png.4bpp: graphics/door_anims/trainer_hill_lobby_elevator.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/trainer_hill_roof_elevator.png.4bpp: graphics/door_anims/trainer_hill_roof_elevator.png $(GFX)
	@mkdir -p $(dir $@)
	$(GFX) $< $@

$(C_BUILDDIR)/fieldmap.o: src/fieldmap.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/fieldmap.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/fieldmap.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/fieldmap.gen.s

$(C_BUILDDIR)/fieldmap.d: src/fieldmap.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/fieldmap.d

$(C_BUILDDIR)/metatile_behavior.o: src/metatile_behavior.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/metatile_behavior.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/metatile_behavior.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/metatile_behavior.gen.s

$(C_BUILDDIR)/metatile_behavior.d: src/metatile_behavior.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/metatile_behavior.d

$(C_BUILDDIR)/field_door.o: src/field_door.c Makefile charmap.txt $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/littleroot.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/birchs_lab.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/fallarbor_light_roof.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove_wooden.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/general.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/poke_center.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/gym.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/poke_mart.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/rustboro_tan.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/rustboro_gray.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/oldale.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/unused_top.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/unused_bottom.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/mauville.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/verdanturf.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/slateport.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/dewford.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/contest.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/mossdeep.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/sootopolis_peaked_roof.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/sootopolis.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/pokemon_league.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/pacifidlog.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/petalburg_gym.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/cycling_road.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove_dept_store.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/safari_zone.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/mossdeep_space_center.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/cable_club.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/abandoned_ship.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/fallarbor_dark_roof.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/abandoned_ship_room.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/lilycove_dept_store_elevator.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower_old.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower_elevator.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/unused_battle_frontier.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_factory.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_arena.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_arena_lobby.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome_lobby.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_palace_lobby.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tent.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome_corridor.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tower_multi_corridor.png_mwidth_2__mheight_4.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_frontier.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_frontier_sliding.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_dome_pre_battle_room.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/battle_tent_interior.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/trainer_hill_lobby_elevator.png.4bpp $(JP_GRAPHICS_GFX_ROOT)graphics/door_anims/trainer_hill_roof_elevator.png.4bpp
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/field_door.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/field_door.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/field_door.gen.s

$(C_BUILDDIR)/field_door.d: src/field_door.c Makefile charmap.txt | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/field_door.d

$(C_BUILDDIR)/libc/reent/impure.o: src/libc/reent/impure.c Makefile src/libc/rom_init.h tools/agbcc-src/libc/include/reent.h tools/agbcc-src/libc/include/sys/reent.h tools/agbcc-src/libc/include/malloc.h tools/agbcc-src/libc/include/_ansi.h

$(C_BUILDDIR)/libc/reent/impure.d: src/libc/reent/impure.c Makefile
	@mkdir -p $(dir $@)
	cpp -M -MT $(C_BUILDDIR)/libc/reent/impure.o -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -x c $< > $@

-include $(C_BUILDDIR)/libc/reent/impure.d

$(C_BUILDDIR)/libc/locale/locale.o: src/libc/locale/locale.c Makefile src/libc/rom_init.h tools/agbcc-src/libc/include/reent.h tools/agbcc-src/libc/include/sys/reent.h tools/agbcc-src/libc/include/malloc.h tools/agbcc-src/libc/include/_ansi.h

$(C_BUILDDIR)/libc/locale/locale.d: src/libc/locale/locale.c Makefile
	@mkdir -p $(dir $@)
	cpp -M -MT $(C_BUILDDIR)/libc/locale/locale.o -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -x c $< > $@

-include $(C_BUILDDIR)/libc/locale/locale.d

$(C_BUILDDIR)/libc/stdlib/mallocr.o: src/libc/stdlib/mallocr.c Makefile src/libc/rom_init.h tools/agbcc-src/libc/include/reent.h tools/agbcc-src/libc/include/sys/reent.h tools/agbcc-src/libc/include/malloc.h tools/agbcc-src/libc/include/_ansi.h

$(C_BUILDDIR)/libc/stdlib/mallocr.d: src/libc/stdlib/mallocr.c Makefile
	@mkdir -p $(dir $@)
	cpp -M -MT $(C_BUILDDIR)/libc/stdlib/mallocr.o -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -x c $< > $@

-include $(C_BUILDDIR)/libc/stdlib/mallocr.d

$(C_BUILDDIR)/libc/libc_rest_0.o: src/libc/libc_rest_0.c Makefile tools/agbcc-src/libc/include/reent.h tools/agbcc-src/libc/include/sys/reent.h tools/agbcc-src/libc/include/malloc.h tools/agbcc-src/libc/include/_ansi.h

$(C_BUILDDIR)/libc/libc_rest_0.d: src/libc/libc_rest_0.c Makefile
	@mkdir -p $(dir $@)
	cpp -M -MT $(C_BUILDDIR)/libc/libc_rest_0.o -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -x c $< > $@

-include $(C_BUILDDIR)/libc/libc_rest_0.d

$(C_BUILDDIR)/libc/libc_rest_2.o: src/libc/libc_rest_2.c Makefile tools/agbcc-src/libc/include/reent.h tools/agbcc-src/libc/include/sys/reent.h tools/agbcc-src/libc/include/malloc.h tools/agbcc-src/libc/include/_ansi.h

$(C_BUILDDIR)/libc/libc_rest_2.d: src/libc/libc_rest_2.c Makefile
	@mkdir -p $(dir $@)
	cpp -M -MT $(C_BUILDDIR)/libc/libc_rest_2.o -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -x c $< > $@

-include $(C_BUILDDIR)/libc/libc_rest_2.d

$(C_BUILDDIR)/battle_tower.d: src/battle_tower.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_tower.d

$(C_BUILDDIR)/battle_tower.o: Makefile charmap.txt

$(C_BUILDDIR)/apprentice.d: src/apprentice.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/apprentice.d

$(C_BUILDDIR)/battle_anim.d: src/battle_anim.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_anim.d

$(C_BUILDDIR)/battle_pyramid_bag.d: src/battle_pyramid_bag.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_pyramid_bag.d

$(C_BUILDDIR)/berry_fix_program.d: src/berry_fix_program.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/berry_fix_program.d

$(C_BUILDDIR)/cable_club.d: src/cable_club.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/cable_club.d

$(C_BUILDDIR)/contest_util.d: src/contest_util.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/contest_util.d

$(C_BUILDDIR)/hall_of_fame.d: src/hall_of_fame.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/hall_of_fame.d

$(C_BUILDDIR)/item_use.d: src/item_use.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/item_use.d

$(C_BUILDDIR)/player_pc.d: src/player_pc.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/player_pc.d

$(C_BUILDDIR)/pokeblock.d: src/pokeblock.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/pokeblock.d

$(C_BUILDDIR)/rayquaza_scene.d: src/rayquaza_scene.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/rayquaza_scene.d

$(C_BUILDDIR)/record_mixing.d: src/record_mixing.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/record_mixing.d

$(C_BUILDDIR)/secret_base.d: src/secret_base.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/secret_base.d

$(C_BUILDDIR)/task.d: src/task.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/task.d

$(C_BUILDDIR)/apprentice.o \
$(C_BUILDDIR)/battle_anim.o \
$(C_BUILDDIR)/battle_pyramid_bag.o \
$(C_BUILDDIR)/berry_crush.o \
$(C_BUILDDIR)/berry_fix_program.o \
$(C_BUILDDIR)/cable_club.o \
$(C_BUILDDIR)/contest.o \
$(C_BUILDDIR)/contest_util.o \
$(C_BUILDDIR)/decoration.o \
$(C_BUILDDIR)/easy_chat.o \
$(C_BUILDDIR)/evolution_scene.o \
$(C_BUILDDIR)/field_specials.o \
$(C_BUILDDIR)/frontier_pass.o \
$(C_BUILDDIR)/hall_of_fame.o \
$(C_BUILDDIR)/intro.o \
$(C_BUILDDIR)/item_menu.o \
$(C_BUILDDIR)/item_use.o \
$(C_BUILDDIR)/main_menu.o \
$(C_BUILDDIR)/player_pc.o \
$(C_BUILDDIR)/pokeblock.o \
$(C_BUILDDIR)/pokedex.o \
$(C_BUILDDIR)/pokemon_summary_screen.o \
$(C_BUILDDIR)/rayquaza_scene.o \
$(C_BUILDDIR)/record_mixing.o \
$(C_BUILDDIR)/roulette.o \
$(C_BUILDDIR)/secret_base.o \
$(C_BUILDDIR)/shop.o \
$(C_BUILDDIR)/start_menu.o \
$(C_BUILDDIR)/task.o: include/task.h Makefile

$(C_BUILDDIR)/sprite.d: src/sprite.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/sprite.d

$(C_BUILDDIR)/use_pokeblock.d: src/use_pokeblock.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/use_pokeblock.d

$(C_BUILDDIR)/berry_blender.o \
$(C_BUILDDIR)/intro.o \
$(C_BUILDDIR)/rayquaza_scene.o \
$(C_BUILDDIR)/roulette.o \
$(C_BUILDDIR)/sprite.o \
$(C_BUILDDIR)/use_pokeblock.o: include/sprite.h Makefile

$(C_BUILDDIR)/battle_pyramid.d: src/battle_pyramid.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_pyramid.d

$(C_BUILDDIR)/palette.d: src/palette.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/palette.d

$(C_BUILDDIR)/battle_anim.o \
$(C_BUILDDIR)/battle_factory_screen.o \
$(C_BUILDDIR)/battle_pyramid.o \
$(C_BUILDDIR)/contest.o \
$(C_BUILDDIR)/evolution_graphics.o \
$(C_BUILDDIR)/evolution_scene.o \
$(C_BUILDDIR)/intro.o \
$(C_BUILDDIR)/palette.o \
$(C_BUILDDIR)/pokedex.o \
$(C_BUILDDIR)/pokedex_area_screen.o \
$(C_BUILDDIR)/pokemon_storage_system.o \
$(C_BUILDDIR)/region_map.o: include/palette.h Makefile

$(C_BUILDDIR)/window.d: src/window.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/window.d

$(C_BUILDDIR)/window.o: src/window.c include/window.h Makefile

$(C_BUILDDIR)/bg.d: src/bg.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/bg.d

$(C_BUILDDIR)/bg.o: src/bg.c include/bg.h Makefile

$(C_BUILDDIR)/dma3_manager.d: src/dma3_manager.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/dma3_manager.d

$(C_BUILDDIR)/dma3_manager.o: src/dma3_manager.c include/dma3.h Makefile

$(C_BUILDDIR)/gpu_regs.d: src/gpu_regs.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/gpu_regs.d

$(C_BUILDDIR)/gpu_regs.o: src/gpu_regs.c include/gpu_regs.h Makefile

$(C_BUILDDIR)/librfu_rfu.d: src/librfu_rfu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/librfu_rfu.d

$(C_BUILDDIR)/librfu_rfu.o: src/librfu_rfu.c include/librfu.h Makefile

$(C_BUILDDIR)/script.d: src/script.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/script.d

$(C_BUILDDIR)/script.o: src/script.c include/script.h Makefile

$(C_BUILDDIR)/mystery_event_script.d: src/mystery_event_script.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/mystery_event_script.d

$(C_BUILDDIR)/mystery_event_script.o: src/mystery_event_script.c include/mystery_event_script.h Makefile

$(C_BUILDDIR)/scrcmd.d: src/scrcmd.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/scrcmd.d

$(C_BUILDDIR)/scrcmd.o: src/scrcmd.c include/script.h Makefile

$(C_BUILDDIR)/graphics.o: charmap.txt Makefile

$(C_BUILDDIR)/frontier_util.d: src/frontier_util.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/frontier_util.d

$(C_BUILDDIR)/frontier_util.o: src/frontier_util.c include/frontier_util.h include/strings.h Makefile

$(C_BUILDDIR)/battle_pike.d: src/battle_pike.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/battle_pike.d

$(C_BUILDDIR)/battle_pike.o: src/battle_pike.c include/battle_pike.h Makefile

$(C_BUILDDIR)/battle_factory.d: src/battle_factory.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/battle_factory.d

$(C_BUILDDIR)/battle_factory.o: src/battle_factory.c include/battle_factory.h Makefile

# Complete Battle Arena header and signed-rating table dependencies.
$(C_BUILDDIR)/battle_arena.o: Makefile

$(C_BUILDDIR)/battle_arena.d: src/battle_arena.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/battle_arena.d

# Shared C text owner and full header/source dependency chains.
$(C_BUILDDIR)/field_region_map.d: src/field_region_map.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/field_region_map.d

$(C_BUILDDIR)/field_region_map.o: Makefile

$(C_BUILDDIR)/lilycove_lady.d: src/lilycove_lady.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/lilycove_lady.d

$(C_BUILDDIR)/lilycove_lady.o: Makefile charmap.txt

$(C_BUILDDIR)/option_menu.d: src/option_menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/option_menu.d

$(C_BUILDDIR)/option_menu.o: Makefile

$(C_BUILDDIR)/pokenav_match_call_list.d: src/pokenav_match_call_list.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/pokenav_match_call_list.d

$(C_BUILDDIR)/pokenav_match_call_list.o: Makefile

$(C_BUILDDIR)/trainer_hill.d: src/trainer_hill.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/trainer_hill.d

$(C_BUILDDIR)/trainer_hill.o: Makefile

$(C_BUILDDIR)/walda_phrase.d: src/walda_phrase.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -I include -I "" $<

-include $(C_BUILDDIR)/walda_phrase.d

$(C_BUILDDIR)/walda_phrase.o: Makefile

$(C_BUILDDIR)/wallclock.o: Makefile charmap.txt

# Rebuild editable native graphic sources through the actual resource cache.

$(C_BUILDDIR)/battle_anim_effects_3.o: src/battle_anim_effects_3.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/battle_anim_effects_3.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/battle_anim_effects_3.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/battle_anim_effects_3.gen.s

$(C_BUILDDIR)/battle_anim_effects_3.d: src/battle_anim_effects_3.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/battle_anim_effects_3.d

$(C_BUILDDIR)/battle_anim_effects_3.o: Makefile charmap.txt

$(C_BUILDDIR)/berry_tag_screen.o: src/berry_tag_screen.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/berry_tag_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/berry_tag_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/berry_tag_screen.gen.s

$(C_BUILDDIR)/berry_tag_screen.d: src/berry_tag_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/berry_tag_screen.d

$(C_BUILDDIR)/berry_tag_screen.o: Makefile charmap.txt

$(C_BUILDDIR)/contest.o: Makefile charmap.txt

$(C_BUILDDIR)/graphics.o: Makefile charmap.txt

$(C_BUILDDIR)/menu.d: src/menu.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/menu.d

$(C_BUILDDIR)/menu.o: Makefile charmap.txt

$(C_BUILDDIR)/pokemon_summary_screen.o: Makefile charmap.txt

$(C_BUILDDIR)/save_failed_screen.o: src/save_failed_screen.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/save_failed_screen.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/save_failed_screen.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/save_failed_screen.gen.s

$(C_BUILDDIR)/save_failed_screen.d: src/save_failed_screen.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/save_failed_screen.d

$(C_BUILDDIR)/save_failed_screen.o: Makefile charmap.txt

$(C_BUILDDIR)/text_window.d: src/text_window.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/text_window.d

$(C_BUILDDIR)/text_window.o: Makefile charmap.txt

$(C_BUILDDIR)/util.o: src/util.c Makefile charmap.txt
	@mkdir -p $(dir $@)
	@set -o pipefail; { $(CPP) $(CPPFLAGS) -P -x c $< | $(PREPROC) -i -g $(JP_GRAPHICS_GFX_ROOT) $< charmap.txt | $(or $(CC1),$(CC)) $(CFLAGS) -o - -; } > $(C_BUILDDIR)/util.gen.s
	@awk '/^\.Lfe[0-9]+:/{print "\t.align\t2, 0"} {print}' $(C_BUILDDIR)/util.gen.s | $(AS) $(ASFLAGS) -o $@ -
	@rm -f $(C_BUILDDIR)/util.gen.s

$(C_BUILDDIR)/util.d: src/util.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/util.d

$(C_BUILDDIR)/util.o: Makefile charmap.txt

$(C_BUILDDIR)/braille.d: src/braille.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/braille.d

$(C_BUILDDIR)/berry_fix_graphics.d: src/berry_fix_graphics.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

-include $(C_BUILDDIR)/berry_fix_graphics.d

$(C_BUILDDIR)/graphics.o: src/data/graphics/berry_fix.h
$(C_BUILDDIR)/berry_fix_graphics.o: src/berry_fix_graphics.c include/graphics.h Makefile

# Complete C dependency coverage; existing module-specific rules take precedence.
$(C_BUILDDIR)/%.d: src/%.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

$(C_BUILDDIR)/libisagbprn_a.d $(C_BUILDDIR)/libisagbprn_putc.d $(C_BUILDDIR)/libisagbprn_b.d: src/libisagbprn.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

$(C_BUILDDIR)/field_player_avatar_tail.d: src/field_player_avatar.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

$(C_BUILDDIR)/pokenav_conditions_gfx_tail.d: src/pokenav_conditions_gfx.c Makefile | tools
	@mkdir -p $(dir $@)
	$(SCANINC) -M $@ -g $(JP_GRAPHICS_GFX_ROOT) -I include -I "" $<

# Preserve the original newlib preprocessing environment for its dependencies.
$(C_BUILDDIR)/libc/%.d: src/libc/%.c Makefile | tools
	@mkdir -p $(dir $@)
	cpp -M -MT $(patsubst %.d,%.o,$@) -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -nostdinc -undef -x c $< > $@

$(C_BUILDDIR)/libc/mprec.d: src/libc/mprec.c Makefile | tools
	@mkdir -p $(dir $@)
	cpp -M -MT $(patsubst %.d,%.o,$@) -MT $@ -I tools/agbcc-src/libc/include -I tools/agbcc-src/ginclude -I tools/agbcc-src/libc/stdlib -D__IEEE_LITTLE_ENDIAN -nostdinc -undef -x c $< > $@

-include $(filter-out $(MAKEFILE_LIST),$(C_DEPFILES))
