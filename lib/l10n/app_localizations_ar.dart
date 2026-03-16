// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Dalelak';

  @override
  String get appTitleAr => 'دليلك';

  @override
  String get home => 'الرئيسية';

  @override
  String get places => 'الأماكن';

  @override
  String get transport => 'النقل';

  @override
  String get bookings => 'الحجوزات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get search => 'بحث';

  @override
  String get searchHint => 'ابحث عن أماكن...';

  @override
  String get nearbyPlaces => 'أماكن قريبة متاحة';

  @override
  String get quickBookTransport => 'حجز نقل سريع';

  @override
  String get mapPreview => 'الخريطة';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get signInWithGoogle => 'تسجيل الدخول بـ Google';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get passwordMinLength => '6 أحرف على الأقل';

  @override
  String get orContinueWith => 'أو تابع باستخدام';

  @override
  String get alreadyHaveAccount => 'لديك حساب؟ سجّل الدخول';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟ سجّل الآن';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get accessibilityPreferences => 'تفضيلات إمكانية الوصول';

  @override
  String get showOnlyWheelchairAccessible =>
      'إظهار الأماكن المتاحة للكرسي المتحرك فقط';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'غامق';

  @override
  String get system => 'حسب الجهاز';

  @override
  String get wheelchairVan => 'فان كرسي متحرك';

  @override
  String get standardWithRamp => 'عادي مع منحدر';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get dateAndTime => 'التاريخ والوقت';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get skip => 'تخطي';

  @override
  String get wheelchair => 'متاح للكرسي المتحرك';

  @override
  String get elevator => 'مصعد';

  @override
  String get accessibleBathroom => 'حمام متاح';

  @override
  String get braille => 'برايل';

  @override
  String get rating => 'التقييم';

  @override
  String get distance => 'المسافة';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get firstNameHint => 'أدخل الاسم الأول';

  @override
  String get lastName => 'الاسم الأخير';

  @override
  String get lastNameHint => 'أدخل الاسم الأخير';

  @override
  String get phone => 'رقم الموبايل';

  @override
  String get phoneHint => 'أدخل رقم الموبايل';

  @override
  String get address => 'العنوان';

  @override
  String get addressHint => 'أدخل عنوانك';

  @override
  String get editProfile => 'تعديل البيانات';

  @override
  String get editProfileSheetTitle => 'تعديل البيانات';

  @override
  String get languageSheetTitle => 'اللغة';

  @override
  String get themeSheetTitle => 'المظهر';

  @override
  String get accessibilitySheetTitle => 'إمكانية الوصول';

  @override
  String get signOutSheetTitle => 'تسجيل الخروج';

  @override
  String get confirmSignOut => 'هل أنت متأكد من تسجيل الخروج؟';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'أدخل بريداً إلكترونياً صحيحاً';

  @override
  String get invalidPhone => 'أدخل رقماً صحيحاً (١٠–١٥ رقم)';

  @override
  String get nameTooLong => 'الاسم ٥٠ حرفاً كحد أقصى';

  @override
  String profileEditAfterDays(int days) {
    return 'يمكنك تعديل البيانات بعد $days يوماً';
  }

  @override
  String get profileUpdated => 'تم تحديث الملف';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';
}
