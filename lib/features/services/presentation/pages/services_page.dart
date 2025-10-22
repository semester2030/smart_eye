import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import 'food_service_page.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الخدمات',
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildServiceCard(
            context,
            title: 'خدمة الطعام',
            description: 'إدارة ومراقبة خدمات الطعام',
            icon: Icons.restaurant_menu,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FoodServicePage(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildServiceCard(
            context,
            title: 'مراقبة النظافة',
            description: 'متابعة وإدارة النظافة',
            icon: Icons.cleaning_services,
            onTap: () {
              // TODO: Navigate to hygiene monitoring page
            },
          ),
          const SizedBox(height: 16),
          _buildServiceCard(
            context,
            title: 'إدارة السلامة',
            description: 'مراقبة وإدارة معايير السلامة',
            icon: Icons.health_and_safety,
            onTap: () {
              // TODO: Navigate to safety management page
            },
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: Icon(
                      icon,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.titleMediumStyle,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: AppTextStyles.bodySmallStyle.copyWith(
                            color: AppColors.textSecondary.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.primary,
                    size: 16,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
} 