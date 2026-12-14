#!/usr/bin/env bash
# قالب 02 — تعليق صوتي عربي من ملف نصي
#
# الاستخدام:
#   bash workflows/02_voiceover.sh script.txt output
#
# يأخذ: ملف نص عربي (افتراضيًا script.txt)
# يعطي: output/voice_clean.wav
#
# يحتاج: piper-tts + ffmpeg
#   pip install piper-tts
#   python3 -m piper_tts.download_voices ar_JO-kareem-medium

set -euo pipefail

TEXT_FILE="${1:-script.txt}"
OUT_DIR="${2:-output}"
VOICE="${PIPER_VOICE:-ar_JO-kareem-medium}"

if [ ! -f "$TEXT_FILE" ]; then
  echo "لم أجد الملف: $TEXT_FILE"
  echo "ضع نصك في ملف بهذا الاسم، أو مرّر اسم الملف كأول قيمة."
  exit 1
fi

mkdir -p "$OUT_DIR"

echo "[1/3] تحويل النص إلى صوت..."
python3 -m piper_tts -m "$VOICE" --input-file "$TEXT_FILE" -f "$OUT_DIR/voice_raw.wav"

echo "[2/3] تنظيف الصوت وتوحيد المستوى..."
ffmpeg -y -hide_banner -loglevel error -i "$OUT_DIR/voice_raw.wav" \
  -af "highpass=f=80,lowpass=f=12000,afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ar 48000 -ac 1 "$OUT_DIR/voice_clean.wav"

echo "[3/3] تم."
echo "الملف الجاهز: $OUT_DIR/voice_clean.wav"
