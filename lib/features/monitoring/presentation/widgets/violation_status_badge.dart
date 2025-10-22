import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ViolationStatusBadge extends StatelessWidget {
  final String status;

  const ViolationStatusBadge({
    Key? key,
    required this.status,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'قيد المراجعة':
        return AppTheme.warningColor;
      case 'in_progress':
      case 'جاري المعالجة':
        return AppTheme.primaryColor;
      case 'resolved':
      case 'تم المعالجة':
        return AppTheme.successColor;
      case 'rejected':
      case 'مرفوض':
        return AppTheme.errorColor;
      default:
        return AppTheme.disabledColor;
    }
  }

  String _getArabicStatus() {
    switch (status.toLowerCase()) {
      case 'pending':
        return 'قيد المراجعة';
      case 'in_progress':
        return 'جاري المعالجة';
      case 'resolved':
        return 'تم المعالجة';
      case 'rejected':
        return 'مرفوض';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _getArabicStatus(),
            style: AppTheme.bodyMedium.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
} 