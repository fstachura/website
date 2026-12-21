################################################################################
#
# riscv-pk-tinyemu
#
################################################################################

RISCV_PK_TINYEMU_VERSION = ac2c910b18c3e36cfd85080472e78ad2fe484325
RISCV_PK_TINYEMU_SITE = https://github.com/riscv-software-src/riscv-pk.git
RISCV_PK_TINYEMU_SITE_METHOD = git

RISCV_PK_TINYEMU_INSTALL_IMAGES = YES
RISCV_PK_TINYEMU_INSTALL_TARGET = NO

RISCV_PK_TINYEMU_CFLAGS += -fno-stack-protector
RISCV_PK_TINYEMU_SUBDIR = build

define RISCV_PK_TINYEMU_CONFIGURE_SYMLINK
	mkdir -p $(@D)/build
	ln -sf ../configure $(@D)/build/configure
endef
RISCV_PK_TINYEMU_PRE_CONFIGURE_HOOKS += RISCV_PK_TINYEMU_CONFIGURE_SYMLINK

define RISCV_PK_TINYEMU_INSTALL_IMAGES_CMDS
	$(TARGET_OBJCOPY) -O binary $(@D)/build/bbl $(BINARIES_DIR)/bbl.bin
endef

$(eval $(autotools-package))
