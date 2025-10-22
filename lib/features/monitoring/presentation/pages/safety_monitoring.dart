import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/safety_bloc.dart';
import '../bloc/safety_event.dart';
import '../bloc/safety_state.dart';
import '../widgets/camera_preview_widget.dart';
import '../widgets/violation_list_widget.dart';

class SafetyMonitoringPage extends StatefulWidget {
  const SafetyMonitoringPage({super.key});

  @override
  State<SafetyMonitoringPage> createState() => _SafetyMonitoringPageState();
}

class _SafetyMonitoringPageState extends State<SafetyMonitoringPage> {
  @override
  void initState() {
    super.initState();
    context.read<SafetyBloc>().add(const StartSafetyEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مراقبة السلامة',
          style: AppTheme.heading2,
        ),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
      ),
      body: BlocBuilder<SafetyBloc, SafetyState>(
        builder: (context, state) {
          if (state is SafetyLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is SafetyError) {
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
                      context.read<SafetyBloc>().add(const StartSafetyEvent());
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is SafetyMonitoring) {
            return Column(
              children: [
                // Status Bar
                Container(
                  padding: const EdgeInsets.all(16),
                  color: state.isActive ? AppTheme.successColor.withOpacity(0.1) : AppTheme.errorColor.withOpacity(0.1),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: state.isActive ? AppTheme.successColor : AppTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        state.isActive ? 'المراقبة نشطة' : 'المراقبة متوقفة',
                        style: AppTheme.bodyMedium.copyWith(
                          color: state.isActive ? AppTheme.successColor : AppTheme.errorColor,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Camera Preview
                Expanded(
                  flex: 2,
                  child: CameraPreviewWidget(
                    isActive: state.isActive,
                    cameraName: 'كاميرا مناطق العمل',
                  ),
                ),

                // Control Buttons
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<SafetyBloc>().add(const StartSafetyEvent());
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('بدء المراقبة'),
                        style: AppTheme.successButtonStyle,
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<SafetyBloc>().add(const StopSafetyEvent());
                        },
                        icon: const Icon(Icons.stop),
                        label: const Text('إيقاف المراقبة'),
                        style: AppTheme.errorButtonStyle,
                      ),
                    ],
                  ),
                ),

                // Violations List
                Expanded(
                  flex: 3,
                  child: ViolationListWidget(
                    violations: state.violations,
                    emptyMessage: 'لا توجد مخالفات سلامة',
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
