# فيتشر النقل (Transport)

## ماذا يفعل؟

شاشة **حجز نقل متاح لذوي الاحتياجات**. المستخدم يختار نوع النقل (فان كرسي متحرك أو سيارة عادية مع رامب)، يحدد نقطة الانطلاق والوصول، ويختار التاريخ والوقت، ثم يضغط "حجز نقل سريع".

## الاستخدامات

- حجز **فان كرسي متحرك** (Wheelchair Van).
- حجز **سيارة عادية مع رامب** (Standard with Ramp).
- تحديد من أين وإلى أين (From / To).
- اختيار التاريخ والوقت عبر منتقي التاريخ والوقت الافتراضي.
- زر "حجز نقل سريع" لتنفيذ الحجز (حالياً بدون ربط خلفي؛ يمكن ربطه بـ Booking أو API).

## التفاصيل التقنية

### نوع النقل

- **0**: Wheelchair Van (أيقونة accessible).
- **1**: Standard with Ramp (أيقونة directions_car).
- يُخزَن في state محلي `_selectedTypeIndex`.

### الحقول

- `_fromController`, `_toController`: نقاط الانطلاق والوصول.
- `_date`: تاريخ الحجز (افتراضي اليوم، أول تاريخ اليوم، آخر تاريخ بعد سنة).
- `_time`: وقت الحجز (منتقي الوقت).

### النماذج (للربط لاحقاً)

- `TransportOption`: id, nameEn, nameAr (موجود في data/model؛ يمكن استخدامه لقائمة أنواع النقل إذا توسّعت).

### الواجهة

- SegmentedButton لاختيار نوع النقل.
- حقلان From و To.
- زرّان: واحد للتاريخ وواحد للوقت.
- PrimaryButton "حجز نقل سريع" (onPressed حالياً فارغ).

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/transport/ui/transport_page.dart` | واجهة الحجز والنوع From/To والتاريخ والوقت |
| `lib/features/transport/cubit/transport_cubit.dart` | Cubit (حالياً بسيط؛ يمكن توسيعه لحفظ النوع والمسار والوقت) |
| `lib/features/transport/data/model/transport_option.dart` | نموذج نوع النقل |
| `lib/features/transport/data/repository/transport_repository.dart` | عقد المستودع (لربط API الحجز لاحقاً) |

## ملاحظات للمطورين

- ربط زر "حجز نقل سريع" بـ TransportCubit أو Booking feature وإرسال: نوع النقل، From، To، التاريخ، الوقت.
- يمكن إضافة تحقق من الحقول (مطلوب From/To وتاريخ/وقت في المستقبل) قبل الإرسال.
- إن وُجدت أكثر من نوع نقل، يمكن جلب القائمة من `TransportRepository` وعرضها بدل القيم الثابتة 0 و 1.
