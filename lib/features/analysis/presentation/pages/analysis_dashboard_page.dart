import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../widgets/analysis_history_card.dart';
import '../widgets/alerts_card.dart';
import '../widgets/events_timeline.dart';
import '../pages/violation_details_page.dart';
import '../../domain/enums/violation_status.dart';

class AnalysisDashboardPage extends StatelessWidget {
  final String restaurantId;
  final bool isAllRestaurants;

  const AnalysisDashboardPage({
    Key? key,
    required this.restaurantId,
  }) : isAllRestaurants = restaurantId == 'all',
       super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isAllRestaurants ? 'لوحة التحليلات العامة' : 'لوحة التحليل',
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isAllRestaurants) ...[
              _buildOverallStats(),
              const SizedBox(height: 16),
            ],
            AnalysisHistoryCard(
              restaurantId: restaurantId,
              isAllRestaurants: isAllRestaurants,
            ),
            const SizedBox(height: 16),
            const AlertsCard(alerts: []),
            const SizedBox(height: 16),
            // قسم المخالفات
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'المخالفات المكتشفة',
                          style: AppTextStyles.titleMediumStyle,
                        ),
                        TextButton.icon(
                          onPressed: () {
                            // سيتم تنفيذ التنقل إلى صفحة تفاصيل المخالفات لاحقاً
                          },
                          icon: const Icon(Icons.warning),
                          label: const Text('عرض الكل'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // إحصائيات المخالفات
                    Row(
                      children: [
                        Expanded(
                          child: _buildViolationStat(
                            'مخالفات اليوم',
                            '3',
                            Icons.warning,
                            AppColors.error,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildViolationStat(
                            'قيد المعالجة',
                            '2',
                            Icons.pending,
                            AppColors.warning,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildViolationStat(
                            'تم معالجتها',
                            '1',
                            Icons.check_circle,
                            AppColors.success,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // قائمة آخر المخالفات
                    const Text(
                      'آخر المخالفات',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildRecentViolationsList(context),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const EventsTimeline(events: []),
          ],
        ),
      ),
    );
  }

  Widget _buildViolationStat(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentViolationsList(BuildContext context) {
    return Column(
      children: [
        _buildViolationItem(
          context,
          'درجة حرارة الثلاجة تجاوزت 8 درجات مئوية',
          'ثلاجة تخزين اللحوم - المطبخ الرئيسي',
          'منذ 5 دقائق',
          ViolationStatus.new_,
          'تم رصد ارتفاع في درجة حرارة ثلاجة اللحوم إلى 10 درجات مئوية. الحد المسموح به هو 4-8 درجات مئوية.',
          'VIO-2024-001',
        ),
        const Divider(),
        _buildViolationItem(
          context,
          'تواجد حشرات في منطقة تخزين المواد الجافة',
          'مخزن المواد الغذائية الجافة',
          'منذ 15 دقيقة',
          ViolationStatus.inProgress,
          'تم رصد حشرات زاحفة في منطقة تخزين المواد الغذائية الجافة مما يشكل خطراً على سلامة الغذاء.',
          'VIO-2024-002',
        ),
        const Divider(),
        _buildViolationItem(
          context,
          'عدم ارتداء الزي الرسمي للعمل',
          'صالة تقديم الطعام',
          'منذ 30 دقيقة',
          ViolationStatus.new_,
          'موظف خدمة لا يرتدي الزي الرسمي المخصص للعمل ولا يضع بطاقة التعريف.',
          'VIO-2024-003',
        ),
        const Divider(),
        _buildViolationItem(
          context,
          'انتهاء صلاحية مواد غذائية',
          'مخزن التبريد الرئيسي',
          'منذ ساعة',
          ViolationStatus.resolved,
          'تم اكتشاف منتجات ألبان منتهية الصلاحية في مخزن التبريد. تم إتلافها وتوثيق العملية.',
          'VIO-2024-004',
        ),
        const Divider(),
        _buildViolationItem(
          context,
          'تسرب مياه في مغسلة الأواني',
          'منطقة غسيل الأواني - المطبخ',
          'منذ ساعتين',
          ViolationStatus.inProgress,
          'تسرب مياه من صنبور المغسلة الرئيسية يؤدي إلى تجمع المياه على الأرضية مما يشكل خطر الانزلاق.',
          'VIO-2024-005',
        ),
      ],
    );
  }

  Widget _buildViolationItem(
    BuildContext context,
    String title,
    String location,
    String time,
    ViolationStatus status,
    String details,
    String violationId,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _getStatusColor(status).withOpacity(0.1),
        child: Icon(
          _getStatusIcon(status),
          color: _getStatusColor(status),
        ),
      ),
      title: Text(title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.location_on,
                size: 16,
                color: Colors.grey,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  location,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            details,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: _getStatusColor(status).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _getStatusText(status),
              style: TextStyle(
                color: _getStatusColor(status),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
      isThreeLine: true,
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ViolationDetailsPage(
              violationId: violationId,
              title: title,
              location: location,
              time: time,
              status: status,
              details: details,
            ),
          ),
        );
      },
    );
  }

  Color _getStatusColor(ViolationStatus status) {
    switch (status) {
      case ViolationStatus.new_:
        return AppColors.error;
      case ViolationStatus.inProgress:
        return AppColors.warning;
      case ViolationStatus.resolved:
        return AppColors.success;
      default:
        return AppColors.error;
    }
  }

  IconData _getStatusIcon(ViolationStatus status) {
    switch (status) {
      case ViolationStatus.new_:
        return Icons.warning;
      case ViolationStatus.inProgress:
        return Icons.pending;
      case ViolationStatus.resolved:
        return Icons.check_circle;
      default:
        return Icons.warning;
    }
  }

  String _getStatusText(ViolationStatus status) {
    switch (status) {
      case ViolationStatus.new_:
        return 'جديدة';
      case ViolationStatus.inProgress:
        return 'قيد المعالجة';
      case ViolationStatus.resolved:
        return 'تم المعالجة';
      default:
        return 'جديدة';
    }
  }

  Widget _buildOverallStats() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إحصائيات عامة',
              style: AppTextStyles.titleMediumStyle,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'متوسط جودة الخدمة',
                    '85%',
                    Icons.room_service,
                    AppColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatItem(
                    'متوسط مستوى النظافة',
                    '92%',
                    Icons.cleaning_services,
                    AppColors.success,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTextStyles.headlineSmallStyle.copyWith(
            color: color,
          ),
        ),
        Text(
          label,
          style: AppTextStyles.bodySmallStyle.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
} 
