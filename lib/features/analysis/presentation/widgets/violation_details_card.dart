import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../domain/enums/violation_status.dart';

class ViolationDetailsCard extends StatelessWidget {
  final String title;
  final String location;
  final String time;
  final ViolationStatus status;
  final String details;
  final VoidCallback? onTap;

  const ViolationDetailsCard({
    Key? key,
    required this.title,
    required this.location,
    required this.time,
    required this.status,
    required this.details,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getStatusText(),
                      style: TextStyle(
                        color: _getStatusColor(),
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 16,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      location,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                details,
                style: const TextStyle(
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case ViolationStatus.new_:
        return AppColors.error;
      case ViolationStatus.inProgress:
        return AppColors.warning;
      case ViolationStatus.resolved:
        return AppColors.success;
      default:
        return AppColors.error;
    }
  }

  String _getStatusText() {
    switch (status) {
      case ViolationStatus.new_:
        return 'جديدة';
      case ViolationStatus.inProgress:
        return 'قيد المعالجة';
      case ViolationStatus.resolved:
        return 'تم المعالجة';
      default:
        return 'جديدة';
    }
  }
} 