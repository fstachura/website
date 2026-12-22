################################################################################
#
# xserver_xorg-server-custom
#
################################################################################

XSERVER_XORG_SERVER_CUSTOM_VERSION = 21.1.24
XSERVER_XORG_SERVER_CUSTOM_SOURCE = xorg-server-$(XSERVER_XORG_SERVER_CUSTOM_VERSION).tar.xz
XSERVER_XORG_SERVER_CUSTOM_SITE = https://xorg.freedesktop.org/archive/individual/xserver
XSERVER_XORG_SERVER_CUSTOM_LICENSE = MIT
XSERVER_XORG_SERVER_CUSTOM_LICENSE_FILES = COPYING
XSERVER_XORG_SERVER_CUSTOM_CPE_ID_VENDOR = x.org
XSERVER_XORG_SERVER_CUSTOM_CPE_ID_PRODUCT = x_server
XSERVER_XORG_SERVER_CUSTOM_SELINUX_MODULES = xdg xserver
XSERVER_XORG_SERVER_CUSTOM_INSTALL_STAGING = YES

XSERVER_XORG_SERVER_CUSTOM_DEPENDENCIES = \
	xutil_util-macros \
	xlib_libX11 \
	xlib_libXau \
	xlib_libXdmcp \
	xlib_libXext \
	xlib_libXfixes \
	xlib_libXfont2 \
	xlib_libXi \
	xlib_libXrender \
	xlib_libXres \
	xlib_libXft \
	xlib_libXcursor \
	xlib_libXinerama \
	xlib_libXrandr \
	xlib_libXdamage \
	xlib_libXxf86vm \
	xlib_libxkbfile \
	xlib_libxcvt \
	xlib_xtrans \
	xdata_xbitmaps \
	xorgproto \
	xkeyboard-config \
	pixman \
	mcookie \
	host-pkgconf

# We force -O2 regardless of the optimization level chosen by the
# user, as the X.org server is known to trigger some compiler bugs at
# -Os on several architectures.
XSERVER_XORG_SERVER_CUSTOM_CONF_OPTS = \
	--enable-static \
	--disable-config-hal \
	--enable-record \
	--disable-xnest \
	--disable-unit-tests \
	--with-builder-addr=buildroot@buildroot.org \
	CFLAGS="$(TARGET_CFLAGS) -I$(STAGING_DIR)/usr/include/pixman-1 -O3" \
	--with-fontrootdir=/usr/share/fonts/X11/ \
	--disable-xephyr \
	--disable-xvfb \
	--without-systemd-daemon \
	--disable-systemd-logind \
	--enable-xorg \
	--disable-libdrm --disable-dri --disable-dri2 --disable-dri3 \
	--disable-kdrive \
	--disable-glx \
	--disable-config-udev-kms --disable-config-udev \
	--disable-xvmc \
	--disable-libunwind \
	--disable-composite \
	--disable-glamor \
	--disable-screensaver \
	--with-sha1=libsha1 \
	--disable-int10-module \
	--disable-xdmcp \
	--disable-xdm-auth-1 \
	--disable-vgahw

# make the build a bit more static
# TODO benchmark
# TODO? http://146.190.13.172/articles/static-x-server/
EXTRA_LIBS = -lxcvt -l:libsha1.a -l:libpixman-1.a -l:libXfont2.a -l:libXau.a -l:libxshmfence.a -l:libXau.a -l:libxcb.a -l:libfreetype.a -l:libpng16.a -lz -l:libfontenc.a
XSERVER_XORG_SERVER_CUSTOM_CONF_ENV = XSERVERCFLAGS_LIBS="-Bstatic $(EXTRA_LIBS)" XSERVERLIBS_LIBS="-Bstatic $(EXTRA_LIBS)"

ifeq ($(BR2_PACKAGE_FREETYPE),y)
XSERVER_XORG_SERVER_CUSTOM_DEPENDENCIES += freetype
endif

XSERVER_XORG_SERVER_CUSTOM_DEPENDENCIES += xlib_libxshmfence

XSERVER_XORG_SERVER_CUSTOM_DEPENDENCIES += libsha1

# Install the init script only when neither nodm nor xdm are enabled, as
# they would be responsible for starting the server.
ifeq ($(BR2_PACKAGE_NODM)$(BR2_PACKAGE_XAPP_XDM),)
define XSERVER_XORG_SERVER_CUSTOM_INSTALL_INIT_SYSV
	$(INSTALL) -D -m 755 package/x11r7/xserver_xorg-server/S40xorg \
		$(TARGET_DIR)/etc/init.d/S40xorg
endef
endif

$(eval $(autotools-package))
