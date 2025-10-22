import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/camera_bloc.dart';
import '../bloc/camera_event.dart';
import '../bloc/camera_state.dart';

class CameraSchedulePage extends StatefulWidget {
  const CameraSchedulePage({Key? key}) : super(key: key);

  @override
  State<CameraSchedulePage> createState() => _CameraSchedulePageState();
}

class _CameraSchedulePageState extends State<CameraSchedulePage> {
  @override
  void initState() {
    super.initState();
    context.read<CameraBloc>().add(LoadCameraScheduleEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'جدول الكاميرات',
          style: AppTheme.heading2,
        ),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Add new schedule
            },
          ),
        ],
      ),
      body: BlocBuilder<CameraBloc, CameraState>(
        builder: (context, state) {
          if (state is CameraLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is CameraError) {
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
                    state.error,
                    style: AppTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CameraBloc>().add(LoadCameraScheduleEvent());
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is CameraScheduleLoaded) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  elevation: AppTheme.cardTheme.elevation,
                  shape: AppTheme.cardTheme.shape,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'جدول التسجيل',
                          style: AppTheme.heading3,
                        ),
                        const SizedBox(height: 16),
                        if (state.schedules.isEmpty)
                          Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.schedule,
                                  size: 48,
                                  color: AppTheme.disabledColor,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'لا توجد جداول',
                                  style: AppTheme.bodyLarge,
                                ),
                              ],
                            ),
                          )
                        else
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: state.schedules.length,
                            itemBuilder: (context, index) {
                              final schedule = state.schedules[index];
                              return Card(
                                elevation: AppTheme.cardTheme.elevation,
                                shape: AppTheme.cardTheme.shape,
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: Icon(
                                    Icons.schedule,
                                    color: AppTheme.primaryColor,
                                  ),
                                  title: Text(
                                    schedule.name,
                                    style: AppTheme.bodyMedium,
                                  ),
                                  subtitle: Text(
                                    '${schedule.startTime} - ${schedule.endTime}',
                                    style: AppTheme.bodySmall,
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit),
                                        onPressed: () {
                                          // TODO: Edit schedule
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete),
                                        onPressed: () {
                                          // TODO: Delete schedule
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new schedule
        },
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add),
      ),
    );
  }
} 
