import 'notification_data_source.dart';
import '../models/notification_model.dart';
import 'dart:math';

class NotificationDataSourceImpl implements NotificationDataSource {
  @override
  Future<List<NotificationModel>> fetchNotifications() async {
    await Future.delayed(const Duration(seconds: 1));
    final now = DateTime.now();
    final random = Random();
    final List<String> titles = [
      'تنبيه حركة مشبوهة',
      'تنبيه نظافة',
      'تنبيه جودة الطعام',
      'تنبيه ازدحام',
      'تنبيه حريق',
      'تنبيه دخول غير مصرح',
      'تقرير يومي',
      'تنبيه صيانة',
      'تنبيه درجة حرارة',
      'تنبيه أداء الموظفين',
      'تنبيه نقص أدوات',
      'تنبيه إغلاق كاميرا',
      'تنبيه اكتشاف وجه جديد',
      'تنبيه تجاوز منطقة محظورة',
      'تنبيه تأخير في الخدمة',
    ];
    final List<String> bodies = [
      'تم اكتشاف حركة غير طبيعية في منطقة المراقبة رقم 3.',
      'تم رصد انخفاض مستوى النظافة في المطبخ الرئيسي.',
      'انخفاض تقييم جودة الطعام في وجبة الغداء.',
      'ازدحام شديد في منطقة الاستقبال.',
      'تم تفعيل إنذار الحريق في الطابق الثاني.',
      'تم رصد دخول شخص غير مصرح له إلى المخزن.',
      'تم إكمال مراقبة جميع المناطق بنجاح اليوم.',
      'مطلوب صيانة دورية للكاميرا رقم 5.',
      'ارتفاع درجة حرارة الثلاجة عن الحد المسموح.',
      'انخفاض أداء الموظفين في فترة الذروة.',
      'نقص في أدوات النظافة في دورات المياه.',
      'تم إغلاق كاميرا المراقبة رقم 2 بشكل مفاجئ.',
      'تم اكتشاف وجه جديد غير مسجل في النظام.',
      'تم تجاوز منطقة محظورة من قبل أحد الموظفين.',
      'تأخير في تقديم الطلبات للعملاء.',
    ];
    List<NotificationModel> notifications = List.generate(30, (i) {
      final idx = random.nextInt(titles.length);
      return NotificationModel(
        id: (i + 1).toString(),
        title: titles[idx],
        body: bodies[idx],
        date: now.subtract(Duration(minutes: i * 15 + random.nextInt(10))),
        isRead: random.nextBool(),
      );
    });
    notifications.sort((a, b) => b.date.compareTo(a.date));
    return notifications;
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
} 