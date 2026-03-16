# هيكلة مشروع دلّك (Dalelak)

توثيق يشرح تقسيمة المشروع بالكامل: المجلدات، الملفات، التوزيع، ومخططات مبسطة.

---

## 1. نظرة عامة

**دلّك** تطبيق Flutter موجّه لذوي الاحتياجات الخاصة: استكشاف أماكن مناسبة، حجز نقل متاح، وإدارة الحجوزات. المشروع منظم على أساس **Feature-first** مع طبقة **Core** مشتركة و**App** للتشغيل والتوجيه.

| الطبقة | الوظيفة |
|--------|---------|
| **app** | تشغيل التطبيق، التوجيه (GoRouter)، الشيل الرئيسي (تبويبات) |
| **core** | الثيم، الويدجتات المشتركة، الإعدادات، الثوابت، الأدوات |
| **features** | كل فيتشر مستقل (ui, cubit, data) |
| **l10n** | الترجمة (عربي / إنجليزي) |

---

## 2. مخطط الهيكلة العامة

```mermaid
flowchart TB
    subgraph ROOT["جذر المشروع (dalelak)"]
        PUB["pubspec.yaml"]
        MAIN["main.dart"]
        FIREBASE["firebase_options.dart"]
    end

    subgraph LIB["lib/"]
        subgraph APP["app/"]
            A_APP["app.dart"]
            A_ROUTER["navigation/app_router.dart"]
            A_NAV["navigation/nav_destination.dart"]
            A_SHELL["navigation/main_shell.dart"]
        end

        subgraph CORE["core/"]
            C_THEME["theme/"]
            C_WIDGETS["widgets/"]
            C_SETTINGS["settings/"]
            C_UTILS["utils/"]
            C_CONST["constants/"]
            C_ERRORS["errors/"]
        end

        subgraph FEATURES["features/"]
            F_SPLASH["splash/"]
            F_AUTH["auth/"]
            F_ONBOARD["onboarding/"]
            F_HOME["home/"]
            F_PLACES["places/"]
            F_TRANSPORT["transport/"]
            F_BOOKING["booking/"]
            F_PROFILE["profile/"]
            F_NOTIF["notifications/"]
            F_REVIEWS["reviews/"]
        end

        L10N["l10n/"]
    end

    subgraph ASSETS["assets/"]
        ASSET_IMG["images/"]
        ASSET_FONTS["fonts/Alexandria/"]
    end

    subgraph DOCS["docs/"]
        DOC_FEAT["features/*.md"]
        DOC_OTHER["GOOGLE_SIGNIN_IOS.md"]
    end

    MAIN --> A_APP
    MAIN --> A_ROUTER
    A_APP --> CORE
    A_ROUTER --> FEATURES
```

---

## 3. مخطط تدفق التطبيق (التوجيه)

```mermaid
stateDiagram-v2
    [*] --> Splash
    Splash --> Onboarding: أول استخدام
    Splash --> Auth: لم يسجّل دخول
    Splash --> Main: مسجّل دخول
    Onboarding --> Auth: انتهى التعريف
    Auth --> Main: تسجيل دخول ناجح
    Main --> Home
    Main --> Places
    Main --> Transport
    Main --> Bookings
    Main --> Profile
    Profile --> Auth: تسجيل الخروج
```

---

## 4. مخطط هيكل كل Feature

كل فيتشر يتبع نفس النمط تقريباً:

```mermaid
flowchart LR
    subgraph FEATURE["feature/ (مثال: auth)"]
        UI["ui/"]
        CUBIT["cubit/"]
        DATA["data/"]
    end

    UI --> CUBIT
    CUBIT --> DATA

    subgraph UI_F["ui/"]
        PAGE["*_page.dart / *_screen.dart"]
    end

    subgraph CUBIT_F["cubit/"]
        CUBIT_FILE["*_cubit.dart"]
        STATE["*_state.dart"]
    end

    subgraph DATA_F["data/"]
        MODEL["model/"]
        REPO["repository/"]
    end
```

---

## 5. شجرة المجلدات والملفات (تفصيلية)

### 5.1 جذر المشروع

```
dalelak/
├── lib/                    # كود التطبيق (Dart)
├── assets/                 # صور، خطوط، إلخ
├── docs/                   # توثيق
├── android/                # مشروع Android
├── ios/                    # مشروع iOS
├── pubspec.yaml            # الاعتماديات والأصول والخطوط
├── analysis_options.yaml   # إعدادات المحلل (Lint)
├── l10n.yaml               # إعدادات الترجمة (AR/EN)
├── devtools_options.yaml   # إعدادات DevTools
└── README.md
```

### 5.2 مجلد `lib/`

```
lib/
├── main.dart                      # نقطة الدخول: Firebase, SharedPreferences, تشغيل App
├── firebase_options.dart          # إعدادات Firebase (مولّد)
│
├── app/                           # طبقة التطبيق
│   ├── app.dart                   # DalelakApp: MaterialApp.router, ثيم، لغة
│   └── navigation/
│       ├── app_router.dart        # GoRouter، المسارات، MainShellWithNav
│       ├── nav_destination.dart   # enum التبويبات (home, places, transport, bookings, profile)
│       └── main_shell.dart         # MainShell (بديل للشيل؛ حالياً المستخدم هو MainShellWithNav داخل app_router)
│
├── core/                          # مشترك بين كل الفيتشرات
│   ├── constants/
│   │   └── app_constants.dart     # ثوابت (مثل minTouchTargetSize, appName)
│   ├── errors/
│   │   └── app_failure.dart       # نموذج الأخطاء/الفشل
│   ├── settings/
│   │   └── settings_cubit.dart    # الإعدادات: لغة، ثيم (فاتح/داكن/تلقائي)
│   ├── theme/
│   │   ├── app_theme.dart         # lightTheme, darkTheme, fontFamily
│   │   ├── app_colors.dart        # ألوان الفاتح والداكن
│   │   └── app_text_styles.dart   # أنماط النص (headline, title, body, label)
│   ├── utils/
│   │   ├── rtl_utils.dart         # مساعدات RTL (padding، إلخ)
│   │   └── typedefs.dart          # تعريفات نوعية مشتركة
│   └── widgets/
│       ├── app_header.dart        # شريط العنوان المشترك
│       ├── app_search_bar.dart    # شريط البحث
│       ├── primary_button.dart   # زر أساسي
│       └── access_card.dart       # بطاقة مكان مع أيقونات إمكانية الوصول
│
├── l10n/                          # الترجمة
│   ├── app_ar.arb                 # نصوص عربية
│   ├── app_en.arb                 # نصوص إنجليزية
│   ├── app_localizations.dart     # واجهة الترجمة (مولّد)
│   ├── app_localizations_ar.dart
│   └── app_localizations_en.dart
│
└── features/                      # الفيتشرات
    ├── splash/
    ├── auth/
    ├── onboarding/
    ├── home/
    ├── places/
    ├── transport/
    ├── booking/
    ├── profile/
    ├── notifications/
    └── reviews/
```

### 5.3 تفصيل كل Feature تحت `lib/features/`

```
features/
│
├── splash/
│   ├── ui/
│   │   └── splash_page.dart       # شاشة الافتتاحية + أيقونات التحميل
│   └── cubit/
│       └── splash_cubit.dart      # Timer ثم emit(true) للتوجيه
│
├── auth/
│   ├── ui/
│   │   └── auth_page.dart         # تسجيل الدخول / إنشاء حساب + Google
│   ├── cubit/
│   │   ├── auth_cubit.dart        # signIn, signUp, signOut, Google
│   │   └── auth_state.dart        # AuthStatus, user, errorMessage
│   └── data/
│       ├── model/
│       │   └── user_model.dart    # uid, email, displayName, photoUrl
│       ├── repository/
│       │   ├── auth_repository.dart
│       │   └── auth_repository_impl.dart  # Firebase Auth + Google
│
├── onboarding/
│   ├── ui/
│   │   └── onboarding_page.dart  # PageView شرائح التعريف
│   ├── cubit/
│   │   └── onboarding_cubit.dart # رقم الصفحة، إكمال الـ onboarding
│   └── data/
│       └── repository/
│           ├── onboarding_repository.dart
│           └── onboarding_repository_impl.dart  # SharedPreferences
│
├── home/
│   ├── ui/
│   │   ├── home_screen.dart      # بحث، فئات، أماكن قريبة، زر نقل، خريطة
│   │   └── widgets/
│   │       ├── nearby_place_card.dart
│   │       └── map_preview_section.dart
│   ├── cubit/
│   │   ├── home_cubit.dart       # load, selectCategory, setSearchQuery
│   │   └── home_state.dart       # categories, places, selectedCategoryId, searchQuery
│   └── data/
│       ├── model/
│       │   ├── nearby_place.dart
│       │   └── place_category.dart
│       └── repository/
│           ├── home_repository.dart
│           └── home_repository_impl.dart
│
├── places/
│   ├── ui/
│   │   └── places_page.dart       # قائمة الأماكن (AccessCard)
│   ├── cubit/
│   │   └── places_cubit.dart
│   └── data/
│       ├── model/
│       │   └── place_model.dart
│       └── repository/
│           ├── places_repository.dart
│           └── places_repository_impl.dart
│
├── transport/
│   ├── ui/
│   │   └── transport_page.dart   # نوع النقل، من/إلى، تاريخ/وقت، حجز
│   ├── cubit/
│   │   └── transport_cubit.dart
│   └── data/
│       ├── model/
│       │   └── transport_option.dart
│       └── repository/
│           └── transport_repository.dart
│
├── booking/
│   ├── ui/
│   │   └── bookings_page.dart    # placeholder قائمة الحجوزات
│   ├── cubit/
│   │   └── booking_cubit.dart
│   └── data/
│       ├── model/
│       │   └── booking_model.dart
│       └── repository/
│           └── booking_repository.dart
│
├── profile/
│   ├── ui/
│   │   └── profile_page.dart     # إعدادات، لغة، ثيم، كرسي متحرك، تسجيل خروج
│   ├── cubit/
│   │   └── profile_cubit.dart
│   └── data/
│       ├── model/
│       │   └── user_preferences.dart
│       └── repository/
│           └── profile_repository.dart
│
├── notifications/
│   ├── ui/
│   │   └── notifications_page.dart  # placeholder
│   ├── cubit/
│   │   └── notifications_cubit.dart
│   └── data/
│       ├── model/
│       │   └── notification_model.dart
│       └── repository/
│           └── notifications_repository.dart
│
└── reviews/
    ├── ui/
    │   └── reviews_page.dart     # placeholder
    ├── cubit/
    │   └── reviews_cubit.dart
    └── data/
        ├── model/
        │   └── review_model.dart
        └── repository/
            └── reviews_repository.dart
```

### 5.4 مجلد `assets/`

```
assets/
├── images/
│   ├── splash/                  # (يُفترض وجود splash-one.png هنا)
│   └── Google_Favicon_2025.svg   # أيقونة زر Google
└── fonts/
    └── Alexandria/
        ├── README.txt
        ├── OFL.txt
        └── Alexandria-VariableFont_wght.ttf   # (يُضاف يدوياً)
```

### 5.5 مجلد `docs/`

```
docs/
├── PROJECT_STRUCTURE.md         # هذا الملف
├── GOOGLE_SIGNIN_IOS.md         # إعداد تسجيل الدخول بـ Google على iOS
└── features/
    ├── README.md                # فهرس الفيتشرات
    ├── splash.md
    ├── auth.md
    ├── onboarding.md
    ├── home.md
    ├── places.md
    ├── profile.md
    ├── transport.md
    ├── notifications.md
    ├── reviews.md
    └── booking.md
```

---

## 6. توزيع الملفات حسب النوع

| النوع | الموقع | عدد تقريبي |
|-------|--------|------------|
| **صفحات/شاشات (UI)** | `features/*/ui/*.dart` | 10 |
| **Cubits + State** | `features/*/cubit/*.dart` | 20+ |
| **Models** | `features/*/data/model/*.dart` | 11 |
| **Repositories** | `features/*/data/repository/*.dart` | 14 |
| **ويدجتات مشتركة** | `core/widgets/*.dart` | 4 |
| **ثيم وألوان** | `core/theme/*.dart` | 3 |
| **توجيه** | `app/navigation/*.dart` | 3 |
| **ترجمة** | `l10n/*.arb` + مولّد | 2 arb + 3 dart |

---

## 7. الاعتماديات الرئيسية (من pubspec.yaml)

| الحزمة | الاستخدام |
|--------|-----------|
| `flutter` / `flutter_localizations` | الواجهة والترجمة |
| `bloc` / `flutter_bloc` | إدارة الحالة (Cubit) |
| `go_router` | التوجيه |
| `firebase_core` / `firebase_auth` | المصادقة |
| `google_sign_in` | تسجيل الدخول بـ Google |
| `shared_preferences` | حفظ إعدادات محلية (مثل إكمال الـ onboarding) |
| `intl` | التنسيق والترجمة |
| `svg_flutter` | عرض SVG (أيقونة Google) |

---

## 8. ملخص سريع للمطورين

- **إضافة فيتشر جديد**: أنشئ مجلد تحت `features/` مع `ui/`, `cubit/`, `data/` (model + repository) ثم أضف المسار والـ BlocProvider في `app_router.dart` إن لزم.
- **إضافة صفحة داخل الشيل**: عدّل قائمة `_tabs` وـ `NavDestination` في `app_router.dart` وـ `nav_destination.dart`.
- **تعديل الثيم أو الخط**: `core/theme/app_theme.dart` وـ `app_text_styles.dart`.
- **نصوص التطبيق**: `lib/l10n/app_ar.arb` وـ `app_en.arb` ثم `flutter gen-l10n`.
- **تفاصيل كل فيتشر**: راجع `docs/features/README.md` وملفات الـ feature المطلوب.

---

*آخر تحديث: بناءً على هيكل المشروع الحالي.*
