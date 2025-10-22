import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/analysis_result_entity.dart';

class EventsTimeline extends StatelessWidget {
  final List<VideoEvent> events;

  const EventsTimeline({
    Key? key,
    required this.events,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تسلسل الأحداث',
              style: AppTextStyles.titleMediumStyle,
            ),
            const SizedBox(height: 16),
            ...events.map((event) => _buildEventItem(event)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEventItem(VideoEvent event) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _getEventTypeColor(event.type).withValues(alpha: 51),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _getEventTypeIcon(event.type),
                color: _getEventTypeColor(event.type),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  event.description,
                  style: AppTextStyles.titleSmallStyle,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getEventTypeColor(event.type).withValues(alpha: 76),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _getEventTypeText(event.type),
                  style: AppTextStyles.labelSmallStyle.copyWith(
                    color: _getEventTypeColor(event.type),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'الموقع: ${event.location}',
            style: AppTextStyles.bodySmallStyle,
          ),
          const SizedBox(height: 4),
          Text(
            _formatTimestamp(event.timestamp),
            style: AppTextStyles.labelSmallStyle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _getEventTypeText(EventType type) {
    switch (type) {
      case EventType.entry:
        return 'دخول';
      case EventType.exit:
        return 'خروج';
      case EventType.violation:
        return 'مخالفة';
      case EventType.cleaning:
        return 'تنظيف';
      case EventType.preparation:
        return 'تحضير';
      case EventType.service:
        return 'خدمة';
      case EventType.staffActivity:
        return 'نشاط الموظفين';
      case EventType.customerFlow:
        return 'حركة العملاء';
      case EventType.cleaningActivity:
        return 'نشاط التنظيف';
      case EventType.equipmentUsage:
        return 'استخدام المعدات';
      case EventType.safetyIncident:
        return 'حادث أمني';
      case EventType.maintenance:
        return 'صيانة';
    }
  }

  IconData _getEventTypeIcon(EventType type) {
    switch (type) {
      case EventType.entry:
        return Icons.login;
      case EventType.exit:
        return Icons.logout;
      case EventType.violation:
        return Icons.warning;
      case EventType.cleaning:
        return Icons.cleaning_services;
      case EventType.preparation:
        return Icons.restaurant;
      case EventType.service:
        return Icons.room_service;
      case EventType.staffActivity:
        return Icons.people;
      case EventType.customerFlow:
        return Icons.groups;
      case EventType.cleaningActivity:
        return Icons.cleaning_services_outlined;
      case EventType.equipmentUsage:
        return Icons.build;
      case EventType.safetyIncident:
        return Icons.security;
      case EventType.maintenance:
        return Icons.handyman;
    }
  }

  Color _getEventTypeColor(EventType type) {
    switch (type) {
      case EventType.entry:
        return AppColors.success;
      case EventType.exit:
        return AppColors.warning;
      case EventType.violation:
        return AppColors.error;
      case EventType.cleaning:
        return AppColors.info;
      case EventType.preparation:
        return AppColors.primary;
      case EventType.service:
        return AppColors.success;
      case EventType.staffActivity:
        return AppColors.primary;
      case EventType.customerFlow:
        return AppColors.info;
      case EventType.cleaningActivity:
        return AppColors.success;
      case EventType.equipmentUsage:
        return AppColors.warning;
      case EventType.safetyIncident:
        return AppColors.error;
      case EventType.maintenance:
        return AppColors.warning;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final difference = DateTime.now().difference(timestamp);
    if (difference.inMinutes < 60) {
      return 'منذ ${difference.inMinutes} دقيقة';
    } else if (difference.inHours < 24) {
      return 'منذ ${difference.inHours} ساعة';
    } else {
      return 'منذ ${difference.inDays} يوم';
    }
  }
} 