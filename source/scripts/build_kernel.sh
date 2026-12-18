#!/bin/bash
set -e
export ARCH=arm CROSS_COMPILE=arm-linux-gnueabi-
cd /work/src/s5310/kernel
make O=/work/out/kernel bcm21654_rhea_ss_corsicass_rev00_defconfig
make O=/work/out/kernel -j4 zImage modules
