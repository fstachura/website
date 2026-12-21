TinyEMU with patches to work with Linux 6.18.66 and Buildroot 2026.11

TinyEMU code by Fabrice Bellard taken from https://bellard.org/tinyemu/
riscv-pk patches by Fabrice Bellard, taken from https://bellard.org/tinyemu/diskimage-linux-riscv-2018-09-23.tar.gz (see patches/riscv-pk.diff)

Some changes might have been also taken from the following repositories:
* https://github.com/drorgl/buildroot-tinyemu, https://github.com/drorgl/esp32-tinyemu (https://blog.drorgluska.com/2022/07/risc-v-linux-on-esp32.html)
* https://github.com/fernandotcl/TinyEMU
* https://github.com/michaelforney/tinyemu

# Fixed issues

* Kernel hangs during boot - see notes/linux-bisect-unaligned-access, unaligned_access.patch, check_unaligned_access_all_cpus is either too slow, or causes a hang
    * replaced with a config option in later linux versions
* Kernel hangs after boot - see tinyemu/riscv_machine.c:649, notes/linux-bisect-mm-hang, linux probably started overwriting firmware, fixed by adding more memory to reserved-memory in dtb
* System hangs after boot - some applications were waiting for higher entropy, fixed after adding haveged to system from buildroot
* Sleep never finishes, time does not progress - fixed by implementing rdtime csr read in emulator. probably should've been handled by bbl/pk, but for some reason isn't. clock is still weird, but at least it progresses.
* Sleep never finishes but time progresses - rdtime csr has to return the same time as clint mtime
* Emscripten issues - `-O0` adds asserts, js functions called from c needed `__sig` entries
    * `EMSCRIPTEN` define was replaced with `__EMSCRIPTEN__` in newer versions (strict mode is enabled by default?)

# Setup notes

## TinyEMU

To build native TinyEMU: `make`

FS_NET support has been disabled for now, it is not compatible with latest curl.

### emscripten

To build js/wasm TinyEMU: `make -f Makefile.js`

Tested with emscripten 7.0.2.

## Buildroot

Image, kernel, and riscv-pk can be built with Buildroot 2026.11. `buildroot` directory of this repo contains a br2-external tree.

* `make BR2_EXTERNAL=../website/buildroot fbstc_defconfig` to load 64-bit config (`fbstc_32_defconfig` for 32-bit)
* `make BR2_EXTERNAL=../website/buildroot` to build

The kernel has to be manually converted for TinyEMU compatibility:

```
./output/host/bin/riscv64-linux-objcopy ./output/images/vmlinux -O binary ./kernel-riscv64.bin
```

## Split rootfs

To split rootfs image into smaller files that can be fetched on demand:

```
make splitimg
./splitimg rootfs-image ./rootfs-image-dir
```

In TinyEMU config, drive0.file should be set to `root-riscv64/blk.txt` (same directory as above).
JS TinyEMU seems to only support whole drives.

