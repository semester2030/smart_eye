import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/features/auth/domain/entities/user_type.dart';

class UserTypeSelectionPage extends StatelessWidget {
  const UserTypeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'اختر نوع الحساب',
          style: AppTextStyles.headlineMediumStyle.copyWith(color: AppColors.white),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildUserTypeCard(
            context,
            'مالك المطعم',
            'إدارة كاملة للمطعم وجميع الفروع',
            UserType.restaurantOwner,
            Icons.business,
          ),
          const SizedBox(height: 16),
          _buildUserTypeCard(
            context,
            'مدير المطعم',
            'إدارة فرع محدد من المطعم',
            UserType.restaurantManager,
            Icons.manage_accounts,
          ),
          const SizedBox(height: 16),
          _buildUserTypeCard(
            context,
            'موظف',
            'صلاحيات محددة في الفرع',
            UserType.staff,
            Icons.person_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildUserTypeCard(
    BuildContext context,
    String title,
    String description,
    UserType userType,
    IconData icon,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => Navigator.pop(context, userType),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                icon,
                size: 32,
                color: AppColors.primary,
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
                      style: AppTextStyles.bodyMediumStyle.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textSecondary,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
} 
