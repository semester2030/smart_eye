import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/monitoring_bloc.dart';
import '../bloc/monitoring_event.dart';
import '../bloc/monitoring_state.dart';

class MovementTrackingPage extends StatefulWidget {
  const MovementTrackingPage({Key? key}) : super(key: key);

  @override
  State<MovementTrackingPage> createState() => _MovementTrackingPageState();
}

class _MovementTrackingPageState extends State<MovementTrackingPage> {
  @override
  void initState() {
    super.initState();
    context.read<MonitoringBloc>().add(StartMovementTrackingEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'تتبع الحركة',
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
                      context.read<MonitoringBloc>().add(StartMovementTrackingEvent());
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is MovementTracking) {
            return Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      // Camera Preview with Movement Overlay
                      Container(
                        color: Colors.black,
                        child: Center(
                          child: state.isTracking
                              ? const Icon(
                                  Icons.directions_walk,
                                  color: Colors.white,
                                  size: 48,
                                )
                              : const Icon(
                                  Icons.directions_walk_outlined,
                                  color: Colors.white,
                                  size: 48,
                                ),
                        ),
                      ),
                      // Controls Overlay
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: Card(
                          elevation: AppTheme.cardTheme.elevation,
                          shape: AppTheme.cardTheme.shape,
                          color: Colors.black.withOpacity(0.5),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    state.isTracking
                                        ? Icons.pause_circle
                                        : Icons.play_circle,
                                    color: AppTheme.primaryColor,
                                    size: 32,
                                  ),
                                  onPressed: () {
                                    if (state.isTracking) {
                                      context
                                          .read<MonitoringBloc>()
                                          .add(PauseMovementTrackingEvent());
                                    } else {
                                      context
                                          .read<MonitoringBloc>()
                                          .add(ResumeMovementTrackingEvent());
                                    }
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.settings,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                  onPressed: () {
                                    // TODO: Open settings
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Status Bar
                Container(
                  padding: const EdgeInsets.all(16),
                  color: AppTheme.surfaceColor,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: state.isTracking
                                  ? AppTheme.successColor
                                  : AppTheme.errorColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            state.isTracking ? 'نشط' : 'غير نشط',
                            style: AppTheme.bodyMedium.copyWith(
                              color: state.isTracking
                                  ? AppTheme.successColor
                                  : AppTheme.errorColor,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'عدد الحركات: ${state.movementCount}',
                        style: AppTheme.bodyMedium,
                      ),
                    ],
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
