import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/hygiene_bloc.dart';
import '../bloc/hygiene_event.dart';
import '../bloc/hygiene_state.dart';
import '../widgets/camera_preview_widget.dart';
import '../widgets/violation_list_widget.dart';

class HygieneMonitoringPage extends StatefulWidget {
  const HygieneMonitoringPage({super.key});

  @override
  State<HygieneMonitoringPage> createState() => _HygieneMonitoringPageState();
}

class _HygieneMonitoringPageState extends State<HygieneMonitoringPage> {
  @override
  void initState() {
    super.initState();
    context.read<HygieneBloc>().add(const StartHygieneEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مراقبة النظافة',
          style: AppTheme.heading2,
        ),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
      ),
      body: BlocBuilder<HygieneBloc, HygieneState>(
        builder: (context, state) {
          if (state is HygieneLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is HygieneError) {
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
                      context.read<HygieneBloc>().add(const StartHygieneEvent());
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is HygieneMonitoring) {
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
                    cameraName: 'كاميرا المطبخ',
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
                          context.read<HygieneBloc>().add(const StartHygieneEvent());
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('بدء المراقبة'),
                        style: AppTheme.successButtonStyle,
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<HygieneBloc>().add(const StopHygieneEvent());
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
                    emptyMessage: 'لا توجد مخالفات نظافة',
                  ),
                ),
              ],
            );
          }

          if (state is HygieneLoaded) {
            final hygiene = state.hygiene;
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.cleaning_services, color: Colors.green, size: 32),
                      const SizedBox(width: 12),
                      Text('حالة النظافة: ', style: AppTheme.heading3),
                      Text(hygiene.status, style: AppTheme.bodyLarge.copyWith(color: Colors.green)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('آخر فحص: ${hygiene.lastCheck}', style: AppTheme.bodyMedium),
                  const SizedBox(height: 16),
                  Text('ملاحظات:', style: AppTheme.bodyMedium),
                  Text(hygiene.notes, style: AppTheme.bodyLarge),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
