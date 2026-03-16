# إصلاح تسجيل الدخول عبر Google على iOS (Lost connection to device)

إذا ظهرت رسالة **Lost connection to device** عند الضغط على "تسجيل الدخول عبر Google"، السبب غالباً نقص إعدادات iOS.

## الخطوات

1. **تفعيل Google Sign-In في Firebase**
   - افتح [Firebase Console](https://console.firebase.google.com/) → مشروعك → **Authentication** → **Sign-in method**.
   - فعّل **Google** واحفظ.

2. **تحميل GoogleService-Info.plist محدّث**
   - من **Project settings** (أيقونة الترس) → **Your apps** → تطبيق iOS.
   - حمّل **GoogleService-Info.plist** من جديد واستبدل الملف الموجود في `ios/Runner/`.

3. **إضافة الـ URL Scheme في Info.plist**
   - افتح الملف المحدّث `GoogleService-Info.plist` وانسخ قيمة **REVERSED_CLIENT_ID** (إن وُجدت).
   - إن لم تكن موجودة، أنشئ **OAuth 2.0 Client ID** من نوع **iOS** في [Google Cloud Console](https://console.cloud.google.com/) → **APIs & Services** → **Credentials**، ثم استخدم الـ Client ID المعكوس (مثل: `com.googleusercontent.apps.XXXXXXXX-YYYY`).
   - في `ios/Runner/Info.plist` تأكد أن **CFBundleURLSchemes** تحتوي على هذه القيمة بالضبط (بدون `com.googleusercontent.apps.` مكرر).

4. **إضافة GIDClientID (إن لزم)**
   - إن كان في `GoogleService-Info.plist` مفتاح **CLIENT_ID**، أضف في `Info.plist`:
   ```xml
   <key>GIDClientID</key>
   <string>قيمة_CLIENT_ID_هنا</string>
   ```

5. **تنظيف وإعادة التشغيل**
   ```bash
   flutter clean && flutter pub get
   ```
   ثم شغّل التطبيق من جديد على الجهاز أو المحاكي.

بعد هذه الخطوات، تسجيل الدخول عبر Google يجب أن يعمل دون "Lost connection to device".
