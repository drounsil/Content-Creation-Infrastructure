#!/usr/bin/env bash
# قالب 03 — ترجمة تلقائية من الصوت أو الفيديو
#
# الاستخدام:
#   bash workflows/03_subtitles.sh output/voice_clean.wav ar
#   bash workflows/03_subtitles.sh output/voice_clean.wav ar video.mp4
#
# يأخذ: ملف صوت أو فيديو + لغة + (اختياري) فيديو لحرق الترجمة عليه
# يعطي: subtitle.srt و subtitle_burned.mp4 عند الطلب
#
# يحتاج: faster-whisper + ffmpeg
#   pip install faster-whisper

set -euo pipefail

INPUT="${1:-output/voice_clean.wav}"
LANG="${2:-ar}"
BURN_INTO="${3:-}"
MODEL="${WHISPER_MODEL:-small}"

if [ ! -f "$INPUT" ]; then
  echo "لم أجد الملف: $INPUT"
  exit 1
fi

echo "[1/2] تفريغ الكلام وكتابة الترجمة..."

python3 - "$INPUT" "$LANG" "$MODEL" <<'PY'
import sys
from faster_whisper import WhisperModel

audio, lang, model_size = sys.argv[1], sys.argv[2], sys.argv[3]

model = WhisperModel(model_size, device="cpu", compute_type="int8")
segments, info = model.transcribe(
    audio,
    language=lang,
    beam_size=5,
    vad_filter=True,
)

def stamp(seconds):
    h = int(seconds // 3600)
    m = int((seconds % 3600) // 60)
    s = int(seconds % 60)
    ms = int((seconds - int(seconds)) * 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"

count = 0
with open("subtitle.srt", "w", encoding="utf-8") as f:
    for i, seg in enumerate(segments, 1):
        text = seg.text.strip()
        if not text:
            continue
        f.write(f"{i}\n{stamp(seg.start)} --> {stamp(seg.end)}\n{text}\n\n")
        count += 1

print(f"تمت كتابة {count} سطرًا في subtitle.srt")
print(f"اللغة المكتشفة: {info.language} بنسبة ثقة {info.language_probability:.2f}")
PY

if [ -n "$BURN_INTO" ] && [ -f "$BURN_INTO" ]; then
  echo "[2/2] حرق الترجمة على الفيديو..."
  ffmpeg -y -hide_banner -loglevel error -i "$BURN_INTO" \
    -vf "subtitles=subtitle.srt:force_style='FontName=Arial,FontSize=22,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,Outline=2'" \
    -c:a copy subtitle_burned.mp4
  echo "الفيديو النهائي: subtitle_burned.mp4"
else
  echo "[2/2] لا فيديو للحرق. الترجمة وحدها جاهزة: subtitle.srt"
fi
