import '../models/report_model.dart';
import '../../domain/usecases/generate_report_usecase.dart';

/// Remote data source for report operations
/// مصدر البيانات البعيد لعمليات التقارير
abstract class ReportRemoteDataSource {
  Future<ReportModel> generateReport(GenerateReportParams params);
  Future<ReportModel> getReportById(String id);
  Future<List<ReportModel>> getReportsByType(String type);
  Future<void> deleteReport(String id);
}

class ReportRemoteDataSourceImpl implements ReportRemoteDataSource {
  @override
  Future<ReportModel> generateReport(GenerateReportParams params) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(const Duration(seconds: 1));

    final now = DateTime.now();

    switch (params.type) {
      case 'monitoring':
        return ReportModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: params.type,
          startDate: params.startDate,
          endDate: params.endDate,
          createdAt: now,
          data: {
            'type': 'monitoring',
            'status': 'completed',
            'generatedAt': now.toIso8601String(),
          },
          totalMonitoringHours: 24,
          activeCamerasCount: 8,
          significantEvents: [
            {
              'time': '10:30 صباحاً',
              'description': 'تجمع غير عادي للزبائن في منطقة الانتظار',
              'severity': 'متوسط',
            },
            {
              'time': '2:15 مساءً',
              'description': 'تعطل مؤقت في نظام التكييف',
              'severity': 'منخفض',
            },
            {
              'time': '7:45 مساءً',
              'description': 'حالة طوارئ طبية لأحد الزبائن',
              'severity': 'عالي',
            },
          ],
          peakHours: {
            '12:00 - 2:00 مساءً': 145,
            '7:00 - 9:00 مساءً': 168,
            '2:00 - 4:00 مساءً': 112,
          },
          cameraStatuses: [
            {'name': 'كاميرا المدخل', 'status': 'نشط'},
            {'name': 'كاميرا المطبخ', 'status': 'نشط'},
            {'name': 'كاميرا صالة الطعام', 'status': 'نشط'},
            {'name': 'كاميرا منطقة الانتظار', 'status': 'نشط'},
            {'name': 'كاميرا المخزن', 'status': 'نشط'},
            {'name': 'كاميرا الممر الخلفي', 'status': 'نشط'},
            {'name': 'كاميرا موقف السيارات', 'status': 'نشط'},
            {'name': 'كاميرا منطقة التحميل', 'status': 'نشط'},
          ],
          customerTraffic: {
            'صباحاً (6-12)': 280,
            'ظهراً (12-4)': 425,
            'مساءً (4-8)': 390,
            'ليلاً (8-12)': 185,
          },
        );

      case 'performance':
        return ReportModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: params.type,
          startDate: params.startDate,
          endDate: params.endDate,
          createdAt: now,
          data: {
            'type': 'performance',
            'status': 'completed',
            'generatedAt': now.toIso8601String(),
          },
          averageResponseTime: 4.5,
          averageWaitingTime: 8.2,
          serviceQualityScore: 8.7,
          completedOrders: 450,
          employeePerformance: [
            {
              'name': 'أحمد محمد',
              'rating': 4.8,
              'completedTasks': 85,
              'customerSatisfaction': 4.9,
              'notes': 'أداء ممتاز في خدمة العملاء',
            },
            {
              'name': 'سارة خالد',
              'rating': 4.6,
              'completedTasks': 78,
              'customerSatisfaction': 4.7,
              'notes': 'تعامل احترافي مع شكاوى العملاء',
            },
            {
              'name': 'محمد علي',
              'rating': 4.3,
              'completedTasks': 72,
              'customerSatisfaction': 4.5,
              'notes': 'يحتاج إلى تحسين في سرعة الاستجابة',
            },
          ],
          customerComplaints: [
            {
              'type': 'وقت الانتظار',
              'count': 12,
              'averageResolutionTime': '25 دقيقة',
            },
            {
              'type': 'جودة الخدمة',
              'count': 5,
              'averageResolutionTime': '15 دقيقة',
            },
            {
              'type': 'النظافة',
              'count': 3,
              'averageResolutionTime': '10 دقيقة',
            },
          ],
        );

      case 'violation':
        return ReportModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: params.type,
          startDate: params.startDate,
          endDate: params.endDate,
          createdAt: now,
          data: {
            'type': 'violation',
            'status': 'completed',
            'generatedAt': now.toIso8601String(),
            'summary': {
              'totalViolations': 14,
              'criticalViolations': 3,
              'resolvedViolations': 8,
              'pendingViolations': 6,
            },
          },
          violations: [
            {
              'id': 'V001',
              'type': 'نظافة',
              'description': 'عدم التزام بمعايير تخزين المواد الغذائية',
              'details': 'تم رصد تخزين مواد غذائية على الأرض مباشرة وعدم الالتزام بدرجات الحرارة المناسبة للتخزين',
              'location': 'المطبخ - منطقة التخزين',
              'severity': 'عالي',
              'status': 'تم التصحيح',
              'date': '2025/4/28',
              'time': '14:30',
              'reportedBy': 'أحمد محمد',
              'actionTaken': 'تم نقل المواد الغذائية إلى الرفوف المناسبة وضبط درجة حرارة التخزين',
              'followUpDate': '2025/4/29',
              'images': ['violation_001_1.jpg', 'violation_001_2.jpg'],
            },
            {
              'id': 'V002',
              'type': 'سلامة',
              'description': 'مخرج الطوارئ مغلق',
              'details': 'تم رصد إغلاق مخرج الطوارئ بمعدات وصناديق تمنع الوصول السريع إليه',
              'location': 'المخرج الخلفي',
              'severity': 'عالي',
              'status': 'قيد المعالجة',
              'date': '2025/4/29',
              'time': '09:15',
              'reportedBy': 'سارة أحمد',
              'actionRequired': 'إزالة جميع العوائق وتأمين وصول سهل لمخرج الطوارئ',
              'deadline': '2025/4/29 - نهاية اليوم',
              'images': ['violation_002_1.jpg'],
            },
            {
              'id': 'V003',
              'type': 'صحة',
              'description': 'عدم ارتداء قفازات أثناء تحضير الطعام',
              'details': 'تم رصد عدة موظفين يقومون بتحضير الطعام دون ارتداء القفازات الصحية',
              'location': 'المطبخ - منطقة التحضير',
              'severity': 'متوسط',
              'status': 'تم التصحيح',
              'date': '2025/4/29',
              'time': '11:45',
              'reportedBy': 'محمد خالد',
              'actionTaken': 'تم توفير قفازات جديدة وتوجيه الموظفين بضرورة ارتدائها',
              'followUpDate': '2025/4/29',
              'images': ['violation_003_1.jpg'],
            },
            {
              'id': 'V004',
              'type': 'نظافة',
              'description': 'تراكم النفايات في منطقة التحضير',
              'details': 'تم رصد تراكم للنفايات وعدم التخلص منها بشكل دوري مما يؤثر على نظافة منطقة العمل',
              'location': 'المطبخ - منطقة التحضير',
              'severity': 'متوسط',
              'status': 'قيد المعالجة',
              'date': '2025/4/29',
              'time': '13:20',
              'reportedBy': 'فاطمة علي',
              'actionRequired': 'تنظيف المنطقة وتحديد جدول زمني للتخلص من النفايات',
              'deadline': '2025/4/29 - 16:00',
              'images': ['violation_004_1.jpg', 'violation_004_2.jpg'],
            },
            {
              'id': 'V005',
              'type': 'تشغيلية',
              'description': 'عدم تحديث سجلات التنظيف',
              'details': 'لم يتم تحديث سجلات التنظيف اليومية لمدة 3 أيام متتالية',
              'location': 'عام',
              'severity': 'منخفض',
              'status': 'تم التصحيح',
              'date': '2025/4/28',
              'time': '16:00',
              'reportedBy': 'عمر محمد',
              'actionTaken': 'تم تحديث السجلات وتعيين مسؤول لمتابعة التحديث اليومي',
              'followUpDate': '2025/4/29',
            },
          ],
          violationTypes: {
            'نظافة': 5,
            'سلامة': 3,
            'صحة': 4,
            'تشغيلية': 2,
          },
          violationByEmployee: {
            'أحمد محمد': 2,
            'سارة أحمد': 3,
            'محمد خالد': 1,
            'فاطمة علي': 2,
            'عمر محمد': 1,
          },
          actionsTaken: [
            {
              'id': 'A001',
              'violationId': 'V001',
              'action': 'تدريب الموظفين على معايير تخزين المواد الغذائية',
              'date': '2025/4/28',
              'status': 'مكتمل',
              'responsiblePerson': 'خالد أحمد',
              'notes': 'تم إجراء تدريب لجميع موظفي المطبخ',
            },
            {
              'id': 'A002',
              'violationId': 'V002',
              'action': 'إزالة العوائق من مخرج الطوارئ',
              'date': '2025/4/29',
              'status': 'جاري التنفيذ',
              'responsiblePerson': 'عمر محمد',
              'deadline': '2025/4/29 - 18:00',
            },
            {
              'id': 'A003',
              'violationId': 'V003',
              'action': 'توفير معدات وقاية شخصية جديدة',
              'date': '2025/4/29',
              'status': 'مكتمل',
              'responsiblePerson': 'سارة أحمد',
              'notes': 'تم توفير قفازات وأقنعة جديدة لجميع الموظفين',
            },
          ],
        );

      case 'hygiene':
        return ReportModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: params.type,
          startDate: params.startDate,
          endDate: params.endDate,
          createdAt: now,
          data: {
            'type': 'hygiene',
            'status': 'completed',
            'generatedAt': now.toIso8601String(),
          },
          overallHygieneScore: 8.5,
          inspectionPoints: [
            {
              'area': 'المطبخ',
              'score': 9.0,
              'notes': 'نظافة ممتازة، التزام كامل بمعايير النظافة',
            },
            {
              'area': 'صالة الطعام',
              'score': 8.5,
              'notes': 'مستوى جيد جداً، يحتاج تحسين في تنظيف الطاولات',
            },
            {
              'area': 'منطقة التخزين',
              'score': 8.0,
              'notes': 'ترتيب جيد، يحتاج تحسين في تنظيم المخزون',
            },
            {
              'area': 'دورات المياه',
              'score': 9.0,
              'notes': 'نظافة ممتازة وتعقيم مستمر',
            },
          ],
          hygieneViolations: [
            {
              'description': 'تأخر في تنظيف صالة الطعام',
              'severity': 'منخفض',
              'status': 'تم التصحيح',
            },
            {
              'description': 'عدم كفاية مواد التعقيم',
              'severity': 'متوسط',
              'status': 'قيد المعالجة',
            },
          ],
          cleaningSchedule: {
            'المطبخ': {
              'frequency': 'كل ساعتين',
              'lastCleaned': '10:30 صباحاً',
              'nextScheduled': '12:30 مساءً',
            },
            'صالة الطعام': {
              'frequency': 'كل ساعة',
              'lastCleaned': '11:00 صباحاً',
              'nextScheduled': '12:00 مساءً',
            },
            'دورات المياه': {
              'frequency': 'كل ساعة',
              'lastCleaned': '11:15 صباحاً',
              'nextScheduled': '12:15 مساءً',
            },
          },
          inspectionNotes: [
            {'note': 'تحسن ملحوظ في مستوى النظافة العام'},
            {'note': 'الالتزام بجدول التنظيف الدوري'},
            {'note': 'استخدام مواد تنظيف عالية الجودة'},
            {'note': 'تدريب الموظفين على إجراءات النظافة الجديدة'},
          ],
        );

      default:
        throw Exception('نوع التقرير غير معروف');
    }
  }

  @override
  Future<ReportModel> getReportById(String id) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(const Duration(milliseconds: 500));
    
    // محاكاة الحصول على تقرير
    final now = DateTime.now();
    return ReportModel(
      id: id,
      type: 'monitoring',
      startDate: now.subtract(const Duration(days: 7)),
      endDate: now,
      createdAt: now,
      data: {
        'type': 'monitoring',
        'status': 'completed',
        'generatedAt': now.toIso8601String(),
      },
      totalMonitoringHours: 24,
      activeCamerasCount: 8,
    );
  }

  @override
  Future<List<ReportModel>> getReportsByType(String type) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(const Duration(milliseconds: 800));
    
    final now = DateTime.now();
    return List.generate(5, (index) {
      return ReportModel(
        id: 'report_${type}_$index',
        type: type,
        startDate: now.subtract(Duration(days: 7 * (index + 1))),
        endDate: now.subtract(Duration(days: 7 * index)),
        createdAt: now.subtract(Duration(days: 7 * index)),
        data: {
          'type': type,
          'status': 'completed',
          'index': index,
        },
      );
    });
  }

  @override
  Future<void> deleteReport(String id) async {
    // محاكاة تأخير الشبكة
    await Future.delayed(const Duration(milliseconds: 300));
    // محاكاة حذف ناجح
  }
} 