# فيتشر الإشعارات (Notifications)

## ماذا يفعل؟

شاشة مخصصة **لعرض إشعارات المستخدم**. حالياً الواجهة بسيطة: عنوان "Notifications" فقط كـ placeholder. النموذج والـ repository جاهزان للتوسع لاحقاً.

## الاستخدامات (المخطط لها)

- عرض قائمة الإشعارات (تأكيد حجز، تذكير، عروض، إلخ).
- تمييز المقروء/غير المقروء.
- فتح تفاصيل مرتبطة بالإشعار (مثلاً الحجز) عند الضغط.

## التفاصيل التقنية

### NotificationModel (الحالي)

- `id` فقط (مطلوب). يمكن لاحقاً إضافة: title, body, date, isRead, type, relatedBookingId، إلخ.

### الواجهة

- `NotificationsPage`: Scaffold مع مركز النص "Notifications" فقط.

### المستودع والـ Cubit

- `NotificationsRepository`: عقد لجلب/تحديث الإشعارات.
- `NotificationsCubit`: جاهز لربط قائمة الإشعارات وتحديث الحالة.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/notifications/ui/notifications_page.dart` | صفحة الإشعارات (placeholder) |
| `lib/features/notifications/data/model/notification_model.dart` | نموذج الإشعار |
| `lib/features/notifications/data/repository/notifications_repository.dart` | عقد المستودع |
| `lib/features/notifications/cubit/notifications_cubit.dart` | Cubit للإشعارات |

## ملاحظات للمطورين

- توسيع `NotificationModel` بـ: title, body, createdAt, isRead, type.
- في الصفحة: استدعاء الـ repository أو الـ Cubit لجلب القائمة وعرضها في ListView.
- يمكن ربط الإشعارات بـ Firebase Cloud Messaging أو backend API لاستقبال الإشعارات الفعلية.
