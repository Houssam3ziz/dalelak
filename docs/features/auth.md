# فيتشر المصادقة (Auth)

## ماذا يفعل؟

يتيح للمستخدم **تسجيل الدخول** أو **إنشاء حساب** باستخدام البريد الإلكتروني وكلمة المرور، أو تسجيل الدخول عبر **Google**. عند النجاح يُستدعى `onSignInSuccess` للانتقال داخل التطبيق.

## الاستخدامات

- تسجيل الدخول (Sign In) بالبريد وكلمة المرور.
- إنشاء حساب جديد (Sign Up) بالبريد وكلمة المرور (الحد الأدنى 6 أحرف).
- تسجيل الدخول بـ Google (زر "أو تابع باستخدام Google").
- إظهار رسائل الخطأ في SnackBar عند فشل العملية.

## التفاصيل التقنية

### حالات المصادقة (AuthStatus)

- `initial`: الحالة الابتدائية.
- `loading`: جاري تنفيذ طلب الدخول أو التسجيل.
- `authenticated`: المستخدم مسجّل دخول (يوجد `UserModel`).
- `unauthenticated`: لا يوجد مستخدم.
- `error`: حدث خطأ (مع `errorMessage`).

### نموذج المستخدم (UserModel)

- `uid`: معرف المستخدم (مطلوب).
- `email`: البريد (اختياري).
- `displayName`: الاسم المعروض (اختياري).
- `photoUrl`: رابط الصورة (اختياري).

### واجهة المستخدم

- نموذج يتبدل بين "تسجيل الدخول" و "إنشاء حساب" عبر زر نصي.
- حقلا البريد وكلمة المرور مع تحقق (validation): البريد يجب أن يحتوي `@` و `.`، وكلمة المرور مطلوبة وفي التسجيل لا تقل عن 6 أحرف.
- إظهار/إخفاء كلمة المرور (أيقونة العين).
- زر تسجيل الدخول عبر Google مع أيقونة SVG.

### المستودع (Repository)

- `signInWithEmailAndPassword`
- `signUpWithEmailAndPassword`
- `signInWithGoogle`
- `signOut`
- `authStateChanges`: Stream لتحديث الحالة عند تغيّر حالة المصادقة.

## الملفات ذات الصلة

| الملف | الوظيفة |
|-------|---------|
| `lib/features/auth/ui/auth_page.dart` | صفحة تسجيل الدخول/التسجيل والـ UI |
| `lib/features/auth/cubit/auth_cubit.dart` | منطق المصادقة والاتصال بالـ repository |
| `lib/features/auth/cubit/auth_state.dart` | AuthStatus و AuthState |
| `lib/features/auth/data/model/user_model.dart` | نموذج المستخدم |
| `lib/features/auth/data/repository/auth_repository.dart` | عقد المستودع |
| `lib/features/auth/data/repository/auth_repository_impl.dart` | تنفيذ المستودع (Firebase عادةً) |

## للمستخدمين النهائيين

- **تسجيل الدخول**: أدخل البريد وكلمة المرور واضغط "تسجيل الدخول".
- **إنشاء حساب**: اضغط "ليس لديك حساب؟" ثم أدخل البريد وكلمة المرور (6 أحرف على الأقل) واضغط "إنشاء حساب".
- **Google**: اضغط "تسجيل الدخول باستخدام Google" واتبع خطوات المتصفح/الحساب.

لإعداد تسجيل الدخول عبر Google على iOS راجع: [GOOGLE_SIGNIN_IOS.md](../GOOGLE_SIGNIN_IOS.md).
