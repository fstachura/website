################################################################################
#
# libxforms
#
################################################################################

WEBSITE_APP_VERSION = 1.0
WEBSITE_APP_SITE = $(BR2_EXTERNAL_FBSTC_PATH)/package/website-app/website-app
WEBSITE_APP_SITE_METHOD = local
WEBSITE_APP_LICENSE = GPL-3.0
WEBSITE_APP_LICENSE_FILES = LICENSE

WEBSITE_APP_DEPENDENCIES = libxforms

WEBSITE_APP_CFLAGS += -I$(STAGING_DIR)/usr/include/

define WEBSITE_APP_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D) \
		CC="$(TARGET_CC)" all
endef

define WEBSITE_APP_INSTALL_TARGET_CMDS
	echo ASDASDD $(TARGET_DIR)
	$(TARGET_MAKE_ENV) $(MAKE) INSTALL_DIR="$(TARGET_DIR)/usr/bin" -C $(@D) install
endef

$(eval $(generic-package))
