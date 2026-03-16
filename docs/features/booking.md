# فيتشر الحجوزات (Booking)

## ماذا يفعل؟

شاشة لعرض **حجوزات المستخدم** (نقل، أماكن، إلخ). حالياً الواجهة بسيطة: عنوان "Bookings" فقط كـ placeholder. النموذج والـ repository جاهزان للتوسع.

## الاستخدامات (المخطط لها)

- عرض قائمة الحجوزات القادمة والماضية.
- عرض تفاصيل كل حجز: نوع الخدمة، التاريخ، الوقت، من – إلى، الحالة (مؤكد، ملغى، مكتمل).
- إلغاء أو تعديل حجز.
- الربط مع فيتشر النقل (Transport) عند تنفيذ "حجز نقل سريع".

## التفاصيل التقنية

### BookingModel (الحالي)

- `id` فقط (مطلوب). يمكن لاحقاً إضافة: userId, type (transport/place), transportOptionId, from, to, date, time, status, createdAt، إلخ.

### الواجهة

- `BookingsPage`: Scaffold مع نص "Bookings" في المنتصف (headlineMedium).

### المستودع والـ Cubit

- `BookingRepository`: عقد لجلب/إنشاء/تحديث/إلغاء الحجوزات.
- `BookingCubit`: جاهز لإدارة قائمة الحجوزات والحالة.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/booking/ui/bookings_page.dart` | صفحة الحجوزات (placeholder) |
| `lib/features/booking/data/model/booking_model.dart` | نموذج الحجز |
| `lib/features/booking/data/repository/booking_repository.dart` | عقد المستودع |
| `lib/features/booking/cubit/booking_cubit.dart` | Cubit للحجوزات |

## ملاحظات للمطورين

- توسيع `BookingModel` بحسب نوع الخدمة: للنقل (from, to, date, time, transportType)، ولأماكن إن وُجدت.
- بعد تنفيذ "حجز نقل سريع" في Transport، إنشاء حجز عبر `BookingRepository` وإظهاره في هذه الصفحة.
- إضافة تبويبات أو فلاتر: قادم / ماضي / ملغى.
