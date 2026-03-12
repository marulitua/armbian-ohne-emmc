#!/usr/bin/env bash

set -Eeuox pipefail

DTB="${DTB:-meson-gxl-s905x-p212.dtb}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BOOT_DIR="${SCRIPT_DIR}/boot"

LOOPDEV=""

cleanup() {
    if [[ -n "${BOOT_DIR}" && -d "${BOOT_DIR}" ]]; then
        sudo umount "$BOOT_DIR" 2>/dev/null || true
    fi

    if [[ -n "${LOOPDEV}" ]]; then
        sudo losetup -d "$LOOPDEV" 2>/dev/null || true
    fi
}

trap cleanup EXIT

log() {
    echo "[*] $*"
}

mount_image() {
    local img="$1"

    LOOPDEV=$(sudo losetup -fP --show "$img")
    log "Loop device: $LOOPDEV"

    mkdir -p "$BOOT_DIR"

    sudo mount "${LOOPDEV}p1" "$BOOT_DIR"
}

unmount_image() {
    sudo umount "$BOOT_DIR"
}

unmount_loop() {
    sudo losetup -d "$LOOPDEV"

    LOOPDEV=""
}

patch_extlinux() {
    local dtb="$1"

    local conf="$BOOT_DIR/extlinux/extlinux.conf"

    local current_dtb
    current_dtb=$(grep -E "dtb" "$conf" | awk -F/ '{print $NF}' | tr -d '"')

    log "Current DTB: $current_dtb"
    log "Replacing with: $dtb"

    sudo sed -i "s/${current_dtb}/${dtb}/g" "$conf"
}

patch_extlinux_custom_openwrt() {
    local dtb="$1"

    log "Copy custom files: " aml_autoscript
    sudo cp ./mod-boot-sdcard/aml_autoscript $BOOT_DIR/.

    log "Copy custom files: " extlinux/extlinux.conf
    sudo cp -r ./mod-boot-sdcard/extlinux $BOOT_DIR/.

    log "Copy custom files: " u-boot.ext
    sudo cp -r ./mod-boot-sdcard/u-boot.ext $BOOT_DIR/.
}

patch_bootloader() {
    sudo dd if=./mod-boot-sdcard/u-boot.bin of="$LOOPDEV" bs=1 count=444 conv=fsync
    sudo dd if=./mod-boot-sdcard/u-boot.bin of="$LOOPDEV" bs=512 skip=1 seek=1 conv=fsync
}

patch_bootloader_custom() {
    sudo dd if=boot-amlogic_gxl_a95x-r2-atf-aarch64.dd of="$LOOPDEV" bs=1 count=444 conv=fsync
    sudo dd if=boot-amlogic_gxl_a95x-r2-atf-aarch64.dd of="$LOOPDEV" bs=512 skip=1 seek=1 conv=fsync
}

create_baseline() {
  # create bootable image that only works with EMMC
  # status: WORKING
    IMG="Armbian_community_26.2.0-trunk.493_Aml-s9xx-box_trixie_current_6.18.13_minimal.img"
    IMG_BAK="${IMG}.bak"

    local img="${SCRIPT_DIR}/${IMG}"

    log "Restoring image from backup"
    cp "${IMG_BAK}" "${img}"

    log "Resetting git working tree"
    git checkout .
    git reset .

    log "Mounting image"
    mount_image "$img"

    log "Patching extlinux"
    patch_extlinux "$DTB"

    log "Installing u-boot.ext"
    sudo cp "${BOOT_DIR}/u-boot-s905x-s912" "${BOOT_DIR}/u-boot.ext"

    sync

    log "Unmounting image"
    unmount_image
    unmount_loop

    log "Baseline image ready $IMG"
}

create_openwrt_with_bootloader() {
  # create bootable insomwrt with uboot from bootmaker
  # status: WORKING
    IMG="insomwrt-v2-23.05.5-s905x-k6.1.66-DBAI.img"
    IMG_BAK="${IMG}.bak"

    local img="${SCRIPT_DIR}/${IMG}"

    log "Restoring image from backup"
    cp "${IMG_BAK}" "${img}"

    log "Resetting git working tree"
    git checkout .
    git reset .

    log "Mounting image"
    mount_image "$img"

    log "Patching extlinux"
    patch_extlinux_custom_openwrt ""

    sync

    log "Unmounting image"
    unmount_image

    patch_bootloader

    unmount_loop

    log "Custom openwrt image ready $IMG"
}

create_openwrt() {
  # create bootable insomwrt with uboot from bootmaker
  # status: WORKING
    IMG="openwrt_official_amlogic_s905x_k6.12.68_2026.02.01.img"
    IMG_BAK="${IMG}.bak"

    local img="${SCRIPT_DIR}/${IMG}"

    log "Restoring image from backup"
    cp "${IMG_BAK}" "${img}"

    log "Resetting git working tree"
    git checkout .
    git reset .

    log "Mounting image"
    mount_image "$img"


    log "Copy custom files: " aml_autoscript
    sudo cp ./mod-boot-sdcard/aml_autoscript $BOOT_DIR/.

    log "Copy custom files: " u-boot.ext
    sudo cp -r ./mod-boot-sdcard/u-boot.ext $BOOT_DIR/.

    sync

    log "Unmounting image"
    unmount_image

    patch_bootloader

    unmount_loop

    log "Custom openwrt image ready $IMG"
}

create_armbian_with_bootloader() {
  # create bootable image that works without EMMC
  # status: NOT WORKING
    IMG="Armbian_community_26.2.0-trunk.493_Aml-s9xx-box_trixie_current_6.18.13_minimal.img"
    local img="${SCRIPT_DIR}/${IMG}"

    log "Resetting git working tree"
    git checkout .
    git reset .

    log "Mounting image"
    mount_image "$img"

    log "Patching extlinux"
    patch_extlinux_custom_openwrt ""

    sync

    log "Unmounting image"
    unmount_image

    patch_bootloader

    unmount_loop

    log "Custom openwrt image ready $IMG"
}

custom_uboot() {
  # create bootable image that works without EMMC using u-boot mainline
  # status: NOT WORKING
    IMG="Armbian_community_26.2.0-trunk.493_Aml-s9xx-box_trixie_current_6.18.13_minimal.img"
    IMG="aarch64_mbr_uefi-aarch64-trixie-251016.img"
    IMG_BAK="${IMG}.bak"

    local img="${SCRIPT_DIR}/${IMG}"

    log "Restoring image from backup"
    cp "${IMG_BAK}" "${img}"

    log "Resetting git working tree"
    git checkout .
    git reset .

    log "Mounting image"
    mount_image "$img"

    log "Patching extlinux"
#    patch_extlinux "$DTB"

    log "Installing u-boot.ext"
#    sudo cp "${BOOT_DIR}/u-boot-s905x-s912" "${BOOT_DIR}/u-boot.ext"

    sync

    log "Unmounting image"
    unmount_image

    patch_bootloader_custom

    unmount_loop

    log "Baseline image ready $IMG"
}

main() {
    case "${1:-baseline}" in
        baseline)
            create_baseline
            ;;
        custom)
            create_openwrt_with_bootloader
            ;;
        custom_armbian)
            create_baseline
            create_armbian_with_bootloader
            ;;
        custom_uboot)
            custom_uboot
            ;;
        create_openwrt)
            create_openwrt
            ;;
        *)
            echo "Usage: $0 [baseline|create_openwrt|custom|custom_armbian|custom_uboot]"
            exit 1
            ;;
    esac
}

main "$@"
