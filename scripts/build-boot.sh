#!/bin/bash
# Compila el nucli i crea una imatge d'arrencada de prova (boot.img) per al Nord 2T (karen).
# Requisits (Ubuntu): clang lld llvm flex bison bc libssl-dev libelf-dev cpio mkbootimg
set -euo pipefail

AQUI="$(cd "$(dirname "$0")/.." && pwd)"
TREBALL="${TREBALL:-$AQUI/treball}"
mkdir -p "$TREBALL"
cd "$TREBALL"

# 1. Codi del nucli (comunitat LineageOS)
[ -d kernel ] || git clone --depth 1 -b lineage-23.2 \
    https://github.com/mt6893-development/android_kernel_oplus_mt6893 kernel

MAKE=(make -C kernel O="$TREBALL/out" ARCH=arm64 LLVM=1 LLVM_IAS=1 CC=clang
      CROSS_COMPILE=aarch64-linux-gnu- CROSS_COMPILE_ARM32=arm-linux-gnueabi-)

# 2. Configuració: la de LineageOS + les opcions de Halium/Ubuntu Touch
"${MAKE[@]}" mt6893_defconfig
kernel/scripts/kconfig/merge_config.sh -m -O out out/.config "$AQUI/kernel/halium.config"
"${MAKE[@]}" olddefconfig

# 3. Compilació
"${MAKE[@]}" -j"$(nproc)" Image.gz dtbs

# 4. Ramdisk de Halium
[ -f initrd.img ] || curl -fsSL -o initrd.img \
    https://github.com/halium/initramfs-tools-halium/releases/download/continuous/initrd.img-touch-arm64

# 5. Imatge d'arrencada (paràmetres de BoardConfigCommon.mk de mt6893-common)
mkbootimg \
    --kernel out/arch/arm64/boot/Image.gz \
    --ramdisk initrd.img \
    --dtb out/arch/arm64/boot/dts/mediatek/mt6893.dtb \
    --cmdline "bootopt=64S3,32N2,64N2 console=tty0" \
    --base 0x40078000 --kernel_offset 0x00008000 --ramdisk_offset 0x11088000 \
    --tags_offset 0x07c08000 --dtb_offset 0x07c08000 --second_offset 0x00e88000 \
    --pagesize 2048 --header_version 2 \
    --os_version 14.0.0 --os_patch_level 2026-12 \
    -o boot-karen.img

sha256sum boot-karen.img
