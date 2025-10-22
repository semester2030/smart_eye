import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({Key? key}) : super(key: key);

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  bool _general = true;
  bool _alerts = true;
  bool _offers = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إعدادات الإشعارات', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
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
              value: _general,
              onChanged: (v) => setState(() => _general = v),
              title: Text('الإشعارات العامة', style: AppTextStyles.titleMediumStyle),
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              value: _alerts,
              onChanged: (v) => setState(() => _alerts = v),
              title: Text('تنبيهات النظام', style: AppTextStyles.titleMediumStyle),
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              value: _offers,
              onChanged: (v) => setState(() => _offers = v),
              title: Text('العروض والتحديثات', style: AppTextStyles.titleMediumStyle),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
} 
