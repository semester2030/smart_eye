import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';

class TeamSettingsPage extends StatelessWidget {
  const TeamSettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> team = [
      {'name': 'أحمد علي', 'role': 'مدير'},
      {'name': 'سارة محمد', 'role': 'مشرف'},
      {'name': 'خالد يوسف', 'role': 'موظف'},
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('إعدادات الفريق', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView.separated(
          itemCount: team.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, i) {
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: Icon(Icons.person, color: AppColors.primary),
                ),
                title: Text(team[i]['name']!, style: AppTextStyles.titleMediumStyle),
                subtitle: Text(team[i]['role']!, style: AppTextStyles.bodySmallStyle),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: AppColors.error),
                  onPressed: () {},
                ),
              ),
            );
          },
        ),
      ),
    );
  }
} 
