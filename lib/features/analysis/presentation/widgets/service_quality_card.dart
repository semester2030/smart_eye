import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/analysis_result_entity.dart';

class ServiceQualityCard extends StatelessWidget {
  final ServiceQualityMetrics serviceQuality;

  const ServiceQualityCard({
    Key? key,
    required this.serviceQuality,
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
                  'جودة الخدمة',
                  style: AppTextStyles.titleMediumStyle,
                ),
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  onPressed: () {
                    // عرض معلومات تفصيلية عن مقاييس جودة الخدمة
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildMetricRow(
              label: 'سرعة الخدمة',
              value: serviceQuality.serviceSpeed,
              color: _getMetricColor(serviceQuality.serviceSpeed),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'دقة الطلبات',
              value: serviceQuality.orderAccuracy,
              color: _getMetricColor(serviceQuality.orderAccuracy),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'كفاءة الموظفين',
              value: serviceQuality.staffEfficiency,
              color: _getMetricColor(serviceQuality.staffEfficiency),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'رضا العملاء',
              value: serviceQuality.customerSatisfaction,
              color: _getMetricColor(serviceQuality.customerSatisfaction),
            ),
            const SizedBox(height: 12),
            _buildMetricRow(
              label: 'وقت الانتظار',
              value: serviceQuality.waitingTime,
              color: _getMetricColor(serviceQuality.waitingTime),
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMediumStyle,
        ),
        Text(
          '${(value * 100).toInt()}%',
          style: AppTextStyles.titleSmallStyle.copyWith(
            color: color,
          ),
        ),
      ],
    );
  }

  Color _getMetricColor(double value) {
    if (value >= 0.8) return AppColors.success;
    if (value >= 0.6) return AppColors.warning;
    return AppColors.error;
  }
} 