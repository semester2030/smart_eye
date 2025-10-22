import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';

class AnalysisHistoryCard extends StatelessWidget {
  final String restaurantId;
  final bool isAllRestaurants;

  const AnalysisHistoryCard({
    Key? key,
    required this.restaurantId,
    this.isAllRestaurants = false,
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
                  'سجل التحليلات',
                  style: AppTextStyles.titleMediumStyle,
                ),
                Row(
                  children: [
                    DropdownButton<String>(
                      value: 'daily',
                      items: [
                        DropdownMenuItem(value: 'daily', child: Text('يومي')),
                        DropdownMenuItem(value: 'weekly', child: Text('أسبوعي')),
                        DropdownMenuItem(value: 'monthly', child: Text('شهري')),
                      ],
                      onChanged: (value) {
                        // تحديث نوع العرض
                      },
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        // عرض التفاصيل الكاملة
                      },
                      child: const Text('عرض التفاصيل'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildHistoryItem(
              date: 'اليوم 10:30 ص',
              branchName: 'الفرع الرئيسي',
              metrics: AnalysisMetrics(
                serviceQuality: 0.85,
                hygieneLevel: 0.92,
                staffEfficiency: 0.88,
                customerSatisfaction: 0.90,
                orderAccuracy: 0.95,
                cleaningCompliance: 0.87,
                equipmentMaintenance: 0.91,
                safetyCompliance: 0.94,
              ),
              alertCount: 2,
            ),
            const SizedBox(height: 12),
            _buildHistoryItem(
              date: 'اليوم 08:15 ص',
              branchName: 'فرع الملك فهد',
              metrics: AnalysisMetrics(
                serviceQuality: 0.78,
                hygieneLevel: 0.88,
                staffEfficiency: 0.82,
                customerSatisfaction: 0.85,
                orderAccuracy: 0.89,
                cleaningCompliance: 0.84,
                equipmentMaintenance: 0.86,
                safetyCompliance: 0.90,
              ),
              alertCount: 3,
            ),
            const SizedBox(height: 12),
            _buildHistoryItem(
              date: 'أمس 09:45 م',
              branchName: 'فرع العليا',
              metrics: AnalysisMetrics(
                serviceQuality: 0.90,
                hygieneLevel: 0.95,
                staffEfficiency: 0.92,
                customerSatisfaction: 0.93,
                orderAccuracy: 0.96,
                cleaningCompliance: 0.94,
                equipmentMaintenance: 0.93,
                safetyCompliance: 0.97,
              ),
              alertCount: 1,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    // تصدير التقرير
                  },
                  icon: const Icon(Icons.download),
                  label: const Text('تصدير التقرير'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    // تحميل المزيد
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('تحديث'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem({
    required String date,
    required String branchName,
    required AnalysisMetrics metrics,
    required int alertCount,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      color: AppColors.surface,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      date,
                      style: AppTextStyles.bodyMediumStyle,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      branchName,
                      style: AppTextStyles.bodySmallStyle.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getAlertColor(alertCount).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.warning,
                            size: 16,
                            color: _getAlertColor(alertCount),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$alertCount تنبيه',
                            style: AppTextStyles.bodySmallStyle.copyWith(
                              color: _getAlertColor(alertCount),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {
                        // عرض خيارات إضافية
                      },
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildMetricsGrid(metrics),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsGrid(AnalysisMetrics metrics) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 3,
      children: [
        _buildMetric('جودة الخدمة', metrics.serviceQuality),
        _buildMetric('مستوى النظافة', metrics.hygieneLevel),
        _buildMetric('كفاءة الموظفين', metrics.staffEfficiency),
        _buildMetric('رضا العملاء', metrics.customerSatisfaction),
        _buildMetric('دقة الطلبات', metrics.orderAccuracy),
        _buildMetric('الامتثال للتنظيف', metrics.cleaningCompliance),
        _buildMetric('صيانة المعدات', metrics.equipmentMaintenance),
        _buildMetric('معايير السلامة', metrics.safetyCompliance),
      ],
    );
  }

  Widget _buildMetric(String label, double value) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: AppTextStyles.bodySmallStyle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerRight,
              widthFactor: value,
              child: Container(
                decoration: BoxDecoration(
                  color: _getMetricColor(value),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(value * 100).toStringAsFixed(0)}%',
          style: AppTextStyles.bodySmallStyle.copyWith(
            color: _getMetricColor(value),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Color _getMetricColor(double value) {
    if (value >= 0.9) return AppColors.success;
    if (value >= 0.7) return AppColors.warning;
    return AppColors.error;
  }

  Color _getAlertColor(int count) {
    if (count == 0) return AppColors.success;
    if (count <= 2) return AppColors.warning;
    return AppColors.error;
  }
}

class AnalysisMetrics {
  final double serviceQuality;
  final double hygieneLevel;
  final double staffEfficiency;
  final double customerSatisfaction;
  final double orderAccuracy;
  final double cleaningCompliance;
  final double equipmentMaintenance;
  final double safetyCompliance;

  AnalysisMetrics({
    required this.serviceQuality,
    required this.hygieneLevel,
    required this.staffEfficiency,
    required this.customerSatisfaction,
    required this.orderAccuracy,
    required this.cleaningCompliance,
    required this.equipmentMaintenance,
    required this.safetyCompliance,
  });
} 