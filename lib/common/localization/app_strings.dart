import 'package:flutter/widgets.dart';
class AppStrings {
  AppStrings._(this._isAr);

  final bool _isAr;

  static AppStrings of(BuildContext context) =>
      AppStrings._(Localizations.localeOf(context).languageCode == 'ar');

  String _t(String en, String ar) => _isAr ? ar : en;

  String get email => _t('Email', 'البريد الإلكتروني');
  String get password => _t('Password', 'كلمة المرور');
  String get confirmPassword => _t('Confirm Password', 'تأكيد كلمة المرور');
  String get name => _t('Name', 'الاسم');
  String get phoneNumber => _t('Phone Number', 'رقم الهاتف');
  String get login => _t('Login', 'تسجيل الدخول');
  String get forgetPassword => _t('Forget Password ?', 'نسيت كلمة المرور ؟');
  String get forgetPasswordTitle => _t('Forget Password', 'نسيت كلمة المرور');
  String get dontHaveAccount => _t("Don't Have Account ? ", 'ليس لديك حساب ؟ ');
  String get createOne => _t('Create One', 'أنشئ حساب');
  String get or => _t('OR', 'أو');
  String get loginWithGoogle => _t('Login With Google', 'الدخول بواسطة جوجل');
  String get register => _t('Register', 'تسجيل');
  String get avatar => _t('Avatar', 'الصورة الرمزية');
  String get createAccount => _t('Create Account', 'إنشاء حساب');
  String get alreadyHaveAccount => _t('Already Have Account ? ', 'لديك حساب بالفعل ؟ ');
  String get verifyEmail => _t('Verify Email', 'تأكيد البريد');
  String get resetEmailSent => _t(
        'Password reset link has been sent to your email',
        'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك',
      );

  String get search => _t('Search', 'بحث');
  String get watch => _t('Watch', 'شاهد');
  String get screenShots => _t('Screen Shots', 'لقطات من الفيلم');
  String get availableNow => _t('Available Now', 'متاح الآن');
  String get watchNow => _t('Watch Now', 'شاهد الآن');
  String get seeMore => _t('See More', 'المزيد');
  String get comingSoon => _t('Coming Soon', 'قريباً');
  String get logout => _t('Logout', 'تسجيل الخروج');
  String get wishList => _t('Wish List', 'قائمة الأمنيات');
  String get history => _t('History', 'السجل');
  String get watchList => _t('Watch List', 'قائمة المشاهدة');
  String get editProfile => _t('Edit Profile', 'تعديل الملف');
  String get exit => _t('Exit', 'خروج');
  String get pickAvatar => _t('Pick Avatar', 'اختر الصورة');
  String get resetPassword => _t('Reset Password', 'إعادة تعيين كلمة المرور');
  String get updateData => _t('Update Data', 'تحديث البيانات');
  String get deleteAccount => _t('Delete Account', 'حذف الحساب');
  String get deleteAccountTitle => _t('Delete Account', 'حذف الحساب');
  String get deleteAccountMessage => _t(
        'This will permanently delete your account and all your saved movies. This cannot be undone.',
        'سيتم حذف حسابك وجميع أفلامك المحفوظة نهائياً ولا يمكن التراجع عن ذلك.',
      );
  String get deleteAccountPasswordHint => _t(
        'Enter your password to confirm',
        'أدخل كلمة المرور للتأكيد',
      );
  String get cancel => _t('Cancel', 'إلغاء');
  String get delete => _t('Delete', 'حذف');
  String get profileUpdated =>
      _t('Profile updated successfully', 'تم تحديث البيانات بنجاح');

  String get loadError => _t('Could not load movies', 'تعذر تحميل الأفلام');
  String get retry => _t('Retry', 'إعادة المحاولة');

  String get noTrailer => _t(
    'No video available for this movie',
    'لا يوجد فيديو متاح لهذا الفيلم',
  );

  String genreName(String key) {
    switch (key) {
      case 'action':
        return _t('Action', 'أكشن');
      case 'adventure':
        return _t('Adventure', 'مغامرة');
      case 'animation':
        return _t('Animation', 'أنيميشن');
      case 'biography':
        return _t('Biography', 'سيرة ذاتية');
      case 'drama':
        return _t('Drama', 'دراما');
      default:
        return key;
    }
  }


  String authError(String code) {
    switch (code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return _t('Invalid email or password', 'البريد أو كلمة المرور غير صحيحة');
      case 'invalid-email':
        return _t('Invalid email address', 'البريد الإلكتروني غير صالح');
      case 'email-already-in-use':
        return _t('This email is already registered', 'هذا البريد مسجل بالفعل');
      case 'weak-password':
        return _t('Password is too weak', 'كلمة المرور ضعيفة');
      case 'user-disabled':
        return _t('This account has been disabled', 'تم تعطيل هذا الحساب');
      case 'too-many-requests':
        return _t('Too many attempts, try again later', 'محاولات كثيرة، حاول لاحقاً');
      case 'requires-recent-login':
        return _t(
          'Please log in again then try again',
          'سجّل الدخول مرة أخرى ثم حاول من جديد',
        );
      case 'network-request-failed':
        return _t('Check your internet connection', 'تأكد من اتصالك بالإنترنت');
      default:
        return _t('Something went wrong, try again', 'حدث خطأ ما، حاول مرة أخرى');
    }
  }
}
