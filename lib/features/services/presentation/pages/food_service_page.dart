import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../bloc/food_monitoring_bloc.dart';
import '../../domain/services/food_monitoring_service.dart';

class FoodServicePage extends StatelessWidget {
  const FoodServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FoodMonitoringBloc(
        FoodMonitoringService(),
      )..add(LoadFoodMonitoringEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'خدمة الطعام',
            style: AppTextStyles.headlineMediumStyle.copyWith(
              color: AppColors.white,
            ),
          ),
          backgroundColor: AppColors.primary,
        ),
        body: BlocBuilder<FoodMonitoringBloc, FoodMonitoringState>(
          builder: (context, state) {
            if (state is FoodMonitoringLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is FoodMonitoringError) {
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
                        context.read<FoodMonitoringBloc>().add(LoadFoodMonitoringEvent());
                      },
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }
            if (state is FoodMonitoringLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.results.length,
                itemBuilder: (context, index) {
                  final result = state.results[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text('مؤشرات مراقبة الخدمة رقم ${index + 1}', style: AppTextStyles.titleMediumStyle),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('الجودة: ${result.qualityScore.toStringAsFixed(1)}%', style: AppTextStyles.bodySmallStyle),
                          Text('الخدمة: ${result.serviceScore.toStringAsFixed(1)}%', style: AppTextStyles.bodySmallStyle),
                          Text('النظافة: ${result.hygieneScore.toStringAsFixed(1)}%', style: AppTextStyles.bodySmallStyle),
                          Text('الأداء: ${result.performanceScore.toStringAsFixed(1)}%', style: AppTextStyles.bodySmallStyle),
                          const SizedBox(height: 4),
                          Text('المخالفات:', style: AppTextStyles.bodySmallStyle),
                          ...result.violations.map((v) => Text('- $v', style: AppTextStyles.bodySmallStyle.copyWith(color: v.contains('لا يوجد') ? AppColors.success : AppColors.error))),
                        ],
                      ),
                      trailing: Icon(
                        result.violations.isEmpty || (result.violations.length == 1 && result.violations.first.contains('لا يوجد'))
                          ? Icons.check_circle
                          : Icons.error,
                        color: result.violations.isEmpty || (result.violations.length == 1 && result.violations.first.contains('لا يوجد'))
                          ? AppColors.success
                          : AppColors.error,
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
} 