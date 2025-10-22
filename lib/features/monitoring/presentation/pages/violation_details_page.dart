import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/violation_bloc.dart';
import '../bloc/violation_event.dart';
import '../bloc/violation_state.dart';
import '../widgets/violation_image_viewer.dart';
import '../widgets/violation_status_badge.dart';

class ViolationDetailsPage extends StatefulWidget {
  final String violationId;

  const ViolationDetailsPage({
    Key? key,
    required this.violationId,
  }) : super(key: key);

  @override
  State<ViolationDetailsPage> createState() => _ViolationDetailsPageState();
}

class _ViolationDetailsPageState extends State<ViolationDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ViolationBloc>().add(GetViolationByIdEvent(widget.violationId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل المخالفة'),
      ),
      body: BlocConsumer<ViolationBloc, ViolationState>(
        listener: (context, state) {
          if (state is ViolationOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم إغلاق المخالفة بنجاح'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          if (state is ViolationLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is ViolationError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      context
                          .read<ViolationBloc>()
                          .add(GetViolationByIdEvent(widget.violationId));
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is SingleViolationLoaded) {
            final violation = state.violation;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // صورة المخالفة
                  if (violation.imageUrl != null)
                    ViolationImageViewer(
                      imageUrl: violation.imageUrl!,
                      height: 250,
                      enableZoom: true,
                    ),
                  const SizedBox(height: 24),

                  // حالة المخالفة
                  Row(
                    children: [
                      ViolationStatusBadge(status: violation.status),
                      const Spacer(),
                      Text(
                        DateFormat('dd/MM/yyyy HH:mm').format(violation.timestamp),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // معلومات المخالفة
                  _buildInfoSection(
                    context: context,
                    title: 'معلومات المخالفة',
                    children: [
                      _buildInfoRow(
                        context: context,
                        title: 'النوع',
                        value: violation.type,
                      ),
                      _buildInfoRow(
                        context: context,
                        title: 'الوصف',
                        value: violation.description,
                      ),
                      _buildInfoRow(
                        context: context,
                        title: 'الموقع',
                        value: violation.location,
                      ),
                      _buildInfoRow(
                        context: context,
                        title: 'مستوى الخطورة',
                        value: violation.severity,
                        valueColor: _getSeverityColor(violation.severity),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // معلومات إضافية
                  if (violation.reportedBy != null)
                    _buildInfoSection(
                      context: context,
                      title: 'معلومات إضافية',
                      children: [
                        _buildInfoRow(
                          context: context,
                          title: 'تم الرصد بواسطة',
                          value: violation.reportedBy!,
                        ),
                      ],
                    ),
                  const SizedBox(height: 32),

                  // زر إغلاق المخالفة
                  if (violation.isActive)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('تأكيد'),
                              content: const Text(
                                'هل أنت متأكد من إغلاق هذه المخالفة؟',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('إلغاء'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    context.read<ViolationBloc>().add(
                                          MarkViolationAsInactiveEvent(
                                            violation.id,
                                          ),
                                        );
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.red,
                                  ),
                                  child: const Text('تأكيد'),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('إغلاق المخالفة'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.yellow.shade700;
      default:
        return Colors.grey;
    }
  }

  Widget _buildInfoSection({
    required BuildContext context,
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Theme.of(context).dividerColor,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: children,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required BuildContext context,
    required String title,
    required String value,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: valueColor,
                    fontWeight: valueColor != null ? FontWeight.bold : null,
                  ),
            ),
          ),
        ],
      ),
    );
  }
} 