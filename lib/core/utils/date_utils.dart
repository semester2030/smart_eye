import 'package:intl/intl.dart';
import 'package:hijri/hijri_calendar.dart';

class DateUtils {
  // تنسيق التاريخ بالصيغة المطلوبة
  static String formatDate(DateTime date, {String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).format(date);
  }

  // تحويل النص إلى تاريخ
  static DateTime? parseDate(String date, {String format = 'yyyy-MM-dd'}) {
    try {
      return DateFormat(format).parse(date);
    } catch (e) {
      return null;
    }
  }

  // الحصول على التاريخ الحالي
  static DateTime get today => DateTime.now();

  // الحصول على التاريخ الهجري
  static String getHijriDate(DateTime date) {
    final hijri = HijriCalendar.fromDate(date);
    return '${hijri.hDay}/${hijri.hMonth}/${hijri.hYear}';
  }

  // إضافة أيام إلى تاريخ
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }

  // طرح أيام من تاريخ
  static DateTime subtractDays(DateTime date, int days) {
    return date.subtract(Duration(days: days));
  }

  // حساب الفرق بين تاريخين بالأيام
  static int daysBetween(DateTime from, DateTime to) {
    return to.difference(from).inDays;
  }

  // التحقق من أن التاريخ اليوم
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  // التحقق من أن التاريخ بالأمس
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  // التحقق من أن التاريخ غداً
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day;
  }

  // الحصول على اسم اليوم من التاريخ
  static String getDayName(DateTime date, {String locale = 'ar'}) {
    return DateFormat('EEEE', locale).format(date);
  }

  // الحصول على اسم الشهر من التاريخ
  static String getMonthName(DateTime date, {String locale = 'ar'}) {
    return DateFormat('MMMM', locale).format(date);
  }

  // تنسيق الوقت
  static String formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  // الحصول على الوقت المنقضي
  static String getTimeAgo(DateTime date, {String locale = 'ar'}) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} سنة';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} شهر';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} يوم';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ساعة';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} دقيقة';
    } else {
      return 'الآن';
    }
  }
} 
