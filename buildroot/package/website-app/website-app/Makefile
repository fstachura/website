CC=gcc
CFLAGS=
INSTALL=install
INSTALL_DIR=/usr/bin

website: website.c
	$(CC) $(CFLAGS) website.c -lforms -o website

install: website
	$(INSTALL) -p website $(INSTALL_DIR)

all: website
