# مجلد Visuals — الصور والأغلفة

هذا المجلد لكل ما يتعلق بالصورة: توليدها، إزالة خلفيتها، معالجتها، وكتابة النص عليها.

## الأدوات

| الأداة | الترخيص | لماذا هي هنا |
| --- | --- | --- |
| [rembg](https://github.com/danielgatis/rembg) | MIT | إزالة خلفية الصور بدقة، ودفعة كاملة مرة واحدة |
| [diffusers](https://github.com/huggingface/diffusers) | Apache-2.0 | توليد وتعديل الصور بالذكاء الاصطناعي على جهازك |
| [ComfyUI](https://github.com/Comfy-Org/ComfyUI) | GPL-3.0 | واجهة رسومية لتوليد الصور بخطوات مركّبة، بدون كتابة كود |
| [Pillow](https://github.com/python-pillow/Pillow) | ترخيص Pillow (مفتوح ومجاني) | قص، تصغير، علامة مائية، كتابة نص على الصورة |
| [OpenCV](https://github.com/opencv/opencv) | Apache-2.0 | معالجة متقدمة: كشف وجوه، تحسين ألوان، تثبيت اهتزاز |

## التثبيت

```bash
pip install rembg pillow opencv-python
```

diffusers وComfyUI لهما متطلبات أكبر (وحدة معالجة رسومات مناسبة، ومساحة تخزين للنماذج). ابدأ بـ rembg وPillow، فهما يعملان على أي جهاز.

## إزالة الخلفية

صورة واحدة:

```bash
rembg i photo.jpg photo_no_bg.png
```

مجلد كامل مرة واحدة:

```bash
rembg p input_folder output_folder
```

القالب الجاهز: [05_remove_background.sh](../workflows/05_remove_background.sh).

## كتابة نص أو علامة مائية

```python
from PIL import Image, ImageDraw, ImageFont

img = Image.open("cover.png").convert("RGB")
draw = ImageDraw.Draw(img)
font = ImageFont.truetype("arial.ttf", 64)
draw.text((60, 60), "عنوان الغلاف", fill="white", font=font, stroke_width=3, stroke_fill="black")
img.save("cover_final.png")
```

## ملاحظات صادقة

- **rembg**: الأداة MIT، لكن بعض النماذج التي تُحمَّل داخلها لها ترخيص مختلف. النموذج الافتراضي كافٍ للاستخدام العادي. بعض النماذج المتقدمة (مثل RMBG-2.0) تحتاج اتفاقية مدفوعة للاستخدام التجاري، فلا تستخدمها في عمل تجاري دون قراءة صفحتها.
- **توليد الصور على الجهاز** يحتاج كرت شاشة بذاكرة كافية. بدون كرت شاشة يعمل لكن ببطء شديد.
- **Pillow** ترخيصها مفتوح ومجاني لكن اسمها ليس MIT أو Apache أو GPL حرفيًا، لذلك كُتب في [TOOLS.md](../TOOLS.md) كما هو بلا تجميل.
