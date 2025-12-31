// core/utils/validators.dart

class Validators {
  /// التحقق من البريد الإلكتروني
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value.trim())) {
      return 'بريد إلكتروني غير صالح';
    }

    return null;
  }

  /// التحقق من كلمة المرور
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }

    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }

    return null;
  }

  /// التحقق من أن الحقل مملوء (عام)
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName مطلوب';
    }

    return null;
  }

  /// التحقق من رقم الهاتف
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب';
    }

    // يقبل أرقام مصرية (11 رقم) أو أي أرقام دولية
    final phoneRegex = RegExp(r'^[0-9]{7,15}$');
    
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[^\d]'), ''))) {
      return 'رقم هاتف غير صالح (7-15 أرقام)';
    }

    return null;
  }

  /// التحقق من تطابق كلمتي المرور
  static String? validatePasswordMatch(
    String? password,
    String? confirmPassword,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }

    if (password != confirmPassword) {
      return 'كلمات المرور غير متطابقة';
    }

    return null;
  }

  /// التحقق من الاسم الكامل
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'الاسم بالكامل مطلوب';
    }

    if (value.length < 3) {
      return 'الاسم يجب أن يكون 3 أحرف على الأقل';
    }

    // اسم يحتوي على كلمتين على الأقل
    if (!value.contains(' ')) {
      return 'الاسم يجب أن يحتوي على الاسم الأول والأخير';
    }

    return null;
  }
}
