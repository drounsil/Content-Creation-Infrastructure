# مجلد Audio — الصوت والتعليق الصوتي

هذا المجلد لكل ما يتعلق بالصوت: تحويل النص إلى كلام، تفريغ الكلام إلى نص، وتنظيف التسجيل.

## الأدوات

| الأداة | الترخيص | لماذا هي هنا |
| --- | --- | --- |
| [Piper](https://github.com/OHF-Voice/piper1-gpl) | GPL-3.0 | تعليق صوتي من النص، على جهازك. **يدعم العربية** |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper) | MIT | تفريغ الكلام إلى نص بتوقيتات دقيقة، **يدعم العربية** |
| [Whisper](https://github.com/openai/whisper) | MIT | النسخة الأصلية، متعددة اللغات |
| [whisper.cpp](https://github.com/ggml-org/whisper.cpp) | MIT | نفس Whisper على أجهزة بدون كرت شاشة |
| [DeepFilterNet](https://github.com/Rikorose/DeepFilterNet) | MIT أو Apache-2.0 | إزالة ضجيج الخلفية من التسجيل |
| [Demucs](https://github.com/facebookresearch/demucs) | MIT | فصل الصوت عن الموسيقى |
| [pydub](https://github.com/jiaaro/pydub) | MIT | قص ودمج ورفع مستوى الصوت |

## التثبيت

```bash
pip install piper-tts faster-whisper pydub
```

DeepFilterNet له أمر تثبيت خاص مذكور في صفحته. Demucs يُثبَّت بأمر `pip install demucs`.

## التعليق الصوتي بالعربية (Piper)

الصوت العربي المتاح حاليًا اسمه `ar_JO-kareem-medium`. نزّله مرة واحدة:

```bash
python3 -m piper_tts.download_voices ar_JO-kareem-medium
```

ثم حوّل أي نص عربي إلى صوت:

```bash
python3 -m piper_tts -m ar_JO-kareem-medium -f voice.wav -- "هذا نص تجريبي بالعربية"
```

أو من ملف نصي كامل:

```bash
python3 -m piper_tts -m ar_JO-kareem-medium --input-file script.txt -f voice.wav
```

للاستماع إلى نماذج الأصوات قبل الاختيار: `rhasspy.github.io/piper-samples`

## تفريغ الكلام (faster-whisper)

```python
from faster_whisper import WhisperModel

model = WhisperModel("small", device="cpu", compute_type="int8")
segments, info = model.transcribe("voice.wav", language="ar", beam_size=5)

with open("subtitle.srt", "w", encoding="utf-8") as f:
    for i, s in enumerate(segments, 1):
        f.write(f"{i}\n{s.start:.2f} --> {s.end:.2f}\n{s.text.strip()}\n\n")
```

القوالب الجاهزة: [02_voiceover.sh](../workflows/02_voiceover.sh) و[03_subtitles.sh](../workflows/03_subtitles.sh).

## ملاحظات صادقة

- الصوت العربي في Piper واحد (صوت رجل)، جودته واضحة ومقبولة لكنها ليست بجودة الأصوات المدفوعة.
- Demucs لم يُحدَّث منذ سنوات، لكنه يعمل.
- تفريغ العربية في Whisper جيد جدًا في النص العامي والفصحى، لكنه يخطئ في الأسماء والكلمات الطبية النادرة. راجع النص قبل نشره.
