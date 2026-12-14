#!/usr/bin/env bash
# قالب 05 — إزالة خلفية كل الصور في مجلد واحد
#
# الاستخدام:
#   bash workflows/05_remove_background.sh images images_no_bg
#
# يأخذ: مجلد صور
# يعطي: مجلد صور بخلفية شفافة (PNG)
#
# يحتاج: rembg
#   pip install rembg

set -euo pipefail

IN_DIR="${1:-images}"
OUT_DIR="${2:-images_no_bg}"
MODEL="${REMBG_MODEL:-u2net}"

if [ ! -d "$IN_DIR" ]; then
  echo "لم أجد مجلد الصور: $IN_DIR"
  exit 1
fi

mkdir -p "$OUT_DIR"

echo "إزالة الخلفية من كل الصور في $IN_DIR ..."
echo "النموذج: $MODEL (يُحمَّل مرة واحدة في أول تشغيل)"

rembg p -m "$MODEL" "$IN_DIR" "$OUT_DIR"

echo "تم. الصور الجديدة في: $OUT_DIR"
