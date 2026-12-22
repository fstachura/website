################################################################################
#
# xdriver_xf86-input-evdev-noudev
#
################################################################################

XDRIVER_XF86_INPUT_EVDEV_NOUDEV_VERSION = 2.11.0
XDRIVER_XF86_INPUT_EVDEV_NOUDEV_SOURCE = xf86-input-evdev-$(XDRIVER_XF86_INPUT_EVDEV_VERSION).tar.xz
XDRIVER_XF86_INPUT_EVDEV_NOUDEV_SITE = https://xorg.freedesktop.org/archive/individual/driver
XDRIVER_XF86_INPUT_EVDEV_NOUDEV_LICENSE = MIT
XDRIVER_XF86_INPUT_EVDEV_NOUDEV_LICENSE_FILES = COPYING
XDRIVER_XF86_INPUT_EVDEV_NOUDEV_AUTORECONF = YES

XDRIVER_XF86_INPUT_EVDEV_NOUDEV_DEPENDENCIES = \
	host-pkgconf \
	libevdev \
	mtdev \
	xorgproto \
	xserver_xorg-server-custom \
	libudev

$(eval $(autotools-package))
