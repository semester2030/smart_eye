import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../injection_container.dart';
import '../bloc/monitoring_bloc.dart';
import '../bloc/camera_bloc.dart';
import '../bloc/hygiene_bloc.dart';
import '../bloc/safety_bloc.dart';
import 'camera_schedule_page.dart';
import 'hygiene_monitoring.dart';
import 'safety_monitoring.dart';
import 'live_monitoring.dart';

class MonitoringHomePage extends StatelessWidget {
  const MonitoringHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // مربع اللوقو في الأعلى - يغطي المساحة كاملة
            Container(
              width: double.infinity,
              color: AppTheme.primaryColor,
              padding: const EdgeInsets.fromLTRB(0, 40, 0, 40),
              child: Image.asset(
                'assets/images/logo/smart_eye_logo.png',
                width: double.infinity,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 100,
                    alignment: Alignment.center,
                    child: const Text(
                      'SMART EYE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),
            // المحتوى
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'خدمات المراقبة',
                    style: AppTheme.heading3,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildFeatureCard(
                    context,
                    'المراقبة المباشرة',
                    Icons.videocam,
                    AppTheme.primaryColor,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (context) => sl<MonitoringBloc>(),
                          child: const LiveMonitoringPage(),
                        ),
                      ),
                    ),
                  ),
                  _buildFeatureCard(
                    context,
                    'جدولة الكاميرات',
                    Icons.schedule,
                    AppTheme.successColor,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (context) => sl<CameraBloc>(),
                          child: const CameraSchedulePage(),
                        ),
                      ),
                    ),
                  ),
                  _buildFeatureCard(
                    context,
                    'مراقبة النظافة',
                    Icons.cleaning_services,
                    AppTheme.warningColor,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (context) => sl<HygieneBloc>(),
                          child: const HygieneMonitoringPage(),
                        ),
                      ),
                    ),
                  ),
                  _buildFeatureCard(
                    context,
                    'مراقبة السلامة',
                    Icons.health_and_safety,
                    AppTheme.infoColor,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (context) => sl<SafetyBloc>(),
                          child: const SafetyMonitoringPage(),
                        ),
                      ),
                    ),
                  ),
                  _buildFeatureCard(
                    context,
                    'اكتشاف الكاميرات',
                    Icons.camera_alt,
                    AppTheme.secondaryColor,
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.cameraDiscovery,
                    ),
                  ),
                  _buildFeatureCard(
                    context,
                    'إدارة الكاميرات',
                    Icons.settings_input_antenna,
                    Colors.purple,
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.cameraList,
                      arguments: {
                        'restaurantId': 'demo_restaurant',
                        'branchId': 'demo_branch',
                        'branchName': 'الفرع الرئيسي',
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: AppTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
} 