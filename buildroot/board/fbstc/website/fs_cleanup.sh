#!/bin/sh

rm -rf $1/usr/lib/python3.14
rm -rf $1/usr/lib/libstdc++.so.6.0.34*

rm -f $1/etc/init.d/S01syslogd
rm -f $1/etc/init.d/S02klogd
rm -f $1/etc/init.d/S02sysctl
rm -f $1/etc/init.d/S10udev
rm -f $1/etc/init.d/S11modules

rm -rf $1/usr/share/fonts/X11/cyrillic/
rm -rf $1/usr/share/fonts/X11/misc/

# statically compiled into xorg and nothing else depends on this
# WARNING may break other packages
rm -f $1/usr/lib/libXfont2.so*
rm -f $1/usr/lib/libfontenc.so*
rm -f $1/usr/lib/libxshmfence.so*
