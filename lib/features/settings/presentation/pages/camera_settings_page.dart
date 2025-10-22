import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';

class CameraSettingsPage extends StatefulWidget {
  const CameraSettingsPage({Key? key}) : super(key: key);

  @override
  State<CameraSettingsPage> createState() => _CameraSettingsPageState();
}

class _CameraSettingsPageState extends State<CameraSettingsPage> {
  final List<Map<String, dynamic>> _cameras = [
    {'name': 'كاميرا المدخل', 'enabled': true},
    {'name': 'كاميرا المطبخ', 'enabled': false},
    {'name': 'كاميرا الصالة', 'enabled': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إعدادات الكاميرات', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView.separated(
          itemCount: _cameras.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, i) {
            return Card(
              child: ListTile(
                leading: Icon(Icons.videocam, color: AppColors.primary),
                title: Text(_cameras[i]['name'], style: AppTextStyles.titleMediumStyle),
                trailing: Switch(
                  value: _cameras[i]['enabled'],
                  activeColor: AppColors.primary,
                  onChanged: (v) => setState(() => _cameras[i]['enabled'] = v),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
} 
