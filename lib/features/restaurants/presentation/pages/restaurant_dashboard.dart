import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/restaurant.dart';
import '../../../../core/routes/app_router.dart';

class RestaurantDashboard extends StatelessWidget {
  final String restaurantId;

  const RestaurantDashboard({
    Key? key,
    required this.restaurantId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // بيانات تجريبية للمطعم
    final Restaurant demoRestaurant = Restaurant(
      id: 'demo-1',
      name: 'مطعم نموذجي',
      ownerId: 'owner-1',
      ownerName: 'محمد أحمد',
      commercialRegistrationNo: '1234567890',
      address: 'شارع الملك فهد، الرياض',
      phone: '0512345678',
      email: 'demo@restaurant.com',
      branchIds: ['branch-1', 'branch-2'],
      isActive: true,
      subscriptionEndDate: DateTime.now().add(const Duration(days: 365)),
      isMonitored: true,
      activeCamerasCount: 4,
      rating: 4.5,
      reviewCount: 120,
      cuisineType: 'شرقي',
      workingHours: const {},
      location: const Location(
        latitude: 24.7136,
        longitude: 46.6753,
        formattedAddress: 'شارع الملك فهد، حي العليا، الرياض',
        city: 'الرياض',
        area: 'العليا',
        street: 'شارع الملك فهد',
      ),
      images: const ['image1.jpg', 'image2.jpg'],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'لوحة تحكم المطعم',
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // معلومات المطعم الأساسية
            _buildRestaurantInfo(demoRestaurant),
            const SizedBox(height: 24),
            
            // إحصائيات المطعم
            _buildRestaurantStats(demoRestaurant),
            const SizedBox(height: 24),
            
            // قسم المراقبة
            _buildMonitoringSection(context, demoRestaurant),
            const SizedBox(height: 24),
            
            // إدارة الفروع والطاولات
            _buildManagementSection(context, demoRestaurant),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantInfo(Restaurant restaurant) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  restaurant.name,
                  style: AppTextStyles.titleLargeStyle,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: restaurant.isActive ? AppColors.success.withOpacity(0.1) : AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    restaurant.isActive ? 'نشط' : 'غير نشط',
                    style: AppTextStyles.labelMediumStyle.copyWith(
                      color: restaurant.isActive ? AppColors.success : AppColors.error,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text(
                  restaurant.address,
                  style: AppTextStyles.bodyMediumStyle.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantStats(Restaurant restaurant) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(
          title: 'التقييم',
          value: restaurant.rating.toString(),
          icon: Icons.star,
          color: AppColors.warning,
        ),
        _buildStatCard(
          title: 'عدد التقييمات',
          value: restaurant.reviewCount.toString(),
          icon: Icons.reviews,
          color: AppColors.info,
        ),
        _buildStatCard(
          title: 'عدد الفروع',
          value: restaurant.branchIds.length.toString(),
          icon: Icons.store,
          color: AppColors.primary,
        ),
        _buildStatCard(
          title: 'الكاميرات النشطة',
          value: restaurant.activeCamerasCount.toString(),
          icon: Icons.videocam,
          color: restaurant.isMonitored ? AppColors.success : AppColors.textSecondary,
        ),
      ],
    );
  }

  Widget _buildMonitoringSection(BuildContext context, Restaurant restaurant) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'حالة المراقبة',
                  style: AppTextStyles.titleMediumStyle,
                ),
                Switch(
                  value: restaurant.isMonitored,
                  onChanged: (value) {
                    // تحديث حالة المراقبة
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
            if (restaurant.isMonitored) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                onPressed: () {
                  // فتح شاشة عرض الكاميرات
                },
                icon: const Icon(Icons.videocam),
                label: const Text('عرض الكاميرات'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.analysis,
                          arguments: restaurantId,
                        );
                      },
                      icon: const Icon(Icons.analytics),
                      label: const Text('التحليلات'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildManagementSection(BuildContext context, Restaurant restaurant) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إدارة المطعم',
              style: AppTextStyles.titleMediumStyle,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRouter.branchManagement,
                        arguments: restaurant,
                      );
                    },
                    icon: const Icon(Icons.store),
                    label: const Text('إدارة الفروع'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRouter.tableManagement,
                        arguments: restaurant.branchIds.first,
                      );
                    },
                    icon: const Icon(Icons.table_restaurant),
                    label: const Text('إدارة الطاولات'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: AppTextStyles.labelMediumStyle.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTextStyles.headlineSmallStyle.copyWith(
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 
