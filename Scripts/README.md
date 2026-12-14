# مجلد Scripts — الفكرة والنص

هذا المجلد للخطوة الأولى في أي مشروع: تجهيز المادة وكتابة النص.

## الأدوات

| الأداة | الترخيص | لماذا هي هنا |
| --- | --- | --- |
| [Ollama](https://github.com/ollama/ollama) | MIT | تشغيل نماذج ذكاء اصطناعي على جهازك. لا حساب، لا إنترنت، لا حد استخدام |
| [llama.cpp](https://github.com/ggml-org/llama.cpp) | MIT | نفس العمل بأداء أخف على الأجهزة الضعيفة |
| [trafilatura](https://github.com/adbar/trafilatura) | Apache-2.0 | سحب نص نظيف من صفحة إنترنت للاقتباس والبحث |
| [youtube-transcript-api](https://github.com/jdepoix/youtube-transcript-api) | MIT | سحب نص أي فيديو يوتيوب |
| [markitdown](https://github.com/microsoft/markitdown) | MIT | تحويل PDF وWord إلى نص مرتب |

## التثبيت

```bash
pip install trafilatura youtube-transcript-api 'markitdown[all]'
```

Ollama له تثبيت خاص من موقعه الرسمي: نزّل النسخة المناسبة لجهازك من صفحة الإصدارات في المستودع أعلاه، ثم ثبّتها كأي برنامج عادي. بعد التثبيت، جرّب في الطرفية:

```bash
ollama --version
```

## كيف تُستخدم في سلسلة العمل

1. **جمع المادة**: trafilatura تسحب نص المقال، أو youtube-transcript-api تسحب نص فيديو.
2. **تحويل الملفات**: markitdown تحوّل أي PDF أو Word عندك إلى نص.
3. **العصف والمسودة**: Ollama تكتب مسودة النص من المادة التي جمعتها.
4. **المراجعة**: النص النهائي يُراجع بصوتك أنت. الأداة تكتب مسودة، لا تكتب مكانك.

## ملاحظة عن النماذج العربية

Ollama يشغّل أي نموذج متاح على `ollama.com/library`. النماذج التي تدعم العربية جيدًا تكبر حجمًا (عدة جيجابايت) وتحتاج جهازًا بذاكرة كافية. النموذج يُحمَّل مرة واحدة فقط ثم يعمل بدون إنترنت.

## مثال سريع

```bash
# نص مقال من الإنترنت
trafilatura -u "https://example.com/article" > research.txt

# مسودة نص من المادة
ollama run qwen2.5 "اكتب من هذا النص مسودة سكربت فيديو مدته دقيقة، بالعربية الفصحى المبسطة: $(cat research.txt)"
```

القالب الكامل في [workflows/01_research_to_script.md](../workflows/01_research_to_script.md).
