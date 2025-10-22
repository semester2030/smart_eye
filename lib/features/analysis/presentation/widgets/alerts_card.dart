import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/analysis_result_entity.dart';

class AlertsCard extends StatelessWidget {
  final List<Alert> alerts;

  const AlertsCard({
    Key? key,
    required this.alerts,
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
                  'التنبيهات',
                  style: AppTextStyles.titleMediumStyle,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 26),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${alerts.length} تنبيهات نشطة',
                    style: AppTextStyles.labelMediumStyle.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final alert = alerts[index];
                return _buildAlertItem(alert);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertItem(Alert alert) {
    return ListTile(
      leading: _getAlertIcon(alert.type),
      title: Text(alert.description),
      subtitle: Text(alert.timestamp.toString()),
    );
  }

  Icon _getAlertIcon(AlertType type) {
    switch (type) {
      case AlertType.hygiene:
        return Icon(Icons.cleaning_services, color: Colors.orange);
      case AlertType.service:
        return Icon(Icons.room_service, color: Colors.blue);
      case AlertType.equipment:
        return Icon(Icons.build, color: Colors.red);
      case AlertType.safety:
        return Icon(Icons.security, color: Colors.purple);
    }
  }
} 