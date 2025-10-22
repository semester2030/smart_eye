import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:io';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/report_entity.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

class ReportViewPage extends StatelessWidget {
  final ReportEntity report;

  const ReportViewPage({
    Key? key,
    required this.report,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _getReportTitle(),
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _shareReport(context),
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _downloadReport(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildReportHeader(),
            const SizedBox(height: 24),
            _buildReportContent(),
          ],
        ),
      ),
    );
  }

  String _getReportTitle() {
    switch (report.type) {
      case 'monitoring':
        return 'تقرير المراقبة';
      case 'performance':
        return 'تقرير الأداء';
      case 'violation':
        return 'تقرير المخالفات';
      case 'hygiene':
        return 'تقرير النظافة';
      default:
        return 'تقرير';
    }
  }

  Widget _buildReportHeader() {
    final dateFormat = DateFormat('yyyy/MM/dd');
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getReportIcon(),
                  color: AppColors.primary,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  'معلومات التقرير',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow('نوع التقرير', _getReportTitle()),
            const SizedBox(height: 8),
            _buildInfoRow(
              'الفترة الزمنية',
              '${dateFormat.format(report.startDate)} - ${dateFormat.format(report.endDate)}',
            ),
            const SizedBox(height: 8),
            _buildInfoRow(
              'تاريخ الإنشاء',
              dateFormat.format(report.createdAt),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getReportIcon() {
    switch (report.type) {
      case 'monitoring':
        return Icons.visibility;
      case 'performance':
        return Icons.trending_up;
      case 'violation':
        return Icons.warning;
      case 'hygiene':
        return Icons.cleaning_services;
      default:
        return Icons.description;
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: AppTextStyles.titleMediumStyle.copyWith(
            color: AppColors.grey,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: AppTextStyles.bodyLargeStyle.copyWith(
            color: AppColors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildReportContent() {
    switch (report.type) {
      case 'monitoring':
        return _buildMonitoringReport();
      case 'performance':
        return _buildPerformanceReport();
      case 'violation':
        return _buildViolationReport();
      case 'hygiene':
        return _buildHygieneReport();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildMonitoringReport() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionCard(
          title: 'ملخص المراقبة',
          icon: Icons.analytics,
          content: Column(
            children: [
              _buildMetricRow('إجمالي ساعات المراقبة', '${report.totalMonitoringHours} ساعة'),
              _buildMetricRow('عدد الكاميرات النشطة', '${report.activeCamerasCount} كاميرا'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (report.peakHours != null && report.peakHours!.isNotEmpty)
          _buildSectionCard(
            title: 'ساعات الذروة',
            icon: Icons.people,
            content: Column(
              children: report.peakHours!.entries.map((entry) {
                return _buildMetricRow(entry.key, '${entry.value} زائر');
              }).toList(),
            ),
          ),
        const SizedBox(height: 16),
        if (report.significantEvents != null && report.significantEvents!.isNotEmpty)
          _buildSectionCard(
            title: 'الأحداث المهمة',
            icon: Icons.event_note,
            content: Column(
              children: report.significantEvents!.map((event) {
                return ListTile(
                  title: Text(event['description'] as String),
                  subtitle: Text('الوقت: ${event['time']} - الخطورة: ${event['severity']}'),
                  leading: Icon(
                    _getSeverityIcon(event['severity'] as String),
                    color: _getSeverityColor(event['severity'] as String),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildPerformanceReport() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionCard(
          title: 'مؤشرات الأداء',
          icon: Icons.speed,
          content: Column(
            children: [
              _buildMetricRow('متوسط وقت الاستجابة', '${report.averageResponseTime?.toStringAsFixed(1)} دقيقة'),
              _buildMetricRow('متوسط وقت الانتظار', '${report.averageWaitingTime?.toStringAsFixed(1)} دقيقة'),
              _buildMetricRow('تقييم جودة الخدمة', '${report.serviceQualityScore?.toStringAsFixed(1)}/10'),
              _buildMetricRow('عدد الطلبات المكتملة', '${report.completedOrders} طلب'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (report.employeePerformance != null && report.employeePerformance!.isNotEmpty)
          _buildSectionCard(
            title: 'أداء الموظفين',
            icon: Icons.people,
            content: Column(
              children: report.employeePerformance!.map((employee) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          employee['name'] as String,
                          style: AppTextStyles.titleMediumStyle,
                        ),
                        const SizedBox(height: 8),
                        _buildMetricRow('التقييم', '${employee['rating']}/5'),
                        _buildMetricRow('المهام المكتملة', '${employee['completedTasks']}'),
                        _buildMetricRow('رضا العملاء', '${employee['customerSatisfaction']}/5'),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildViolationReport() {
    final summary = report.data['summary'] as Map<String, dynamic>;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildViolationSummary(summary),
        const SizedBox(height: 24),
        if (report.violationTypes != null && report.violationTypes!.isNotEmpty)
          _buildViolationStatistics(),
        const SizedBox(height: 24),
        if (report.violations != null && report.violations!.isNotEmpty)
          _buildDetailedViolations(),
        const SizedBox(height: 24),
        if (report.actionsTaken != null && report.actionsTaken!.isNotEmpty)
          _buildActionsTaken(),
      ],
    );
  }

  Widget _buildViolationSummary(Map<String, dynamic> summary) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.assessment, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'ملخص المخالفات',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    'إجمالي المخالفات',
                    summary['totalViolations'].toString(),
                    Icons.warning,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildSummaryCard(
                    'مخالفات حرجة',
                    summary['criticalViolations'].toString(),
                    Icons.error,
                    Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    'تم التصحيح',
                    summary['resolvedViolations'].toString(),
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildSummaryCard(
                    'قيد المعالجة',
                    summary['pendingViolations'].toString(),
                    Icons.pending,
                    Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTextStyles.headlineMediumStyle.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: AppTextStyles.bodySmallStyle.copyWith(
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildViolationStatistics() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.pie_chart, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'إحصائيات المخالفات',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.violationTypes!.entries.map((entry) {
              final total = report.violationTypes!.values.reduce((a, b) => a + b);
              final percentage = (entry.value / total * 100).toStringAsFixed(1);
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: entry.value,
                        child: Container(
                          height: 24,
                          decoration: BoxDecoration(
                            color: _getViolationTypeColor(entry.key),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${entry.value} ($percentage%)',
                        style: AppTextStyles.bodyMediumStyle.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        entry.key,
                        style: AppTextStyles.bodyMediumStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedViolations() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'تفاصيل المخالفات',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.violations!.map((violation) => _buildDetailedViolationItem(violation)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedViolationItem(Map<String, dynamic> violation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getViolationTypeColor(violation['type'] as String).withAlpha(25),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getViolationTypeColor(violation['type'] as String),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    violation['type'] as String,
                    style: AppTextStyles.bodySmallStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '#${violation['id']}',
                  style: AppTextStyles.bodyMediumStyle.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getSeverityColor(violation['severity'] as String).withAlpha(25),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getSeverityIcon(violation['severity'] as String),
                        color: _getSeverityColor(violation['severity'] as String),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        violation['severity'] as String,
                        style: AppTextStyles.bodySmallStyle.copyWith(
                          color: _getSeverityColor(violation['severity'] as String),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  violation['description'] as String,
                  style: AppTextStyles.titleMediumStyle.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  violation['details'] as String,
                  style: AppTextStyles.bodyMediumStyle,
                ),
                const SizedBox(height: 12),
                _buildViolationInfoRow(
                  Icons.location_on,
                  'الموقع',
                  violation['location'] as String,
                ),
                _buildViolationInfoRow(
                  Icons.person,
                  'تم الإبلاغ بواسطة',
                  violation['reportedBy'] as String,
                ),
                _buildViolationInfoRow(
                  Icons.calendar_today,
                  'التاريخ والوقت',
                  '${violation['date']} - ${violation['time']}',
                ),
                if (violation['status'] == 'تم التصحيح') ...[
                  const Divider(height: 24),
                  Text(
                    'الإجراء المتخذ',
                    style: AppTextStyles.titleSmallStyle.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    violation['actionTaken'] as String,
                    style: AppTextStyles.bodyMediumStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'تاريخ المتابعة: ${violation['followUpDate']}',
                    style: AppTextStyles.bodySmallStyle.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ] else if (violation['status'] == 'قيد المعالجة') ...[
                  const Divider(height: 24),
                  Text(
                    'الإجراء المطلوب',
                    style: AppTextStyles.titleSmallStyle.copyWith(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    violation['actionRequired'] as String,
                    style: AppTextStyles.bodyMediumStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'الموعد النهائي: ${violation['deadline']}',
                    style: AppTextStyles.bodySmallStyle.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
                if (violation['images'] != null && (violation['images'] as List).isNotEmpty) ...[
                  const Divider(height: 24),
                  Text(
                    'الصور',
                    style: AppTextStyles.titleSmallStyle.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 80,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: (violation['images'] as List).length,
                      separatorBuilder: (context, index) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        return Container(
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.image,
                              color: Colors.grey[400],
                              size: 32,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViolationInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: AppTextStyles.bodySmallStyle.copyWith(
              color: Colors.grey[600],
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyMediumStyle.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsTaken() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.assignment_turned_in, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'الإجراءات المتخذة',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.actionsTaken!.map((action) => _buildActionItem(action)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(Map<String, dynamic> action) {
    final isCompleted = action['status'] == 'مكتمل';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.green.withAlpha(25) : Colors.orange.withAlpha(25),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCompleted ? Icons.check_circle : Icons.pending,
                color: isCompleted ? Colors.green : Colors.orange,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  action['action'] as String,
                  style: AppTextStyles.bodyLargeStyle.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.person, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                'المسؤول: ${action['responsiblePerson']}',
                style: AppTextStyles.bodySmallStyle,
              ),
              const Spacer(),
              Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text(
                action['date'] as String,
                style: AppTextStyles.bodySmallStyle,
              ),
            ],
          ),
          if (action['notes'] != null) ...[
            const SizedBox(height: 8),
            Text(
              action['notes'] as String,
              style: AppTextStyles.bodySmallStyle.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ],
          if (action['deadline'] != null) ...[
            const SizedBox(height: 8),
            Text(
              'الموعد النهائي: ${action['deadline']}',
              style: AppTextStyles.bodySmallStyle.copyWith(
                color: Colors.orange,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _getViolationTypeColor(String type) {
    switch (type) {
      case 'نظافة':
        return Colors.blue;
      case 'سلامة':
        return Colors.red;
      case 'صحة':
        return Colors.green;
      case 'تشغيلية':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Widget _buildHygieneReport() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildOverallScore(),
        const SizedBox(height: 24),
        _buildInspectionPoints(),
        if (report.hygieneViolations != null && report.hygieneViolations!.isNotEmpty) ...[
          const SizedBox(height: 24),
          _buildHygieneViolations(),
        ],
        if (report.cleaningSchedule != null) ...[
          const SizedBox(height: 24),
          _buildCleaningSchedule(),
        ],
        if (report.inspectionNotes != null && report.inspectionNotes!.isNotEmpty) ...[
          const SizedBox(height: 24),
          _buildInspectionNotes(),
        ],
      ],
    );
  }

  Widget _buildOverallScore() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.star, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'التقييم العام',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${report.overallHygieneScore?.toStringAsFixed(1)}',
                  style: AppTextStyles.headlineLargeStyle.copyWith(
                    color: _getScoreColor(report.overallHygieneScore ?? 0),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '/10',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInspectionPoints() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.checklist, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'نقاط التفتيش',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.inspectionPoints!.map((point) => _buildInspectionPointItem(point)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildInspectionPointItem(Map<String, dynamic> point) {
    final score = point['score'] as double;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                point['area'] as String,
                style: AppTextStyles.titleMediumStyle.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _getScoreColor(score).withAlpha(25),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${score.toStringAsFixed(1)}/10',
                  style: AppTextStyles.bodyLargeStyle.copyWith(
                    color: _getScoreColor(score),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                _getScoreIcon(score),
                color: _getScoreColor(score),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  point['notes'] as String,
                  style: AppTextStyles.bodyMediumStyle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHygieneViolations() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'المخالفات الصحية',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.hygieneViolations!.map((violation) => _buildViolationItem(violation)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildViolationItem(Map<String, dynamic> violation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getViolationStatusColor(violation['status'] as String).withAlpha(25),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            _getViolationStatusIcon(violation['status'] as String),
            color: _getViolationStatusColor(violation['status'] as String),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  violation['description'] as String,
                  style: AppTextStyles.bodyLargeStyle.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'الخطورة: ${violation['severity']}',
                  style: AppTextStyles.bodyMediumStyle.copyWith(
                    color: _getSeverityColor(violation['severity'] as String),
                  ),
                ),
                Text(
                  'الحالة: ${violation['status']}',
                  style: AppTextStyles.bodyMediumStyle.copyWith(
                    color: _getViolationStatusColor(violation['status'] as String),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCleaningSchedule() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.schedule, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'جدول التنظيف',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.cleaningSchedule!.entries.map(
              (entry) => _buildScheduleItem(entry.key, entry.value as Map<String, dynamic>),
            ).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleItem(String area, Map<String, dynamic> schedule) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            area,
            style: AppTextStyles.titleMediumStyle.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _buildScheduleDetail('التكرار', schedule['frequency'] as String),
          _buildScheduleDetail('آخر تنظيف', schedule['lastCleaned'] as String),
          _buildScheduleDetail('التنظيف القادم', schedule['nextScheduled'] as String),
        ],
      ),
    );
  }

  Widget _buildScheduleDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: AppTextStyles.bodyMediumStyle.copyWith(
              color: AppColors.grey,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMediumStyle.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInspectionNotes() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.note, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'ملاحظات التفتيش',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...report.inspectionNotes!.map((note) => _buildNoteItem(note)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteItem(Map<String, dynamic> note) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.circle, size: 8, color: AppColors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              note['note'] as String,
              style: AppTextStyles.bodyMediumStyle,
            ),
          ),
        ],
      ),
    );
  }

  Color _getScoreColor(double score) {
    if (score >= 9) return Colors.green;
    if (score >= 7) return Colors.blue;
    if (score >= 5) return Colors.orange;
    return Colors.red;
  }

  IconData _getScoreIcon(double score) {
    if (score >= 9) return Icons.sentiment_very_satisfied;
    if (score >= 7) return Icons.sentiment_satisfied;
    if (score >= 5) return Icons.sentiment_neutral;
    return Icons.sentiment_dissatisfied;
  }

  Color _getViolationStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'تم التصحيح':
        return Colors.green;
      case 'قيد المعالجة':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _getViolationStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'تم التصحيح':
        return Icons.check_circle;
      case 'قيد المعالجة':
        return Icons.pending;
      default:
        return Icons.error;
    }
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'عالي':
        return Colors.red;
      case 'متوسط':
        return Colors.orange;
      case 'منخفض':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getSeverityIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'عالي':
        return Icons.error;
      case 'متوسط':
        return Icons.warning;
      case 'منخفض':
        return Icons.info;
      default:
        return Icons.info;
    }
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMediumStyle.copyWith(
              color: AppColors.grey,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyLargeStyle.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _shareReport(BuildContext context) async {
    try {
      final pdf = await _generatePDF();
      final tempDir = await getTemporaryDirectory();
      final tempPath = '${tempDir.path}/${_getReportTitle()}.pdf';
      final file = File(tempPath);
      await file.writeAsBytes(await pdf.save());
      
      await Share.shareFiles(
        [tempPath],
        text: 'تقرير ${_getReportTitle()} - ${DateFormat('yyyy/MM/dd').format(report.startDate)}',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('عذراً، حدث خطأ أثناء مشاركة التقرير'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _downloadReport(BuildContext context) async {
    try {
      final pdf = await _generatePDF();
      final dir = await getApplicationDocumentsDirectory();
      final dateStr = DateFormat('yyyy_MM_dd_HH_mm').format(DateTime.now());
      final filePath = '${dir.path}/${_getReportTitle()}_$dateStr.pdf';
      final file = File(filePath);
      await file.writeAsBytes(await pdf.save());

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم حفظ التقرير في المجلد: ${dir.path}'),
          backgroundColor: Colors.green,
          action: SnackBarAction(
            label: 'حسناً',
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('عذراً، حدث خطأ أثناء حفظ التقرير'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<pw.Document> _generatePDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          _buildPDFHeader(),
          _buildPDFContent(),
        ],
      ),
    );

    return pdf;
  }

  pw.Widget _buildPDFHeader() {
    final dateFormat = DateFormat('yyyy/MM/dd');
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              _getReportTitle(),
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              dateFormat.format(DateTime.now()),
            ),
          ],
        ),
        pw.Divider(),
        pw.SizedBox(height: 10),
        pw.Text(
          'الفترة: ${dateFormat.format(report.startDate)} - ${dateFormat.format(report.endDate)}',
        ),
      ],
    );
  }

  pw.Widget _buildPDFContent() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(height: 20),
        if (report.type == 'violation') ...[
          _buildPDFViolationSummary(),
          pw.SizedBox(height: 20),
          _buildPDFViolationDetails(),
        ],
      ],
    );
  }

  pw.Widget _buildPDFViolationSummary() {
    final summary = report.data['summary'] as Map<String, dynamic>;
    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'ملخص المخالفات',
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
            children: [
              _buildPDFSummaryItem(summary['totalViolations'].toString()),
              _buildPDFSummaryItem(summary['criticalViolations'].toString()),
              _buildPDFSummaryItem(summary['resolvedViolations'].toString()),
            ],
          ),
        ],
      ),
    );
  }

  pw.Widget _buildPDFSummaryItem(String value) {
    return pw.Column(
      children: [
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          'إجمالي المخالفات',
          style: pw.TextStyle(
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  pw.Widget _buildPDFViolationDetails() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'تفاصيل المخالفات',
          style: pw.TextStyle(
            fontSize: 18,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 10),
        ...report.violations!.map((violation) => pw.Container(
          margin: const pw.EdgeInsets.only(bottom: 10),
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(),
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    '${violation['type']} - ${violation['id']}',
                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    violation['status'] as String,
                    style: pw.TextStyle(fontSize: 12),
                  ),
                ],
              ),
              pw.SizedBox(height: 5),
              pw.Text(
                violation['description'] as String,
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 5),
              pw.Text(
                'الموقع: ${violation['location']}',
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.Text(
                'التاريخ: ${violation['date']} ${violation['time']}',
                style: pw.TextStyle(fontSize: 12),
              ),
            ],
          ),
        )).toList(),
      ],
    );
  }
} 
