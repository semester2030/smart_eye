import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import '../../data/models/staff_model.dart';
import 'package:intl/intl.dart';

class StaffDetailsPage extends StatelessWidget {
  final StaffModel staff;

  const StaffDetailsPage({Key? key, required this.staff}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'تفاصيل الموظف',
          style: AppTextStyles.appBarTitle,
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: staff.imageUrl.isNotEmpty
                        ? NetworkImage(staff.imageUrl)
                        : null,
                    child: staff.imageUrl.isEmpty
                        ? Text(
                            staff.name[0],
                            style: AppTextStyles.headlineLargeStyle,
                          )
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    staff.name,
                    style: AppTextStyles.titleLargeStyle,
                  ),
                  Text(
                    staff.position,
                    style: AppTextStyles.titleMediumStyle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: staff.isActive
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      staff.isActive ? 'نشط' : 'غير نشط',
                      style: AppTextStyles.labelMediumStyle.copyWith(
                        color: staff.isActive ? AppColors.success : AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Basic Information
            _buildSection(
              title: 'المعلومات الأساسية',
              children: [
                _buildInfoRow(
                  icon: Icons.business,
                  label: 'القسم',
                  value: staff.department,
                ),
                _buildInfoRow(
                  icon: Icons.email,
                  label: 'البريد الإلكتروني',
                  value: staff.email,
                ),
                _buildInfoRow(
                  icon: Icons.phone,
                  label: 'رقم الهاتف',
                  value: staff.phone,
                ),
                _buildInfoRow(
                  icon: Icons.calendar_today,
                  label: 'تاريخ الانضمام',
                  value: DateFormat('dd/MM/yyyy').format(staff.joinDate),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Performance Section
            if (staff.performance.isNotEmpty) ...[
              _buildSection(
                title: 'الأداء',
                children: [
                  for (var entry in staff.performance.entries)
                    _buildInfoRow(
                      icon: Icons.assessment,
                      label: entry.key,
                      value: entry.value.toString(),
                    ),
                ],
              ),
              const SizedBox(height: 24),
            ],
            // Schedule Section
            if (staff.schedule.isNotEmpty) ...[
              _buildSection(
                title: 'جدول العمل',
                children: [
                  for (var entry in staff.schedule.entries)
                    _buildInfoRow(
                      icon: Icons.access_time,
                      label: entry.key,
                      value: entry.value.toString(),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to edit staff page
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.edit),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      color: AppColors.surface,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.titleMediumStyle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: AppColors.primary,
          ),
          const SizedBox(width: 8),
          Text(
            '$label:',
            style: AppTextStyles.bodyMediumStyle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyLargeStyle,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
} 