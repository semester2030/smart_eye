import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/violation_entity.dart';

class ViolationCard extends StatelessWidget {
  final ViolationEntity violation;
  final VoidCallback onTap;
  final VoidCallback onMarkAsInactive;

  const ViolationCard({
    Key? key,
    required this.violation,
    required this.onTap,
    required this.onMarkAsInactive,
  }) : super(key: key);

  Color _getSeverityColor() {
    switch (violation.severity.toLowerCase()) {
      case 'high':
        return AppTheme.errorColor.withOpacity(0.1);
      case 'medium':
        return AppTheme.warningColor.withOpacity(0.1);
      case 'low':
        return AppTheme.successColor.withOpacity(0.1);
      default:
        return AppTheme.disabledColor.withOpacity(0.1);
    }
  }

  IconData _getViolationTypeIcon() {
    switch (violation.type.toLowerCase()) {
      case 'hygiene':
        return Icons.cleaning_services;
      case 'safety':
        return Icons.warning;
      case 'service':
        return Icons.room_service;
      default:
        return Icons.error_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppTheme.cardTheme.elevation,
      margin: AppTheme.cardTheme.margin,
      shape: AppTheme.cardTheme.shape,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _getSeverityColor(),
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getSeverityColor(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getViolationTypeIcon(),
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          violation.type,
                          style: AppTheme.heading3.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          violation.description,
                          style: AppTheme.bodyMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, 
                        size: 16,
                        color: AppTheme.textSecondaryColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        violation.location,
                        style: AppTheme.bodySmall,
                      ),
                    ],
                  ),
                  Text(
                    DateFormat('dd/MM/yyyy HH:mm').format(violation.timestamp),
                    style: AppTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Chip(
                    label: Text(violation.severity),
                    backgroundColor: _getSeverityColor(),
                    labelStyle: TextStyle(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: onMarkAsInactive,
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('إغلاق المخالفة'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
} 