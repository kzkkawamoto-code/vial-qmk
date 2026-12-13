#!/bin/bash
# ximi v1 だけを Vial 版で作る（右手側だけトラックボール）。作者の firmware_build.yml から呼ばれる。
if [[ "$1" == "-l" ]]; then
    echo "keyboards/fingerpunch/ximi/v1"
    exit 0
fi
# 今の qmk_cli コンテナには、この古い vial-qmk が要る Python の部品が足りない
PY=/opt/uv/tools/qmk/bin/python3
$PY -m pip install -r requirements.txt || uv pip install --python $PY -r requirements.txt || exit 1
make fingerpunch/ximi/v1:vial FP_TRACKBALL_RIGHT_ONLY=yes
