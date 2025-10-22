import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_eye/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:smart_eye/core/routes/app_router.dart';
import 'package:smart_eye/features/auth/domain/entities/user_type.dart';
import 'package:smart_eye/features/notifications/presentation/pages/notifications_page.dart';
import 'package:smart_eye/features/subscriptions/presentation/pages/subscriptions_page.dart';

class MainDashboardPage extends StatelessWidget {
  const MainDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc()..add(LoadDashboardStats()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'لوحة التحكم',
            style: AppTextStyles.appBarTitle,
          ),
          centerTitle: true,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
        ),
        body: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            if (state is DashboardLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is DashboardError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: AppColors.error,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      style: AppTextStyles.error,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DashboardBloc>().add(LoadDashboardStats());
                      },
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }
            if (state is DashboardLoaded) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildWelcomeCard(),
                    const SizedBox(height: 16),
                    _buildStatsGrid(state.stats),
                    const SizedBox(height: 16),
                    _buildQuickActions(),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Card(
      color: AppColors.primary,
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(0, 40, 0, 40),
        child: Image.asset(
          'assets/images/logo/smart_eye_logo.png',
          width: double.infinity,
          height: 140,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            // في حالة عدم وجود الصورة، نعرض نص بديل
            return Container(
              width: double.infinity,
              height: 140,
              padding: const EdgeInsets.all(16),
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.remove_red_eye,
                    size: 48,
                    color: AppColors.white,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'SMART EYE',
                    style: AppTextStyles.headlineLargeStyle.copyWith(
                      color: AppColors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'نظام مراقبة المطاعم وإدارة الجودة',
                    style: AppTextStyles.bodyMediumStyle.copyWith(
                      color: AppColors.white.withAlpha(204),
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatsGrid(DashboardStats stats) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // تحديد عدد الأعمدة حسب عرض الشاشة
        int crossAxisCount;
        double childAspectRatio;
        
        if (constraints.maxWidth > 1200) {
          // شاشات كبيرة جداً (Desktop)
          crossAxisCount = 3;
          childAspectRatio = 1.3;
        } else if (constraints.maxWidth > 800) {
          // شاشات متوسطة (Tablet/Web)
          crossAxisCount = 3;
          childAspectRatio = 1.2;
        } else if (constraints.maxWidth > 600) {
          // شاشات صغيرة (Tablet Portrait)
          crossAxisCount = 2;
          childAspectRatio = 1.1;
        } else {
          // موبايل
          crossAxisCount = 2;
          childAspectRatio = 1.0;
        }
        
        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: childAspectRatio,
          children: [
            _buildStatCard(
              'المطاعم',
              stats.totalRestaurants.toString(),
              Icons.restaurant,
              AppColors.primary,
            ),
            _buildStatCard(
              'المراقبة النشطة',
              stats.activeMonitoring.toString(),
              Icons.visibility,
              AppColors.monitoringActive,
            ),
            _buildStatCard(
              'الموظفين',
              stats.totalStaff.toString(),
              Icons.people,
              AppColors.info,
            ),
            _buildStatCard(
              'التقارير المعلقة',
              stats.pendingReports.toString(),
              Icons.description,
              AppColors.warning,
            ),
            _buildStatCard(
              'التنبيهات',
              stats.totalAlerts.toString(),
              Icons.warning,
              AppColors.error,
            ),
            _buildStatCard(
              'مؤشر الجودة',
              '${stats.qualityScore}%',
              Icons.analytics,
              AppColors.success,
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // تحديد الأحجام حسب حجم الشاشة
        double iconSize = constraints.maxWidth > 600 ? 48 : 32;
        double padding = constraints.maxWidth > 600 ? 24 : 16;
        double spacing = constraints.maxWidth > 600 ? 12 : 8;
        
        return Card(
          elevation: 2,
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: iconSize),
                SizedBox(height: spacing),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: AppTextStyles.headlineMediumStyle.copyWith(
                      color: color,
                      fontSize: constraints.maxWidth > 600 ? 28 : 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: spacing * 0.5),
                Text(
                  title,
                  style: AppTextStyles.bodyMediumStyle.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: constraints.maxWidth > 600 ? 16 : 14,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickActions() {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state is DashboardLoaded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                child: Text(
                  'الوصول السريع',
                  style: AppTextStyles.titleLargeStyle,
                ),
              ),
              Card(
                child: Column(
                  children: [
                    _buildActionTile(
                      'المراقبة المباشرة',
                      'عرض كاميرات المراقبة',
                      Icons.videocam,
                      AppColors.monitoringActive,
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.monitoring,
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'المطاعم',
                      'إدارة المطاعم والفروع',
                      Icons.restaurant,
                      AppColors.primary,
                      () {
                        if (state.userType == UserType.restaurantOwner) {
                          Navigator.pushNamed(
                            context,
                            AppRouter.restaurantDashboard,
                            arguments: state.currentRestaurantId,
                          );
                        } else {
                          Navigator.pushNamed(
                            context,
                            AppRouter.branchManagement,
                            arguments: state.currentRestaurant,
                          );
                        }
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'التحليلات',
                      'تحليل البيانات والأداء',
                      Icons.analytics,
                      AppColors.info,
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.analysis,
                          arguments: 'all',
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'التقارير',
                      'عرض وإدارة التقارير',
                      Icons.assessment,
                      AppColors.warning,
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.reports,
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'التنبيهات',
                      'التنبيهات والمخالفات',
                      Icons.notifications_active,
                      Colors.red,
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.alerts,
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'الموظفين',
                      'إدارة الموظفين',
                      Icons.people,
                      AppColors.success,
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.staffManagement,
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'المشاريع',
                      'إدارة المشاريع والمهام',
                      Icons.work,
                      AppColors.primary,
                      () {},
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'الإشعارات',
                      'عرض وإدارة الإشعارات',
                      Icons.notifications,
                      AppColors.warning,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotificationsPage(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'الخدمات',
                      'إدارة الخدمات المقدمة',
                      Icons.room_service,
                      AppColors.info,
                      () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.services,
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'الاشتراكات',
                      'إدارة الاشتراكات والفواتير',
                      Icons.card_membership,
                      AppColors.success,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SubscriptionsPage(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildActionTile(
                      'الإعدادات',
                      'إعدادات النظام',
                      Icons.settings,
                      AppColors.textSecondary,
                      () {
                        Navigator.pushNamed(
                          context,
                          '/settings-main',
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildActionTile(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: AppTextStyles.titleMediumStyle),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodySmallStyle.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: AppColors.textSecondary,
        size: 16,
      ),
      onTap: onTap,
    );
  }
}
