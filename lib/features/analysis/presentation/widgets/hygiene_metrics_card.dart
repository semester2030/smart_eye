import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/analysis_result_entity.dart';

class HygieneMetricsCard extends StatelessWidget {
  final HygieneMetrics hygieneMetrics;

  const HygieneMetricsCard({
    Key? key,
    required this.hygieneMetrics,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'مقاييس النظافة',
                  style: AppTextStyles.titleMediumStyle,
                ),
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  onPressed: () {
                    // عرض معلومات تفصيلية عن مقاييس النظافة
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildMetricRow(
              label: 'نظافة المطبخ',
              value: hygieneMetrics.kitchenCleanliness,
              color: _getMetricColor(hygieneMetrics.kitchenCleanliness),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'نظافة صالة الطعام',
              value: hygieneMetrics.diningAreaCleanliness,
              color: _getMetricColor(hygieneMetrics.diningAreaCleanliness),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'نظافة المعدات',
              value: hygieneMetrics.equipmentCleanliness,
              color: _getMetricColor(hygieneMetrics.equipmentCleanliness),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'نظافة الموظفين',
              value: hygieneMetrics.staffHygiene,
              color: _getMetricColor(hygieneMetrics.staffHygiene),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(
              'المخالفات الصحية',
              style: AppTextStyles.titleSmallStyle,
            ),
            const SizedBox(height: 8),
            ...hygieneMetrics.violations.map((violation) => 
              _buildViolationItem(
                title: violation.title,
                description: violation.description,
                timestamp: violation.timestamp.toString(),
                severity: violation.severity,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow({
    required String label,
    required double value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyMediumStyle,
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: AppTextStyles.bodyMediumStyle.copyWith(
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: value,
          backgroundColor: color.withOpacity(0.2),
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    );
  }

  Widget _buildViolationItem({
    required String title,
    required String description,
    required String timestamp,
    required String severity,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _getSeverityColor(severity).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMediumStyle.copyWith(
                    color: _getSeverityColor(severity),
                  ),
                ),
                Text(
                  timestamp,
                  style: AppTextStyles.bodySmallStyle.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: AppTextStyles.bodySmallStyle,
            ),
            const SizedBox(height: 4),
            Text(
              'شدة: $severity',
              style: AppTextStyles.bodySmallStyle.copyWith(
                color: _getSeverityColor(severity),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getMetricColor(double value) {
    if (value >= 0.9) return AppColors.success;
    if (value >= 0.7) return AppColors.warning;
    return AppColors.error;
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'عالية':
        return AppColors.error;
      case 'متوسطة':
        return AppColors.warning;
      case 'منخفضة':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }
} 