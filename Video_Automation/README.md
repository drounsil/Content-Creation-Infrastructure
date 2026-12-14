# مجلد Video_Automation — المونتاج الآلي

هذا المجلد للفيديو: القص، الدمج، إضافة الصوت، حرق الترجمة، وضبط توقيتها.

## الأدوات

| الأداة | الترخيص | لماذا هي هنا |
| --- | --- | --- |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | LGPL/GPL | المحرك الأساسي لكل عملية على الصوت والصورة والفيديو |
| [MoviePy](https://github.com/Zulko/moviepy) | MIT | مونتاج بالكود: تركيب مشاهد، عناوين، نصوص متحركة |
| [ffsubsync](https://github.com/smacke/ffsubsync) | MIT | تضبط توقيت الترجمة لتطابق الصوت تلقائيًا |
| [srt](https://github.com/cdown/srt) | MIT | إصلاح وتقسيم ودمج ملفات الترجمة |

## التثبيت

FFmpeg يُثبَّت مرة واحدة على النظام (الشرح في [README الرئيسي](../README.md)). أما أدوات بايثون:

```bash
pip install "moviepy>=2" ffsubsync srt
```

## أهم أوامر FFmpeg التي ستستخدمها دائمًا

```bash
# قص مقطع من فيديو (من الدقيقة 1:30 لمدة 30 ثانية)
ffmpeg -ss 00:01:30 -i input.mp4 -t 30 -c copy clip.mp4

# دمج صوت مع فيديو
ffmpeg -i video.mp4 -i voice.wav -c:v copy -c:a aac -shortest final.mp4

# حرق الترجمة داخل الفيديو
ffmpeg -i video.mp4 -vf "subtitles=subtitle.srt:force_style='FontName=Arial,FontSize=22'" -c:a copy final.mp4

# ضغط الفيديو لمساحة أصغر مع الحفاظ على الجودة
ffmpeg -i input.mp4 -vcodec libx264 -crf 23 -preset medium output.mp4

# تحويل فيديو أفقي إلى عمودي (ريلز / شورتس)
ffmpeg -i input.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920" -c:a copy vertical.mp4
```

## MoviePy (الإصدار 2)

MoviePy تغيّر في الإصدار 2، والاستيراد أصبح هكذا:

```python
from moviepy import VideoFileClip, AudioFileClip, CompositeVideoClip
```

القالب الجاهز: [06_titles_moviepy.py](../workflows/06_titles_moviepy.py).

## ضبط توقيت الترجمة

```bash
ffs video.mp4 subtitle.srt -o subtitle_synced.srt
```

## ملاحظات صادقة

- FFmpeg ليس MIT بل LGPL/GPL: مجاني بالكامل، ويُستخدم في كل مكان، لكن ترخيصه من عائلة GPL لا MIT. مذكور كما هو في [TOOLS.md](../TOOLS.md).
- حرق الترجمة يعيد ترميز الفيديو، لذلك يستغرق وقتًا أطول من القص المباشر.
- القوالب الجاهزة: [04_assemble_video.sh](../workflows/04_assemble_video.sh) و[03_subtitles.sh](../workflows/03_subtitles.sh).
