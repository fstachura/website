################################################################################
#
# xdriver_xf86-video-fbdev-custom
#
################################################################################

XDRIVER_XF86_VIDEO_FBDEV_CUSTOM_VERSION = 0.5.1
XDRIVER_XF86_VIDEO_FBDEV_CUSTOM_SOURCE = xf86-video-fbdev-$(XDRIVER_XF86_VIDEO_FBDEV_VERSION).tar.xz
XDRIVER_XF86_VIDEO_FBDEV_CUSTOM_SITE = https://xorg.freedesktop.org/releases/individual/driver
XDRIVER_XF86_VIDEO_FBDEV_CUSTOM_LICENSE = MIT
XDRIVER_XF86_VIDEO_FBDEV_CUSTOM_LICENSE_FILES = COPYING
XDRIVER_XF86_VIDEO_FBDEV_CUSTOM_DEPENDENCIES = xserver_xorg-server-custom xorgproto

$(eval $(autotools-package))
