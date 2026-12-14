#!/usr/bin/env python3
# قالب 06 — تركيب فيديو من مقاطع وترتيبها بالكود
#
# الاستخدام:
#   python workflows/06_moviepy_compose.py
#
# يقرأ المقاطع من مجلد clips بالترتيب الأبجدي، ويضيف التعليق الصوتي، ويكتب النتيجة في output/final.mp4
#
# يحتاج: MoviePy الإصدار 2 أو أحدث
#   pip install -U "moviepy>=2"

import os
import sys

from moviepy import AudioFileClip, VideoFileClip, concatenate_videoclips

CLIPS_DIR = "clips"
VOICE_FILE = os.path.join("output", "voice_clean.wav")
OUT_FILE = os.path.join("output", "final.mp4")


def main() -> int:
    if not os.path.isdir(CLIPS_DIR):
        print(f"لم أجد مجلد المقاطع: {CLIPS_DIR}")
        return 1

    names = sorted(
        n for n in os.listdir(CLIPS_DIR)
        if n.lower().endswith((".mp4", ".mov", ".mkv"))
    )
    if not names:
        print(f"لا توجد مقاطع في: {CLIPS_DIR}")
        return 1

    clips = [VideoFileClip(os.path.join(CLIPS_DIR, n)) for n in names]
    print("المقاطع بالترتيب: " + ", ".join(names))

    video = concatenate_videoclips(clips, method="compose")

    if os.path.isfile(VOICE_FILE):
        voice = AudioFileClip(VOICE_FILE)
        video = video.with_audio(voice)
        print("أُضيف التعليق الصوتي.")
    else:
        print("لا يوجد تعليق صوتي، الفيديو بدون صوت.")

    os.makedirs(os.path.dirname(OUT_FILE), exist_ok=True)

    fps = clips[0].fps or 30
    video.write_videofile(
        OUT_FILE,
        fps=fps,
        codec="libx264",
        audio_codec="aac",
        preset="medium",
    )

    video.close()
    for c in clips:
        c.close()

    print(f"تم: {OUT_FILE}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
