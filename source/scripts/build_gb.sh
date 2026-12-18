#!/bin/bash
cd /work/gb
export USER=builder LC_ALL=C
source build/envsetup.sh
lunch cyanogen_corsica-userdebug
make -j6 "$@"
