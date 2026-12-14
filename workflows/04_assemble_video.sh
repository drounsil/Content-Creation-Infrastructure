#!/usr/bin/env bash
# قالب 04 — تجميع الفيديو النهائي
#
# الاستخدام:
#   bash workflows/04_assemble_video.sh clips output/voice_clean.wav subtitle.srt output/final.mp4
#
# يأخذ: مجلد مقاطع (مرتبة أبجديًا) + تعليق صوتي + ترجمة (اختيارية)
# يعطي: فيديو نهائي مدموج
#
# يحتاج: ffmpeg فقط

set -euo pipefail

CLIPS_DIR="${1:-clips}"
VOICE="${2:-output/voice_clean.wav}"
SUBS="${3:-}"
OUT="${4:-output/final.mp4}"

if [ ! -d "$CLIPS_DIR" ]; then
  echo "لم أجد مجلد المقاطع: $CLIPS_DIR"
  exit 1
fi

mkdir -p "$(dirname "$OUT")"
TMP="$(mktemp -d)"

# 1) ترتيب المقاطع: سمّها 01.mp4 و02.mp4 و03.mp4 ليكون الترتيب واضحًا
LIST="$TMP/list.txt"
find "$CLIPS_DIR" -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.mov' -o -iname '*.mkv' \) \
  | sort | sed "s|^|file '|; s|$|'|" > "$LIST"

if [ ! -s "$LIST" ]; then
  echo "لا توجد مقاطع في: $CLIPS_DIR"
  rm -rf "$TMP"
  exit 1
fi

echo "[1/3] دمج المقاطع..."
ffmpeg -y -hide_banner -loglevel error -f concat -safe 0 -i "$LIST" -c copy "$TMP/concat.mp4"

echo "[2/3] إضافة التعليق الصوتي..."
if [ -f "$VOICE" ]; then
  ffmpeg -y -hide_banner -loglevel error -i "$TMP/concat.mp4" -i "$VOICE" \
    -map 0:v:0 -map 1:a:0 -c:v copy -c:a aac -b:a 192k -shortest "$TMP/with_audio.mp4"
else
  echo "لا يوجد ملف صوت، أكمل بدون تعليق."
  cp "$TMP/concat.mp4" "$TMP/with_audio.mp4"
fi

echo "[3/3] حرق الترجمة إن وُجدت..."
if [ -n "$SUBS" ] && [ -f "$SUBS" ]; then
  ffmpeg -y -hide_banner -loglevel error -i "$TMP/with_audio.mp4" \
    -vf "subtitles=$SUBS:force_style='FontName=Arial,FontSize=22,Outline=2'" \
    -c:a copy "$OUT"
else
  cp "$TMP/with_audio.mp4" "$OUT"
fi

rm -rf "$TMP"
echo "تم: $OUT"
