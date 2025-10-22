class StringUtils {
  // التحقق من صحة البريد الإلكتروني
  static bool isValidEmail(String email) {
    return RegExp(
      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    ).hasMatch(email);
  }

  // التحقق من صحة رقم الهاتف
  static bool isValidPhone(String phone) {
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  // التحقق من أن النص فارغ
  static bool isNullOrEmpty(String? text) {
    return text == null || text.trim().isEmpty;
  }

  // التحقق من أن النص ليس فارغاً
  static bool isNotNullOrEmpty(String? text) {
    return !isNullOrEmpty(text);
  }

  // تحويل النص إلى حروف كبيرة
  static String toUpperCase(String text) {
    return text.toUpperCase();
  }

  // تحويل النص إلى حروف صغيرة
  static String toLowerCase(String text) {
    return text.toLowerCase();
  }

  // تحويل الحرف الأول إلى حرف كبير
  static String capitalize(String text) {
    if (isNullOrEmpty(text)) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  // تحويل الحرف الأول من كل كلمة إلى حرف كبير
  static String capitalizeEachWord(String text) {
    if (isNullOrEmpty(text)) return text;
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  // إزالة المسافات الزائدة
  static String trimAll(String text) {
    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  // تحويل النص إلى slug
  static String toSlug(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s-]'), '')
        .replaceAll(RegExp(r'[-\s]+'), '-');
  }

  // تقصير النص إلى طول معين
  static String truncate(String text, int length, {String suffix = '...'}) {
    if (text.length <= length) return text;
    return text.substring(0, length) + suffix;
  }

  // عكس النص
  static String reverse(String text) {
    return String.fromCharCodes(text.runes.toList().reversed);
  }

  // عد الكلمات في النص
  static int countWords(String text) {
    return text.split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }

  // التحقق من أن النص يحتوي على أرقام فقط
  static bool isNumeric(String text) {
    return RegExp(r'^[0-9]+$').hasMatch(text);
  }

  // التحقق من أن النص يحتوي على حروف فقط
  static bool isAlpha(String text) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(text);
  }

  // التحقق من أن النص يحتوي على حروف وأرقام فقط
  static bool isAlphanumeric(String text) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(text);
  }

  // إزالة علامات التشكيل من النص العربي
  static String removeDiacritics(String text) {
    return text.replaceAll(RegExp(r'[\u064B-\u0652]'), '');
  }

  // تحويل الأرقام إلى كلمات عربية
  static String numberToArabicWords(int number) {
    final units = ['', 'واحد', 'اثنان', 'ثلاثة', 'أربعة', 'خمسة', 'ستة', 'سبعة', 'ثمانية', 'تسعة'];
    final tens = ['', 'عشرة', 'عشرون', 'ثلاثون', 'أربعون', 'خمسون', 'ستون', 'سبعون', 'ثمانون', 'تسعون'];
    final hundreds = ['', 'مائة', 'مئتان', 'ثلاثمائة', 'أربعمائة', 'خمسمائة', 'ستمائة', 'سبعمائة', 'ثمانمائة', 'تسعمائة'];

    if (number == 0) return 'صفر';
    if (number < 0) return 'سالب ' + numberToArabicWords(number.abs());
    if (number < 10) return units[number];
    if (number < 20) return units[number % 10] + ' عشر';
    if (number < 100) {
      final unit = units[number % 10];
      final ten = tens[number ~/ 10];
      return unit.isEmpty ? ten : '$unit و$ten';
    }
    if (number < 1000) {
      final hundred = hundreds[number ~/ 100];
      final remainder = number % 100;
      return remainder == 0 ? hundred : '$hundred و${numberToArabicWords(remainder)}';
    }
    return number.toString();
  }
} 
