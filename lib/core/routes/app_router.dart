import 'package:flutter/material.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/pages/main_dashboard_page.dart';
import '../../features/restaurants/presentation/pages/restaurants_page.dart';
import '../../features/restaurants/domain/entities/restaurant.dart';
import '../../features/restaurants/presentation/pages/restaurant_dashboard.dart';
import '../../features/restaurants/presentation/pages/branch_management.dart';
import '../../features/restaurants/presentation/pages/table_management.dart';
import '../../features/analysis/presentation/pages/analysis_dashboard_page.dart';
import '../../features/analysis/presentation/pages/analysis_result_page.dart';
import '../../features/analysis/domain/entities/analysis_result_entity.dart';
import '../../features/monitoring/presentation/pages/live_monitoring.dart';
import '../../features/monitoring/presentation/pages/monitoring_home_page.dart';
import '../../features/monitoring/presentation/pages/camera_schedule_page.dart';
import '../../features/monitoring/presentation/pages/hygiene_monitoring.dart';
import '../../features/monitoring/presentation/pages/safety_monitoring.dart';
import '../../features/cameras/presentation/pages/camera_discovery_page.dart';
import '../../features/cameras/presentation/pages/camera_list_page.dart';
import '../../features/cameras/presentation/pages/camera_add_page.dart';
import '../../features/cameras/presentation/pages/camera_roi_page.dart';
import '../../features/cameras/presentation/pages/camera_rules_page.dart';
import '../../features/cameras/domain/entities/camera_entity.dart';
import '../../features/alerts/presentation/pages/alerts_list_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/staff/presentation/pages/staff_management.dart';
import '../../features/services/presentation/pages/services_page.dart';
import '../../features/settings/presentation/pages/settings_main_page.dart';
import '../../features/settings/presentation/pages/profile_settings_page.dart';
import '../../features/settings/presentation/pages/language_settings_page.dart';
import '../../features/settings/presentation/pages/notification_settings_page.dart';
import '../../features/settings/presentation/pages/team_settings_page.dart';
import '../../features/settings/presentation/pages/camera_settings_page.dart';
import '../../features/settings/presentation/pages/app_settings_page.dart';

class AppRouter {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String restaurants = '/restaurants';
  static const String restaurantDashboard = '/restaurant-dashboard';
  static const String branchManagement = '/branch-management';
  static const String tableManagement = '/table-management';
  static const String analysis = '/analysis';
  static const String analysisResult = '/analysis-result';
  static const String reports = '/reports';
  static const String staffManagement = '/staff-management';
  static const String services = '/services';
  
  // Monitoring Routes
  static const String monitoring = '/monitoring';
  static const String liveMonitoring = '/monitoring/live';
  static const String cameraSchedule = '/monitoring/camera-schedule';
  static const String hygieneMonitoring = '/monitoring/hygiene';
  static const String safetyMonitoring = '/monitoring/safety';
  
  // Camera Routes
  static const String cameraDiscovery = '/cameras/discovery';
  static const String cameraList = '/cameras/list';
  static const String cameraAdd = '/cameras/add';
  static const String cameraROI = '/cameras/roi';
  static const String cameraRules = '/cameras/rules';
  
  // Alert Routes
  static const String alerts = '/alerts';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const MainDashboardPage());
      case restaurants:
        return MaterialPageRoute(builder: (_) => const RestaurantsPage());
      case restaurantDashboard:
        final String restaurantId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => RestaurantDashboard(restaurantId: restaurantId),
        );
      
      case branchManagement:
        final Restaurant restaurant = settings.arguments as Restaurant;
        return MaterialPageRoute(
          builder: (_) => BranchManagement(restaurant: restaurant),
        );

      case tableManagement:
        final String branchId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => TableManagement(branchId: branchId),
        );

      case analysis:
        final String restaurantId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => AnalysisDashboardPage(restaurantId: restaurantId),
        );

      case analysisResult:
        if (settings.arguments is! AnalysisResultEntity) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text('Invalid arguments for analysis result page'),
              ),
            ),
          );
        }
        final result = settings.arguments as AnalysisResultEntity;
        return MaterialPageRoute(
          builder: (_) => AnalysisResultPage(result: result),
        );

      // Monitoring Routes
      case monitoring:
        return MaterialPageRoute(builder: (_) => const MonitoringHomePage());
      case liveMonitoring:
        return MaterialPageRoute(builder: (_) => const LiveMonitoringPage());
      case cameraSchedule:
        return MaterialPageRoute(builder: (_) => const CameraSchedulePage());
      case hygieneMonitoring:
        return MaterialPageRoute(builder: (_) => const HygieneMonitoringPage());
      case safetyMonitoring:
        return MaterialPageRoute(builder: (_) => const SafetyMonitoringPage());
      
      // Camera Routes
      case cameraDiscovery:
        return MaterialPageRoute(builder: (_) => const CameraDiscoveryPage());
      
      case cameraList:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => CameraListPage(
            restaurantId: args['restaurantId'] as String,
            branchId: args['branchId'] as String,
            branchName: args['branchName'] as String,
          ),
        );
      
      case cameraAdd:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => CameraAddPage(
            restaurantId: args['restaurantId'] as String,
            branchId: args['branchId'] as String,
          ),
        );
      
      case cameraROI:
        final camera = settings.arguments as CameraEntity;
        return MaterialPageRoute(
          builder: (_) => CameraROIPage(camera: camera),
        );
      
      case cameraRules:
        final camera = settings.arguments as CameraEntity;
        return MaterialPageRoute(
          builder: (_) => CameraRulesPage(camera: camera),
        );
      
      // Alert Routes
      case alerts:
        return MaterialPageRoute(builder: (_) => const AlertsListPage());

      case services:
        return MaterialPageRoute(builder: (_) => const ServicesPage());

      case reports:
        return MaterialPageRoute(
          builder: (_) => const ReportsPage(),
        );

      case staffManagement:
        return MaterialPageRoute(
          builder: (_) => const StaffManagementPage(),
        );
      case '/settings-main':
        return MaterialPageRoute(
          builder: (_) => const SettingsMainPage(),
        );
      case '/profile-settings':
        return MaterialPageRoute(
          builder: (_) => const ProfileSettingsPage(),
        );
      case '/language-settings':
        return MaterialPageRoute(
          builder: (_) => const LanguageSettingsPage(),
        );
      case '/notification-settings':
        return MaterialPageRoute(
          builder: (_) => const NotificationSettingsPage(),
        );
      case '/team-settings':
        return MaterialPageRoute(
          builder: (_) => const TeamSettingsPage(),
        );
      case '/camera-settings':
        return MaterialPageRoute(
          builder: (_) => const CameraSettingsPage(),
        );
      case '/app-settings':
        return MaterialPageRoute(
          builder: (_) => const AppSettingsPage(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('لا يوجد مسار لـ \\${settings.name}'),
            ),
          ),
        );
    }
  }
} 
