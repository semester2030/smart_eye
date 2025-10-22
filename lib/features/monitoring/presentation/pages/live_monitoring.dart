import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/monitoring_bloc.dart';
import '../bloc/monitoring_event.dart';
import '../bloc/monitoring_state.dart';
import '../bloc/violation_bloc.dart';
import 'movement_tracking.dart';
import 'queue_analysis.dart';
import 'active_violations.dart';
import '../../domain/entities/violation_entity.dart';
import '../bloc/violation_event.dart';

class LiveMonitoringPage extends StatefulWidget {
  const LiveMonitoringPage({Key? key}) : super(key: key);

  @override
  State<LiveMonitoringPage> createState() => _LiveMonitoringPageState();
}

class _LiveMonitoringPageState extends State<LiveMonitoringPage> {
  @override
  void initState() {
    super.initState();
    context.read<MonitoringBloc>().add(StartLiveMonitoringEvent());
  }

  void _navigateToMovementTracking() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: BlocProvider.of<MonitoringBloc>(context),
          child: const MovementTrackingPage(),
        ),
      ),
    );
  }

  void _navigateToQueueAnalysis() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: BlocProvider.of<MonitoringBloc>(context),
          child: const QueueAnalysisPage(),
        ),
      ),
    );
  }

  void _navigateToActiveViolations() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: BlocProvider.of<ViolationBloc>(context),
          child: const ActiveViolationsPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'المراقبة المباشرة',
          style: AppTheme.heading2,
        ),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
      ),
      body: BlocBuilder<MonitoringBloc, MonitoringState>(
        builder: (context, state) {
          if (state is MonitoringLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is MonitoringError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppTheme.errorColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: AppTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MonitoringBloc>().add(StartLiveMonitoringEvent());
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الكاميرات النشطة',
                  style: AppTheme.heading3,
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: [
                      _buildCameraPreview(
                        context,
                        'كاميرا المدخل',
                        'CAM_01',
                        true,
                      ),
                      _buildCameraPreview(
                        context,
                        'كاميرا المطبخ',
                        'CAM_02',
                        true,
                      ),
                      _buildCameraPreview(
                        context,
                        'كاميرا صالة الطعام',
                        'CAM_03',
                        false,
                      ),
                      _buildCameraPreview(
                        context,
                        'كاميرا المخزن',
                        'CAM_04',
                        true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'أدوات المراقبة',
                  style: AppTheme.heading3,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildToolCard(
                        context,
                        'تتبع الحركة',
                        Icons.directions_run,
                        AppTheme.primaryColor,
                        _navigateToMovementTracking,
                      ),
                      _buildToolCard(
                        context,
                        'تحليل الطوابير',
                        Icons.people,
                        AppTheme.successColor,
                        _navigateToQueueAnalysis,
                      ),
                      _buildToolCard(
                        context,
                        'المخالفات النشطة',
                        Icons.warning,
                        AppTheme.warningColor,
                        _navigateToActiveViolations,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCameraPreview(
    BuildContext context,
    String name,
    String cameraId,
    bool isActive,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: isActive
                  ? const Icon(
                      Icons.videocam,
                      color: Colors.white,
                      size: 48,
                    )
                  : const Icon(
                      Icons.videocam_off,
                      color: Colors.white54,
                      size: 48,
                    ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: AppTheme.bodyMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive ? AppTheme.successColor : AppTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isActive ? 'نشط' : 'غير نشط',
                        style: AppTheme.bodySmall.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  ViolationEntity _buildMockViolationForCamera(String name, String cameraId) {
    // توليد مخالفة وهمية حسب نوع الكاميرا
    String type = 'safety';
    String description = 'مخالفة غير محددة';
    String severity = 'متوسطة';
    if (name.contains('المطبخ')) {
      type = 'hygiene';
      description = 'عدم ارتداء القفازات أثناء العمل في المطبخ';
      severity = 'حرجة';
    } else if (name.contains('المدخل')) {
      type = 'safety';
      description = 'دخول شخص غير مصرح به عبر المدخل';
      severity = 'مرتفعة';
    } else if (name.contains('صالة')) {
      type = 'safety';
      description = 'تجمع غير مصرح به في صالة الطعام';
      severity = 'منخفضة';
    } else if (name.contains('المخزن')) {
      type = 'hygiene';
      description = 'تخزين مواد غذائية بطريقة غير صحية في المخزن';
      severity = 'مرتفعة';
    }
    return ViolationEntity(
      id: 'vio-${DateTime.now().millisecondsSinceEpoch}',
      type: type,
      description: description,
      location: name,
      timestamp: DateTime.now(),
      severity: severity,
      isActive: true,
      status: 'جديدة',
      imageUrl: null,
      reportedBy: 'نظام المراقبة',
    );
  }

  Widget _buildToolCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: SizedBox(
        width: 160,
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 32,
                    color: color,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
} 
