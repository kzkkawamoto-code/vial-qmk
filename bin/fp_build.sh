#!/bin/bash
# ximi v1 を Vial 版で作る（左トラックパッド・右トラックボール・キーの光）。作者の firmware_build.yml から呼ばれる。
# 左右で違う機器なので、作者の README どおり左用・右用の2つを作る。
if [[ "$1" == "-l" ]]; then
    echo "keyboards/fingerpunch/ximi/v1"
    exit 0
fi
# 今の qmk_cli コンテナには、この古い vial-qmk が要る Python の部品が足りない
PY=/opt/uv/tools/qmk/bin/python3
$PY -m pip install -r requirements.txt || uv pip install --python $PY -r requirements.txt || exit 1
OUT=$(mktemp -d)
for SIDE in LEFT RIGHT; do
    make clean
    make fingerpunch/ximi/v1:vial FP_CIRQUE_LEFT_TRACKBALL_RIGHT=yes FP_SPLIT_$SIDE=yes RGB_MATRIX_ENABLE=yes || exit 1
    mv fingerpunch_ximi_v1_vial.uf2 "$OUT/fingerpunch_ximi_v1_vial_$SIDE.uf2" || exit 1
done
mv "$OUT"/*.uf2 .
