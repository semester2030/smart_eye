import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../widgets/video_player_widget.dart';
import '../../domain/enums/violation_status.dart';

class ViolationDetailsPage extends StatelessWidget {
  final String violationId;
  final String title;
  final String location;
  final String time;
  final ViolationStatus status;
  final String details;

  const ViolationDetailsPage({
    Key? key,
    required this.violationId,
    required this.title,
    required this.location,
    required this.time,
    required this.status,
    required this.details,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'تفاصيل المخالفة',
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
            _buildViolationHeader(),
            const SizedBox(height: 16),
            _buildViolationDetails(),
            const SizedBox(height: 16),
            _buildViolationEvidence(),
            const SizedBox(height: 16),
            _buildViolationTimeline(),
            const SizedBox(height: 16),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildViolationHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _getStatusText(),
                    style: TextStyle(
                      color: _getStatusColor(),
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'رقم المخالفة: $violationId',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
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
                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViolationDetails() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'تفاصيل المخالفة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              details,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            const Text(
              'المعايير المخالفة:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            _buildViolatedStandard(
              _getViolationStandard(),
              _getViolationStandardDescription(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViolationEvidence() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'صور المخالفة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(_getViolationImage()),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (_hasMultipleImages()) ...[
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _getAdditionalImages().map((imagePath) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: AssetImage(imagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getViolationImage() {
    switch (violationId) {
      case 'VIO-2024-001':
        return 'assets/images/violations/fridge_temperature.jpg';
      case 'VIO-2024-002':
        return 'assets/images/violations/insects.jpg';
      case 'VIO-2024-003':
        return 'assets/images/violations/uniform.jpg';
      case 'VIO-2024-004':
        return 'assets/images/violations/expired_food.jpg';
      case 'VIO-2024-005':
        return 'assets/images/violations/water_leak.jpg';
      default:
        return 'assets/images/violations/default.jpg';
    }
  }

  bool _hasMultipleImages() {
    return violationId == 'VIO-2024-002' || violationId == 'VIO-2024-004';
  }

  List<String> _getAdditionalImages() {
    switch (violationId) {
      case 'VIO-2024-002':
        return [
          'assets/images/violations/insects_2.jpg',
          'assets/images/violations/insects_3.jpg',
        ];
      case 'VIO-2024-004':
        return [
          'assets/images/violations/expired_food_2.jpg',
          'assets/images/violations/expired_food_3.jpg',
        ];
      default:
        return [];
    }
  }

  String _getViolationStandard() {
    switch (violationId) {
      case 'VIO-2024-001':
        return 'معيار درجة حرارة تخزين اللحوم';
      case 'VIO-2024-002':
        return 'معيار مكافحة الآفات والحشرات';
      case 'VIO-2024-003':
        return 'معيار الزي الرسمي وبطاقات التعريف';
      case 'VIO-2024-004':
        return 'معيار تخزين وتداول المواد الغذائية';
      case 'VIO-2024-005':
        return 'معيار السلامة والصيانة';
      default:
        return '';
    }
  }

  String _getViolationStandardDescription() {
    switch (violationId) {
      case 'VIO-2024-001':
        return 'يجب أن تكون درجة حرارة تخزين اللحوم بين 4-8 درجات مئوية';
      case 'VIO-2024-002':
        return 'يجب أن تكون مناطق تخزين الطعام خالية تماماً من الحشرات والآفات';
      case 'VIO-2024-003':
        return 'يجب على جميع العاملين ارتداء الزي الرسمي وبطاقات التعريف أثناء العمل';
      case 'VIO-2024-004':
        return 'يجب التحقق من تواريخ الصلاحية بشكل دوري وإتلاف المواد منتهية الصلاحية';
      case 'VIO-2024-005':
        return 'يجب الحفاظ على سلامة وصيانة معدات المطبخ ومرافقه';
      default:
        return '';
    }
  }

  Color _getStatusColor() {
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

  String _getStatusText() {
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

  Widget _buildViolatedStandard(String title, String description) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildViolationTimeline() {
    final List<TimelineItem> timelineItems = _getTimelineItems();
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'سجل المخالفة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...timelineItems.map((item) => _buildTimelineItem(
              item.title,
              item.description,
              item.time,
              item.color,
            )),
          ],
        ),
      ),
    );
  }

  List<TimelineItem> _getTimelineItems() {
    final List<TimelineItem> items = [];
    
    switch (status) {
      case ViolationStatus.new_:
        items.add(TimelineItem(
          'تم اكتشاف المخالفة',
          'عن طريق نظام المراقبة',
          '09:45 ص',
          AppColors.error,
        ));
        items.add(TimelineItem(
          'تم إرسال تنبيه',
          'تم إرسال تنبيه إلى المسؤولين',
          '09:46 ص',
          AppColors.warning,
        ));
        break;
      case ViolationStatus.inProgress:
        items.add(TimelineItem(
          'تم اكتشاف المخالفة',
          'عن طريق نظام المراقبة',
          '09:45 ص',
          AppColors.error,
        ));
        items.add(TimelineItem(
          'تم إرسال تنبيه',
          'تم إرسال تنبيه إلى المسؤولين',
          '09:46 ص',
          AppColors.warning,
        ));
        items.add(TimelineItem(
          'بدء المعالجة',
          'تم تعيين فريق الصيانة للمعالجة',
          '10:00 ص',
          AppColors.primary,
        ));
        break;
      case ViolationStatus.resolved:
        items.add(TimelineItem(
          'تم اكتشاف المخالفة',
          'عن طريق نظام المراقبة',
          '09:45 ص',
          AppColors.error,
        ));
        items.add(TimelineItem(
          'تم إرسال تنبيه',
          'تم إرسال تنبيه إلى المسؤولين',
          '09:46 ص',
          AppColors.warning,
        ));
        items.add(TimelineItem(
          'بدء المعالجة',
          'تم تعيين فريق الصيانة للمعالجة',
          '10:00 ص',
          AppColors.primary,
        ));
        items.add(TimelineItem(
          'تم حل المشكلة',
          'تم معالجة المخالفة وتوثيق الإجراءات',
          '10:30 ص',
          AppColors.success,
        ));
        break;
    }
    
    return items;
  }

  Widget _buildTimelineItem(
    String title,
    String description,
    String time,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: status == ViolationStatus.new_ ? () {
              // Handle start processing
            } : null,
            icon: const Icon(Icons.play_arrow),
            label: const Text('بدء المعالجة'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: status != ViolationStatus.resolved ? () {
              // Handle assign
            } : null,
            icon: const Icon(Icons.person_add),
            label: const Text('تعيين مسؤول'),
          ),
        ),
      ],
    );
  }
}

class TimelineItem {
  final String title;
  final String description;
  final String time;
  final Color color;

  TimelineItem(this.title, this.description, this.time, this.color);
} 