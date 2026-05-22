#!/bin/bash

# Target arch
export RK_ARCH=arm

# Target CHIP
export RK_CHIP=rv1106

# Target Toolchain Cross Compile
export RK_TOOLCHAIN_CROSS=arm-rockchip830-linux-uclibcgnueabihf

# Target boot medium: emmc/spi_nor/spi_nand
export RK_BOOT_MEDIUM=emmc

# Uboot defconfig
export RK_UBOOT_DEFCONFIG=rv1106-emmc-tb_defconfig

# Uboot defconfig fragment
export RK_UBOOT_DEFCONFIG_FRAGMENT=rk-emmc.config

# Uboot Loader ini overlay
export RK_UBOOT_RKBIN_INI_OVERLAY=RKBOOT/RV1106MINIALL_TB_SC3336_SC3338.ini

# Kernel defconfig
export RK_KERNEL_DEFCONFIG=rv1106_defconfig

# Kernel defconfig fragment
export RK_KERNEL_DEFCONFIG_FRAGMENT="rv1106-tb.config rv1106-trailcam.config"

# Kernel dts
export RK_KERNEL_DTS=rv1106g-evb2-v11-trailcam-emmc.dts

#misc image
export RK_MISC=wipe_all-misc.img

# Config sensor IQ files
# RK_CAMERA_SENSOR_IQFILES format:
#     "iqfile1 iqfile2 iqfile3 ..."
# ./build.sh media and copy <SDK root dir>/output/out/media_out/isp_iqfiles/$RK_CAMERA_SENSOR_IQFILES
export RK_CAMERA_SENSOR_IQFILES="sc3338_FKO1_30IRC-F16.bin"

# Config CMA size in environment
export RK_BOOTARGS_CMA_SIZE="50M"

# config partition in environment
# RK_PARTITION_CMD_IN_ENV format:
#     <partdef>[,<partdef>]
#       <partdef> := <size>[@<offset>](part-name)
# Note:
#   If the first partition offset is not 0x0, it must be added. Otherwise, it needn't adding.
export RK_PARTITION_CMD_IN_ENV="32K(env),256K@32K(idblock),256K(uboot),384K(meta),15M(boot),1G(oem),1G(userdata),-(reserved)"

# config partition's filesystem type (squashfs is readonly)
# emmc:    squashfs/ext4
# nand:    squashfs/ubifs
# spi nor: squashfs/jffs2
# RK_PARTITION_FS_TYPE_CFG format:
#     AAAA:/BBBB/CCCC@ext4
#         AAAA ----------> partition name
#         /BBBB/CCCC ----> partition mount point
#         ext4 ----------> partition filesystem type
export RK_PARTITION_FS_TYPE_CFG=boot@IGNORE@erofs,oem@/oem@ext4,userdata@/userdata@ext4

# config filesystem compress (Just for squashfs or ubifs)
# squashfs: lz4/lzo/lzma/xz/gzip, default xz
# ubifs:    lzo/zlib, default lzo
# export RK_SQUASHFS_COMP=xz
# export RK_UBIFS_COMP=lzo

# app config
export RK_APP_TYPE="RKCVR_RV1106 RKCVR_FASTBOOT"

# enable install app to oem partition
export RK_BUILD_APP_TO_OEM_PARTITION=y

# enable rockchip test
export RK_ENABLE_ROCKCHIP_TEST=n

# specify post.sh for delete/overlay files
export RK_PRE_BUILD_OEM_SCRIPT=rv1106-trailcam-pre-oem-post.sh

# enable fastboot
export RK_ENABLE_FASTBOOT=y

# disable adb
export RK_ENABLE_ADBD=y

# disable gdb
export RK_ENABLE_GDB=n

# disable udev
export RK_ENABLE_EUDEV=y

# enable rndis
export RK_ENABLE_RNDIS=n

# enable wifi
export RK_ENABLE_WIFI=n
export RK_ENABLE_WIFI_CHIP="HI3861L"

# enable rockchip test
export RK_ENABLE_ROCKCHIP_TEST=n

# enable libdrm
export RK_ENABLE_LIBDRM=y

# enable lvgl
export RK_ENABLE_LVGL=n

# declare overlay directory
export RK_POST_OVERLAY=overlay-trailcam

export RK_META_PARAM=" \
 --rk_cam_mirror_flip=0 \
 --rk_cam_fps=25 \
 --rk_cam_hdr=0 \
 --rk_led_value=20 \
 --rk_night_mode=0 \
"
