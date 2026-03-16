# فيتشر التعريف بالتطبيق (Onboarding)

## ماذا يفعل؟

يعرض للمستخدم **شاشات تعريفية** (عددها 3) عند أول استخدام للتطبيق. كل شريحة تحتوي عنواناً ونصاً فرعياً. في الشريحة الأخيرة يظهر زر "لنبدأ" (Get Started) الذي يحفظ أن المستخدم أنهى الـ onboarding ويستدعي `onCompleted` للانتقال (مثلاً لصفحة تسجيل الدخول أو الرئيسية).

## الاستخدامات

- تعريف المستخدم الجديد بميزات التطبيق أو اسم التطبيق.
- عرض 3 شاشات مع تمرير أفقي (PageView).
- حفظ حالة "تم عرض الـ onboarding" عبر `OnboardingRepository.setOnboardingCompleted()` حتى لا تُعرض مرة أخرى.
- عند الضغط "التالي" ينتقل للشريحة التالية، وعند الشريحة الأخيرة "لنبدأ" يُكمل الـ onboarding ويُنفّذ الـ callback.

## التفاصيل التقنية

- **عدد الشرائح**: 3 (ثابت في `OnboardingCubit.pageCount`).
- **التحكم**: `OnboardingCubit` يخزّن رقم الصفحة الحالية (0, 1, 2).
- **الدوال**:
  - `nextPage()`: الانتقال للصفحة التالية.
  - `setPage(int index)`: الانتقال لصفحة محددة (يُستدعى من `onPageChanged`).
  - `completeOnboarding()`: استدعاء `_repository.setOnboardingCompleted()`.
- **الواجهة**: عناوين الشرائح مأخوذة من الترجمة (مثل `appTitle` و `appTitleAr`) مع رقم الشريحة.
- **الأنيميشن**: كل شريحة تظهر بـ Fade و Slide بسيطين (500ms).

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/onboarding/ui/onboarding_page.dart` | PageView والشرائح والزر |
| `lib/features/onboarding/cubit/onboarding_cubit.dart` | إدارة رقم الصفحة وإكمال الـ onboarding |
| `lib/features/onboarding/data/repository/onboarding_repository.dart` | عقد المستودع |
| `lib/features/onboarding/data/repository/onboarding_repository_impl.dart` | حفظ "تم إكمال الـ onboarding" (مثلاً SharedPreferences) |

## ملاحظات للمطورين

- الصفحة تحتاج `OnboardingRepository` واختيارياً `onCompleted` للتنقل بعد الإكمال.
- النصوص الحالية تستخدم `l10n.appTitle` و `l10n.appTitleAr`؛ يمكن استبدالها بنصوص أو صور مخصصة لكل شريحة.
