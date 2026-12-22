################################################################################
#
# xapp_xinit
#
################################################################################

XAPP_XINIT_CUSTOM_VERSION = 1.4.4
XAPP_XINIT_CUSTOM_SOURCE = xinit-$(XAPP_XINIT_CUSTOM_VERSION).tar.xz
XAPP_XINIT_CUSTOM_SITE = https://xorg.freedesktop.org/archive/individual/app
XAPP_XINIT_CUSTOM_DEPENDENCIES = xapp_xauth xlib_libX11
XAPP_XINIT_CUSTOM_LICENSE = MIT
XAPP_XINIT_CUSTOM_LICENSE_FILES = COPYING
XAPP_XINIT_CUSTOM_CONF_OPTS = MCOOKIE=/usr/bin/mcookie

$(eval $(autotools-package))
