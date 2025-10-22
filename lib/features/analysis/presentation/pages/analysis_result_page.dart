import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/analysis_result_entity.dart';
import '../widgets/service_quality_card.dart';
import '../widgets/hygiene_metrics_card.dart';
import '../widgets/alerts_card.dart';
import '../widgets/events_timeline.dart';

class AnalysisResultPage extends StatelessWidget {
  final AnalysisResultEntity result;

  const AnalysisResultPage({
    Key? key,
    required this.result,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'نتيجة التحليل',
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
            _buildHeader(context),
            const SizedBox(height: 16),
            _buildConfidenceScore(context),
            const SizedBox(height: 24),
            ServiceQualityCard(serviceQuality: result.serviceQuality),
            const SizedBox(height: 16),
            HygieneMetricsCard(hygieneMetrics: result.hygieneMetrics),
            const SizedBox(height: 16),
            AlertsCard(alerts: result.alerts),
            const SizedBox(height: 16),
            EventsTimeline(events: result.events),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'معلومات التحليل',
              style: AppTextStyles.titleLargeStyle,
            ),
            const SizedBox(height: 8),
            _buildInfoRow('المطعم', result.restaurantId),
            _buildInfoRow('الكاميرا', result.cameraId),
            _buildInfoRow('التاريخ', result.timestamp.toString()),
            _buildInfoRow('الحالة', result.status),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMediumStyle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMediumStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildConfidenceScore(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'درجة الثقة في التحليل',
              style: AppTextStyles.titleMediumStyle,
            ),
            const SizedBox(height: 8),
            CircularProgressIndicator(
              value: result.confidenceScore,
              backgroundColor: AppColors.background,
              valueColor: AlwaysStoppedAnimation<Color>(
                _getConfidenceColor(result.confidenceScore),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${(result.confidenceScore * 100).toStringAsFixed(1)}%',
              style: AppTextStyles.headlineSmallStyle.copyWith(
                color: _getConfidenceColor(result.confidenceScore),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getConfidenceColor(double score) {
    if (score >= 0.8) return AppColors.success;
    if (score >= 0.6) return AppColors.warning;
    return AppColors.error;
  }
} 