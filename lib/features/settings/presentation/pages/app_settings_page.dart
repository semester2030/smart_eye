import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';

class AppSettingsPage extends StatefulWidget {
  const AppSettingsPage({Key? key}) : super(key: key);

  @override
  State<AppSettingsPage> createState() => _AppSettingsPageState();
}

class _AppSettingsPageState extends State<AppSettingsPage> {
  bool _darkMode = false;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إعدادات التطبيق', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              value: _darkMode,
              onChanged: (v) => setState(() => _darkMode = v),
              title: Text('الوضع الليلي', style: AppTextStyles.titleMediumStyle),
              subtitle: Text('تفعيل أو إيقاف الوضع الليلي', style: AppTextStyles.bodySmallStyle),
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              value: _notifications,
              onChanged: (v) => setState(() => _notifications = v),
              title: Text('الإشعارات', style: AppTextStyles.titleMediumStyle),
              subtitle: Text('تفعيل أو إيقاف الإشعارات', style: AppTextStyles.bodySmallStyle),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
} 
