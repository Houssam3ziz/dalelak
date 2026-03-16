# فيتشر الأماكن (Places)

## ماذا يفعل؟

يعرض **قائمة بجميع الأماكن** في التطبيق. كل مكان يظهر كبطاقة (AccessCard) تحتوي الاسم (عربي/إنجليزي)، التقييم، المسافة، وسمات إمكانية الوصول: كرسي متحرك، مصعد، حمام مناسب، برايل.

## الاستخدامات

- تصفح قائمة الأماكن المتاحة.
- مقارنة الأماكن من حيث التقييم والمسافة وإمكانية الوصول.
- دعم اللغة: الاسم يُعرض حسب لغة التطبيق (عربي أو إنجليزي).

## التفاصيل التقنية

### PlaceModel

- `id`, `nameEn`, `nameAr`
- `rating` (double?), `distance` (String?)
- `hasWheelchair`, `hasElevator`, `hasAccessibleBathroom`, `hasBraille` (bool، افتراضي false)

### جلب البيانات

- الصفحة تستدعي `PlacesRepositoryImpl().getPlaces()` في `initState` وتخزّن النتائج في state محلي `_places`.
- العرض عبر `ListView.builder` مع `AccessCard` لكل عنصر.

### الواجهة

- عنوان الشريط: "Places".
- قائمة عمودية مع padding و RTL support.
- كل بطاقة تعرض: العنوان، التقييم، المسافة، وأيقونات إمكانية الوصول.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/places/ui/places_page.dart` | صفحة قائمة الأماكن |
| `lib/features/places/data/model/place_model.dart` | نموذج المكان |
| `lib/features/places/data/repository/places_repository.dart` | عقد المستودع |
| `lib/features/places/data/repository/places_repository_impl.dart` | جلب قائمة الأماكن |
| `lib/features/places/cubit/places_cubit.dart` | Cubit (حالياً بسيط؛ يمكن توسيعه للتصفية/البحث) |

## ملاحظات للمطورين

- لا يوجد حالياً Cubit لإدارة القائمة؛ التحميل مباشر من الـ repository في الـ page. يمكن نقل التحميل إلى `PlacesCubit` لاحقاً للتصفية أو البحث أو التحميل التدريجي.
- يمكن ربط كل بطاقة بانتقال لصفحة تفاصيل المكان عند الضغط.
