# فيتشر الصفحة الرئيسية (Home)

## ماذا يفعل؟

الشاشة الرئيسية بعد تسجيل الدخول. تعرض:

- **شريط بحث** لتضييق النتائج.
- **فئات** (Categories) كـ chips أفقية (مثل "الكل" وفئات أخرى)، مع إمكانية اختيار فئة للتصفية.
- **أماكن قريبة** (Nearby Places) في قائمة أفقية، كل مكان يظهر كبطاقة فيها الاسم، التقييم، المسافة، وسمات إمكانية الوصول (كرسي متحرك، مصعد، حمام مناسب، برايل).
- **زر حجز نقل سريع** (Quick Book Transport) للانتقال لصفحة النقل.
- **قسم خريطة** (Map Preview) كمساحة placeholder للخريطة لاحقاً.

## الاستخدامات

- استكشاف الأماكن القريبة مع دعم اللغة (عربي/إنجليزي).
- تصفية الأماكن حسب الفئة.
- البحث بالكتابة في شريط البحث (الاستعلام يحدّث الـ state عبر `setSearchQuery`؛ التصفية الفعلية يمكن ربطها لاحقاً بالـ repository أو الـ cubit).
- الانتقال السريع لحجز النقل.
- عرض سمات إمكانية الوصول بوضوح (كرسي متحرك، مصعد، حمام، برايل) لمساعدة المستخدمين ذوي الاحتياجات الخاصة.

## التفاصيل التقنية

### الحالة (HomeState)

- `categories`: قائمة فئات الأماكن (`PlaceCategory`: id, labelEn, labelAr).
- `places`: قائمة الأماكن القريبة (`NearbyPlace`).
- `selectedCategoryId`: الفئة المختارة أو `null` لـ "الكل".
- `searchQuery`: نص البحث.

### NearbyPlace

- `id`, `nameEn`, `nameAr`, `imageUrl`, `distance`, `rating`.
- `hasWheelchair`, `hasElevator`, `hasAccessibleBathroom`, `hasBraille`.

### الـ Cubit

- `load()`: جلب الفئات والأماكن القريبة من `HomeRepository`.
- `selectCategory(id?)`: تغيير الفئة المختارة.
- `setSearchQuery(query)`: تحديث نص البحث.

### الواجهة

- أنيميشن تدريجي (stagger) لأقسام الصفحة (بحث، فئات، أماكن، زر نقل، خريطة).
- دعم RTL عبر `RtlUtils`.
- عرض الاسم حسب اللغة: `isAr ? nameAr : nameEn`.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/home/ui/home_screen.dart` | الشاشة الرئيسية والـ UI |
| `lib/features/home/cubit/home_cubit.dart` | تحميل البيانات وتصفية الفئة والبحث |
| `lib/features/home/cubit/home_state.dart` | HomeState |
| `lib/features/home/data/model/nearby_place.dart` | نموذج المكان القريب |
| `lib/features/home/data/model/place_category.dart` | نموذج الفئة |
| `lib/features/home/ui/widgets/nearby_place_card.dart` | بطاقة مكان واحد |
| `lib/features/home/ui/widgets/map_preview_section.dart` | قسم الخريطة (placeholder) |
| `lib/features/home/data/repository/home_repository.dart` / `_impl` | جلب الفئات والأماكن |

## ملاحظات للمطورين

- زر "حجز نقل سريع" حالياً لا يربط التنقل؛ يمكن ربطه بتبويب النقل أو صفحة الحجز.
- قسم الخريطة placeholder؛ يمكن استبداله بخريطة حقيقية (مثل Google Maps).
- التصفية حسب `searchQuery` يمكن تنفيذها في الـ cubit أو في الـ repository عند ربط API.
