import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';

class LanguageSettingsPage extends StatefulWidget {
  const LanguageSettingsPage({Key? key}) : super(key: key);

  @override
  State<LanguageSettingsPage> createState() => _LanguageSettingsPageState();
}

class _LanguageSettingsPageState extends State<LanguageSettingsPage> {
  String _selectedLang = 'ar';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إعدادات اللغة', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('اختر اللغة', style: AppTextStyles.titleMediumStyle),
            const SizedBox(height: 16),
            RadioListTile<String>(
              value: 'ar',
              groupValue: _selectedLang,
              onChanged: (v) => setState(() => _selectedLang = v!),
              title: Text('العربية', style: AppTextStyles.bodyLargeStyle),
              activeColor: AppColors.primary,
            ),
            RadioListTile<String>(
              value: 'en',
              groupValue: _selectedLang,
              onChanged: (v) => setState(() => _selectedLang = v!),
              title: Text('English', style: AppTextStyles.bodyLargeStyle),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
} 
