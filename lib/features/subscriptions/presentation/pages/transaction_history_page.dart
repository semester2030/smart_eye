import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import '../bloc/subscription_bloc.dart';
import '../../domain/entities/transaction_entity.dart';

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: BlocProvider.of<SubscriptionBloc>(context)..add(LoadTransactionHistory()),
      child: Scaffold(
        appBar: AppBar(
          title: Text('سجل المعاملات', style: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark)),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
        ),
        body: BlocBuilder<SubscriptionBloc, SubscriptionState>(
          builder: (context, state) {
            if (state is SubscriptionLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is SubscriptionError) {
              return Center(
                child: Text('حدث خطأ: ${state.message}', style: AppTextStyles.bodyLargeStyle.copyWith(color: AppColors.error)),
              );
            }
            if (state is SubscriptionLoaded) {
              if (state.transactions.isEmpty) {
                return Center(child: Text('لا توجد معاملات بعد.', style: AppTextStyles.bodyLargeStyle));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.transactions.length,
                itemBuilder: (context, index) {
                  final tx = state.transactions[index];
                  return _TransactionCard(transaction: tx);
                },
              );
            }
            return const SizedBox();
          },
        ),
        backgroundColor: AppColors.background,
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final TransactionEntity transaction;
  const _TransactionCard({required this.transaction});

  Color _statusColor(String status) {
    switch (status) {
      case 'ناجحة':
        return AppColors.success;
      case 'مرفوضة':
        return AppColors.error;
      default:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(transaction.description, style: AppTextStyles.titleMediumStyle),
                Text(transaction.amount.toStringAsFixed(2) + ' ر.س', style: AppTextStyles.bodyLargeStyle.copyWith(color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_formatDate(transaction.date), style: AppTextStyles.labelSmallStyle.copyWith(color: AppColors.textHint)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _statusColor(transaction.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(transaction.status, style: AppTextStyles.labelMediumStyle.copyWith(color: _statusColor(transaction.status))),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays > 0) return 'منذ ${diff.inDays} يوم';
    if (diff.inHours > 0) return 'منذ ${diff.inHours} ساعة';
    if (diff.inMinutes > 0) return 'منذ ${diff.inMinutes} دقيقة';
    return 'الآن';
  }
}
