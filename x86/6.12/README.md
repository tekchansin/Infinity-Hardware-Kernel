# Infinity CoreOS — x86 kernel, 6.12 series

Linux 6.12 LTS from kernel.org (exact version: `VERSION`), configured from Debian's own config and cut down to a music appliance: it serves music
over wired LAN and plays a USB DAC. Every driver it needs is built in (no modules at boot).

| File | What it is |
|---|---|
| `VERSION` | the kernel.org version built |
| `debian-6.12.113.config` | Debian's config for 6.12.113, as shipped (`make olddefconfig` carries it to `VERSION`) |
| `reference-box-lsmod.txt` | the modules a reference Intel N150 mini PC had loaded under Debian |
| `make-base.sh` → `linux-base.config` | Debian's config cut to those modules, built in (`localyesconfig`) |
| `no-sign.config` | no module signing / lockdown (Debian's keys are not in the tree) |
| `debug-off.config` | kernel debugging off |
| `no-swap.config` | no swap, no zram |
| `slim.config` | subsystems not needed (virtualisation, netfilter, GPU, board audio, Bluetooth …) |
| `need.config` | what must be built in: Ethernet (Realtek, Intel, Aquantia), USB + USB audio, disks (USB, SATA, NVMe), filesystems |
| `patches/*.patch` | our kernel patches, one reason in each header |

## Build

```sh
tar -xf linux-$(cat x86/6.12/VERSION).tar.xz && cd linux-$(cat x86/6.12/VERSION)
for p in ../x86/6.12/patches/*.patch; do patch -p1 < "$p"; done
X=../x86/6.12
KCONFIG_CONFIG=.config scripts/kconfig/merge_config.sh -m $X/linux-base.config \
    $X/no-sign.config $X/debug-off.config $X/no-swap.config $X/slim.config $X/need.config
make olddefconfig
make -j"$(nproc)" bzImage
```

Firmware (Realtek Ethernet / Wi-Fi) comes from
[linux-firmware](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git).
