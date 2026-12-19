# The runtime and native GEMlib archive must be built from the same ptOS tree.
PTOS_ARCH ?= x32
PTOS ?= ../pTOS
PTOS_ROOT := $(abspath $(PTOS))
PTOS_OUTPUT := build/ptos-$(PTOS_ARCH)
PTOS_GEMLIB := $(PTOS_ROOT)/lib/gemlib

PTOS_TRIPLE_m68k = m68k-unknown-ptos-prgelf
PTOS_TRIPLE_arm = arm-unknown-ptos-elf
PTOS_TRIPLE_x32 = x86_64-unknown-ptos-elfx32
PTOS_TRIPLE := $(PTOS_TRIPLE_$(PTOS_ARCH))
ifeq ($(PTOS_TRIPLE),)
$(error PTOS_ARCH must be m68k, arm or x32)
endif

PTOS_CC ?= $(PTOS_TRIPLE)-gcc
PTOS_ABI_m68k = -m68020 -mlra
PTOS_ABI_arm = -march=armv6k -marm -mfpu=vfp -mfloat-abi=hard
PTOS_ABI_x32 = -mx32
PTOS_ELF_m68k = -Wl,-z,max-page-size=4096,-z,common-page-size=4096,--build-id=none
PTOS_ELF_arm = -Wl,-z,noexecstack,--no-enum-size-warning
PTOS_ELF_x32 = -Wl,-m,elf32_x86_64,-z,noexecstack
PTOS_BASE = $(if $(filter x32,$(PTOS_ARCH)),0x400000,0x401000)
PTOS_LIB_m68k = M68K
PTOS_LIB_arm = ARM
PTOS_LIB_x32 = X32
PTOS_INTERP = /GEMSYS/LIB/$(PTOS_LIB_$(PTOS_ARCH))/LD.SO

PTOS_CFLAGS = $(PTOS_ABI_$(PTOS_ARCH)) $(OPTS) -std=gnu99 -fno-short-enums -fPIC -ffreestanding \
	-fno-stack-protector -fvisibility=hidden -Wall -Wextra
PTOS_INCLUDES = -I$(PTOS_GEMLIB)/ptos -I$(PTOS_ROOT)/lib/pt-libc/include \
	-idirafter $(PTOS_ROOT)/include -idirafter $(PTOS_ROOT) -idirafter $(PTOS_ROOT)/include/arch/$(if $(filter x32,$(PTOS_ARCH)),x86_64,$(PTOS_ARCH))

PTOS_CRT := $(PTOS_ROOT)/obj/pt-libc-build/objs/elfcrt0.o
PTOS_GEM := $(PTOS_ROOT)/obj/gemlib/$(PTOS_ARCH)/libgem.a
PTOS_AES := $(PTOS_ROOT)/obj/libaes/libaes.so
PTOS_VDI := $(PTOS_ROOT)/obj/libvdi/libvdi.so
PTOS_LIBC := $(PTOS_ROOT)/obj/pt-libc-build/shared/$(PTOS_TRIPLE)/libc.so
PTOS_CMPT := $(PTOS_ROOT)/obj/pt-libc-build/cmpt/$(PTOS_TRIPLE)
PTOS_LDSO := $(PTOS_ROOT)/obj/ldso/ld.so

PTOS_SRCS = $(filter-out rsc_load.c library/utility/nf_ops.c library/utility/nf_shutd.c,$(filter %.c,$(SRCS))) ptos/compat.c
PTOS_OBJS = $(addprefix $(PTOS_OUTPUT)/,$(PTOS_SRCS:.c=.o))
PTOS_VDI_NAMES = v_bar v_clsvwk v_curtext v_enter_cur v_exit_cur v_gtext v_hide_c \
	v_opnvwk v_pline v_show_c vq_color vq_extnd vq_mouse vqt_attributes vqt_extent \
	vqt_fontinfo vqt_name vqt_width vr_recfl vro_cpyfm vs_clip vs_color vsf_color \
	vsf_interior vsf_perimeter vsf_style vsl_color vsl_ends vsl_type vsl_udsty \
	vsl_width vst_alignment vst_color vst_effects vst_font vst_load_fonts vst_point \
	vst_rotation vst_unload_fonts vswr_mode vsm_height vrt_cpyfm vdi_dummy vdi_str2array
PTOS_VDI_OBJS = $(addprefix $(PTOS_OUTPUT)/vdi/,$(addsuffix .o,$(PTOS_VDI_NAMES)))

.PHONY: ptos ptos-clean
ptos: $(PTOS_OUTPUT)/DESKTOP.PRG $(addprefix $(PTOS_OUTPUT)/,desktop.rsc icons.rsc cicons.rsc)

ptos-clean:
	$(RM) -r $(PTOS_OUTPUT)

$(PTOS_OUTPUT)/DESKTOP.PRG: $(PTOS_OBJS) $(PTOS_VDI_OBJS) $(PTOS_CRT) $(PTOS_GEM) $(PTOS_AES) $(PTOS_VDI) $(PTOS_LIBC) $(PTOS_LDSO)
	$(PTOS_CC) $(PTOS_ABI_$(PTOS_ARCH)) $(PTOS_ELF_$(PTOS_ARCH)) -nostdlib -no-pie \
		-Wl,--hash-style=sysv,-z,now,-e,_start,--dynamic-linker,$(PTOS_INTERP),-Ttext-segment=$(PTOS_BASE) \
		-Wl,-rpath-link,$(PTOS_CMPT):$(dir $(PTOS_LDSO)):$(dir $(PTOS_VDI)) \
		-o $@ $(PTOS_CRT) $(PTOS_OBJS) $(PTOS_VDI_OBJS) $(PTOS_GEM) $(PTOS_AES) $(PTOS_VDI) $(PTOS_LIBC) -lgcc

$(PTOS_OUTPUT)/vdi/%.o: $(PTOS_GEMLIB)/%.c
	@mkdir -p $(@D)
	$(PTOS_CC) $(PTOS_CFLAGS) -D__NO_INLINE__ -I$(PTOS_GEMLIB) -I$(PTOS_ROOT)/lib/vdi/include \
		-I$(PTOS_ROOT)/lib/pt-libc/include -MMD -MP -c $< -o $@

$(PTOS_OUTPUT)/%.o: %.c
	@mkdir -p $(@D)
	$(PTOS_CC) $(PTOS_CFLAGS) $(INCLUDES) -I$(srcdir) $(PTOS_INCLUDES) \
		-DTERADESK_PTOS -DAES_LEGACY_API -MMD -MP -c $< -o $@

$(PTOS_OUTPUT)/xfilesys.o: $(PTOS_ROOT)/include/drive_abi.h

$(PTOS_OUTPUT)/%.rsc: %.rsc
	@mkdir -p $(@D)
	cp $< $@

-include $(PTOS_OBJS:.o=.d) $(PTOS_VDI_OBJS:.o=.d)
