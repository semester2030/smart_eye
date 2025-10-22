import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import 'report_generation_page.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({Key? key}) : super(key: key);

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  void _navigateToReportGeneration(BuildContext context, String type) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReportGenerationPage(initialType: type),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'التقارير',
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildReportSection(
            title: 'تقارير المراقبة',
            icon: Icons.visibility,
            onTap: () => _navigateToReportGeneration(context, 'monitoring'),
          ),
          const SizedBox(height: 16),
          _buildReportSection(
            title: 'تقارير الأداء',
            icon: Icons.trending_up,
            onTap: () => _navigateToReportGeneration(context, 'performance'),
          ),
          const SizedBox(height: 16),
          _buildReportSection(
            title: 'تقارير المخالفات',
            icon: Icons.warning,
            onTap: () => _navigateToReportGeneration(context, 'violation'),
          ),
          const SizedBox(height: 16),
          _buildReportSection(
            title: 'تقارير النظافة',
            icon: Icons.cleaning_services,
            onTap: () => _navigateToReportGeneration(context, 'hygiene'),
          ),
        ],
      ),
    );
  }

  Widget _buildReportSection({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Icon(icon, color: AppColors.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.titleMediumStyle,
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.grey),
            ],
          ),
        ),
      ),
    );
  }
} 