# فيتشر التقييمات (Reviews)

## ماذا يفعل؟

شاشة مخصصة **لعرض تقييمات المستخدمين** (لأماكن أو خدمات). حالياً الواجهة بسيطة: عنوان "Reviews" فقط كـ placeholder. النموذج والـ repository جاهزان للتوسع.

## الاستخدامات (المخطط لها)

- عرض تقييمات مكان معين أو تقييمات المستخدم الحالي.
- إضافة تقييم جديد (نص + عدد نجوم).
- تصفية أو ترتيب حسب التاريخ أو التقييم.

## التفاصيل التقنية

### ReviewModel (الحالي)

- `id` فقط (مطلوب). يمكن لاحقاً إضافة: placeId, userId, rating, comment, createdAt، إلخ.

### الواجهة

- `ReviewsPage`: Scaffold مع مركز النص "Reviews" فقط.

### المستودع والـ Cubit

- `ReviewsRepository`: عقد لجلب/إضافة التقييمات.
- `ReviewsCubit`: جاهز لإدارة قائمة التقييمات والحالة.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/reviews/ui/reviews_page.dart` | صفحة التقييمات (placeholder) |
| `lib/features/reviews/data/model/review_model.dart` | نموذج التقييم |
| `lib/features/reviews/data/repository/reviews_repository.dart` | عقد المستودع |
| `lib/features/reviews/cubit/reviews_cubit.dart` | Cubit للتقييمات |

## ملاحظات للمطورين

- توسيع `ReviewModel` بـ: placeId, userId, rating (1–5), comment, createdAt.
- في الصفحة: جلب التقييمات من الـ repository وعرضها في قائمة مع إمكانية إضافة تقييم جديد.
- يمكن ربط الصفحة بصفحة تفاصيل المكان لعرض تقييمات ذلك المكان فقط.
