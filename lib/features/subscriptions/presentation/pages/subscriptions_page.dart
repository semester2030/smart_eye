import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import '../bloc/subscription_bloc.dart';
import 'payment_page.dart';
import 'transaction_history_page.dart';
import 'package:smart_eye/injection_container.dart' as di;
import 'package:smart_eye/features/subscriptions/domain/usecases/get_transaction_history_usecase.dart';
import 'package:smart_eye/features/subscriptions/domain/usecases/process_payment_usecase.dart';

class SubscriptionsPage extends StatelessWidget {
  const SubscriptionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SubscriptionBloc(
        getHistory: di.sl<GetTransactionHistoryUseCase>(),
        processPayment: di.sl<ProcessPaymentUseCase>(),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text('الاشتراكات', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.payment, color: AppColors.white),
                label: Text('دفع الاشتراك', style: AppTextStyles.titleMediumStyle.copyWith(color: AppColors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PaymentPage()),
                  );
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.history, color: AppColors.white),
                label: Text('سجل المعاملات', style: AppTextStyles.titleMediumStyle.copyWith(color: AppColors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.info,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TransactionHistoryPage()),
                  );
                },
              ),
            ],
          ),
        ),
        backgroundColor: AppColors.background,
      ),
    );
  }
} 