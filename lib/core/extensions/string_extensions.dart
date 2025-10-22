/// String extensions
/// امتدادات String
extension StringExtensions on String {
  /// Check if string is empty or null
  /// التحقق من أن النص فارغ أو null
  bool get isNullOrEmpty => trim().isEmpty;
  
  /// Capitalize first letter
  /// جعل الحرف الأول كبير
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  /// Check if valid email
  /// التحقق من أن البريد الإلكتروني صالح
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    );
    return emailRegex.hasMatch(this);
  }
  
  /// Check if valid phone
  /// التحقق من أن رقم الهاتف صالح
  bool get isValidPhone {
    final phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');
    return phoneRegex.hasMatch(this);
  }
}

