import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/monitoring_bloc.dart';
import '../bloc/monitoring_event.dart';
import '../bloc/monitoring_state.dart';

class QueueAnalysisPage extends StatefulWidget {
  const QueueAnalysisPage({Key? key}) : super(key: key);

  @override
  State<QueueAnalysisPage> createState() => _QueueAnalysisPageState();
}

class _QueueAnalysisPageState extends State<QueueAnalysisPage> {
  @override
  void initState() {
    super.initState();
    context.read<MonitoringBloc>().add(StartQueueAnalysisEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'تحليل الطوابير',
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
                      context.read<MonitoringBloc>().add(StartQueueAnalysisEvent());
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is QueueAnalysis) {
            return Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      // Camera Preview with Queue Overlay
                      Container(
                        color: Colors.black,
                        child: Center(
                          child: state.isAnalyzing
                              ? const Icon(
                                  Icons.people,
                                  color: Colors.white,
                                  size: 48,
                                )
                              : const Icon(
                                  Icons.people_outline,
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
                                    state.isAnalyzing
                                        ? Icons.pause_circle
                                        : Icons.play_circle,
                                    color: AppTheme.primaryColor,
                                    size: 32,
                                  ),
                                  onPressed: () {
                                    if (state.isAnalyzing) {
                                      context
                                          .read<MonitoringBloc>()
                                          .add(PauseQueueAnalysisEvent());
                                    } else {
                                      context
                                          .read<MonitoringBloc>()
                                          .add(ResumeQueueAnalysisEvent());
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
                              color: state.isAnalyzing
                                  ? AppTheme.successColor
                                  : AppTheme.errorColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            state.isAnalyzing ? 'نشط' : 'غير نشط',
                            style: AppTheme.bodyMedium.copyWith(
                              color: state.isAnalyzing
                                  ? AppTheme.successColor
                                  : AppTheme.errorColor,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'عدد الأشخاص: ${state.personCount}',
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
