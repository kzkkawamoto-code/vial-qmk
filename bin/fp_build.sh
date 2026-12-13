#!/bin/bash
# ximi v1 だけを Vial 版で作る（右手側だけトラックボール）。作者の firmware_build.yml から呼ばれる。
if [[ "$1" == "-l" ]]; then
    echo "keyboards/fingerpunch/ximi/v1"
    exit 0
fi
make fingerpunch/ximi/v1:vial FP_TRACKBALL_RIGHT_ONLY=yes
