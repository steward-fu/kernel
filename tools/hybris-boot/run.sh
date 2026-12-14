#!/bin/sh
cp ../../arch/arm/boot/zImage .
rm -rf boot.img boot.zip

./mkbootimg --kernel zImage --ramdisk ramdisk.gz --cmdline "console=/dev/null androidboot.hardware=qcom user_debug=31 loglevel=1 zcache=lz4 androidboot.selinux=permissive selinux=0" --base 0x80200000 --kernel_offset 0x8000 --ramdisk_offset 0x1600000 --second_offset 0xf00000 --dt dt --tags_offset 0x100 --pagesize 2048 -o boot.img

zip -r boot.zip META-INF/ updater-unpack.sh boot.img

scp boot.zip nemo@192.168.2.15:/sdcard/Downloads/
ssh nemo@192.168.2.15
