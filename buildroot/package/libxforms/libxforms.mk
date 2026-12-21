################################################################################
#
# libxforms
#
################################################################################

LIBXFORMS_VERSION = 2c1a9f151baf50887a517280645ec23379fb96f8
LIBXFORMS_SITE = https://git.savannah.gnu.org/git/xforms.git
LIBXFORMS_SITE_METHOD = git
LIBXFORMS_LICENSE = GPL-2.0+
LIBXFORMS_LICENSE_FILES = COPYING.LIB

LIBXFORMS_DEPENDENCIES = libjpeg xlib_libXpm
LIBXFORMS_AUTORECONF = YES
LIBXFORMS_INSTALL_STAGING = YES

define LIBXFORMS_INSTALL_CMDS
	$(TARGET_MAKE_ENV) $(MAKE1) -C $(@D) install DESTDIR=$(STAGING_DIR)
endef

$(eval $(autotools-package))
