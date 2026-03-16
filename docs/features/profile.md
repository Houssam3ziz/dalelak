# فيتشر الملف الشخصي (Profile)

## ماذا يفعل؟

يعرض **إعدادات المستخدم والتطبيق**:

- **المستخدم**: صورة رمزية (avatar) واسم "User" (يمكن ربطه لاحقاً بالبيانات الحقيقية).
- **تفضيلات إمكانية الوصول**: مفتاح "إظهار الأماكن المتاحة للكرسي المتحرك فقط" (Show only wheelchair accessible).
- **اللغة**: اختيار بين English و العربية عبر SegmentedButton.
- **المظهر (Theme)**: اختيار بين فاتح (Light)، داكن (Dark)، أو تلقائي حسب النظام (System).

## الاستخدامات

- تغيير لغة التطبيق (عربي / إنجليزي).
- تغيير المظهر (فاتح / داكن / تلقائي).
- تفعيل/إلغاء تصفية الأماكن حسب إمكانية الوصول للكرسي المتحرك (هذا التفضيل يمكن استخدامه في شاشات الأماكن والرئيسية لاحقاً).

## التفاصيل التقنية

### الإعدادات (Settings)

- الصفحة تستخدم `SettingsCubit` (من `core/settings`) لعرض وتغيير:
  - **اللغة**: `resolveLocale()` و `setLocale(Locale(code))`.
  - **المظهر**: `state.themeMode` و `setThemeMode(ThemeMode)`.
- تفضيل "إظهار الكرسي المتحرك فقط" يُخزَن في state محلي `_showOnlyWheelchairAccessible` (يمكن ربطه لاحقاً بـ ProfileCubit أو SharedPreferences).

### UserPreferences (في ProfileCubit)

- `localeLanguageCode`: كود اللغة.
- `themeModeIndex`: 0 = فاتح، 1 = داكن، 2 = تلقائي (حسب التنفيذ).
- `showOnlyWheelchairAccessible`: bool.

### الواجهة

- قائمة عمودية: Avatar، اسم المستخدم، ثم أقسام "تفضيلات إمكانية الوصول"، "اللغة"، "المظهر".
- SegmentedButton للغة وللمظهر.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/profile/ui/profile_page.dart` | واجهة الملف الشخصي والإعدادات |
| `lib/features/profile/cubit/profile_cubit.dart` | تفضيلات المستخدم (لغة، مظهر، كرسي متحرك) |
| `lib/features/profile/data/model/user_preferences.dart` | نموذج التفضيلات |
| `lib/features/profile/data/repository/profile_repository.dart` | عقد المستودع (حفظ/تحميل التفضيلات) |
| `lib/core/settings/settings_cubit.dart` | إعدادات التطبيق (لغة ومظهر) المستخدمة في الصفحة |

## ملاحظات للمطورين

- الصفحة تعتمد على `SettingsCubit` للغة والمظهر؛ قد يكون هناك تكامل مع `ProfileCubit` و `UserPreferences` لمركزة كل التفضيلات في مكان واحد.
- ربط `_showOnlyWheelchairAccessible` بـ ProfileCubit أو الإعدادات العامة يسمح لشاشات Home و Places بقراءة هذا التفضيل وتصفية النتائج.
