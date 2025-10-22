import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/violation_bloc.dart';
import '../bloc/violation_event.dart';
import '../bloc/violation_state.dart';
import '../widgets/violation_card.dart';
import 'violation_details_page.dart';

class ActiveViolationsPage extends StatefulWidget {
  const ActiveViolationsPage({Key? key}) : super(key: key);

  @override
  State<ActiveViolationsPage> createState() => _ActiveViolationsPageState();
}

class _ActiveViolationsPageState extends State<ActiveViolationsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ViolationBloc>().add(GetActiveViolationsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المخالفات النشطة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ViolationBloc>().add(GetActiveViolationsEvent());
            },
          ),
        ],
      ),
      body: BlocBuilder<ViolationBloc, ViolationState>(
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
                      context.read<ViolationBloc>().add(GetActiveViolationsEvent());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          if (state is ActiveViolationsLoaded) {
            if (state.violations.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 48,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'لا توجد مخالفات نشطة',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ViolationBloc>().add(GetActiveViolationsEvent());
              },
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: state.violations.length,
                itemBuilder: (context, index) {
                  final violation = state.violations[index];
                  return ViolationCard(
                    violation: violation,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViolationDetailsPage(
                            violationId: violation.id,
                          ),
                        ),
                      );
                    },
                    onMarkAsInactive: () {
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
                                  MarkViolationAsInactiveEvent(violation.id),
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
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
} 