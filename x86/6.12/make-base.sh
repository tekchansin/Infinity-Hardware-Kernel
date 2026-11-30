#!/bin/sh
# linux-base.config = Debian's config for this series (debian-*.config) cut down to the drivers the reference
# box had loaded (reference-box-lsmod.txt), those built in (localyesconfig). The fragments are then merged over it.
# Run again when the base changes: a new VERSION, a new Debian config, a new lsmod.
#   ./make-base.sh          on Linux with make, gcc, flex, bison, bc, perl, wget, xz
#   DL=<dir> ./make-base.sh  where the kernel tarball is kept (default .dl/ here)
set -e
cd "$(dirname "$0")"; D=$PWD
KV=$(cat VERSION)
T=${DL:-$D/.dl}/linux-$KV.tar.xz
mkdir -p "$(dirname "$T")"
[ -f "$T" ] || { wget -q -O "$T.part" https://cdn.kernel.org/pub/linux/kernel/v${KV%%.*}.x/linux-$KV.tar.xz && mv "$T.part" "$T"; }
S=$(mktemp -d); trap 'rm -rf "$S"' EXIT
tar -xJf "$T" -C "$S" --strip-components=1
cd "$S"
cp "$D"/debian-*.config .config
# Debian signs with its own certificates (not in the tree): blank them so the config builds at all
scripts/config --set-str SYSTEM_TRUSTED_KEYS "" --set-str SYSTEM_REVOCATION_KEYS "" --disable MODULE_SIG --disable DEBUG_INFO_BTF
make -s olddefconfig
yes "" | make -s LSMOD="$D/reference-box-lsmod.txt" localyesconfig >/dev/null 2>&1
cp .config "$D/linux-base.config"
echo "linux-base.config: $(grep -c '=y' "$D/linux-base.config") built in, $(grep -c '=m' "$D/linux-base.config") modules"
