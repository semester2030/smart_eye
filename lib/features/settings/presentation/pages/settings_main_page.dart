import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';

class SettingsMainPage extends StatelessWidget {
  const SettingsMainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<_SettingsItem> items = [
      _SettingsItem(
        title: 'الملف الشخصي',
        subtitle: 'معلومات الحساب وتعديل البيانات',
        icon: Icons.person_outline,
        route: '/profile-settings',
      ),
      _SettingsItem(
        title: 'اللغة',
        subtitle: 'تغيير لغة التطبيق',
        icon: Icons.language,
        route: '/language-settings',
      ),
      _SettingsItem(
        title: 'الإشعارات',
        subtitle: 'ضبط تفضيلات التنبيهات',
        icon: Icons.notifications_none,
        route: '/notification-settings',
      ),
      _SettingsItem(
        title: 'الفريق',
        subtitle: 'إدارة أعضاء الفريق والصلاحيات',
        icon: Icons.group_outlined,
        route: '/team-settings',
      ),
      _SettingsItem(
        title: 'الكاميرات',
        subtitle: 'إعدادات الكاميرات والجدولة',
        icon: Icons.videocam_outlined,
        route: '/camera-settings',
      ),
      _SettingsItem(
        title: 'إعدادات التطبيق',
        subtitle: 'إعدادات النظام العامة',
        icon: Icons.settings_outlined,
        route: '/app-settings',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('الإعدادات', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.background,
      body: ListView.separated(
        padding: const EdgeInsets.all(24),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = items[index];
          return Material(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.pushNamed(context, item.route),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primary.withOpacity(0.12),
                      radius: 24,
                      child: Icon(item.icon, color: AppColors.primary, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: AppTextStyles.titleMediumStyle),
                          const SizedBox(height: 4),
                          Text(item.subtitle, style: AppTextStyles.bodySmallStyle.copyWith(color: AppColors.textLight)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey, size: 28),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SettingsItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  const _SettingsItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });
} 
