import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../data/models/staff_model.dart';
import '../bloc/staff_bloc.dart';
import '../bloc/staff_event.dart';
import '../bloc/staff_state.dart';
import 'performance_tracking.dart';
import 'schedule_management.dart';
import 'staff_form.dart';
import '../../../../injection_container.dart';

class StaffManagementPage extends StatefulWidget {
  const StaffManagementPage({Key? key}) : super(key: key);

  @override
  State<StaffManagementPage> createState() => _StaffManagementPageState();
}

class _StaffManagementPageState extends State<StaffManagementPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<StaffBloc>().add(LoadStaffList());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إدارة الموظفين',
          style: AppTextStyles.appBarTitle,
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: SafeArea(
        child: BlocConsumer<StaffBloc, StaffState>(
          listener: (context, state) {
            if (state is StaffError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state is StaffLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            
            if (state is StaffListLoaded) {
              if (state.staffList.isEmpty) {
                return Center(
                  child: Text(
                    'لا يوجد موظفين حالياً',
                    style: AppTextStyles.bodyLargeStyle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                );
              }
              
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildQuickActionsCard(state.staffList),
                      const SizedBox(height: 20),
                      _buildStaffList(state.staffList),
                    ],
                  ),
                ),
              );
            }
            
            return const Center(
              child: Text('لا توجد بيانات'),
            );
          },
        ),
      ),
    );
  }

  Widget _buildQuickActionsCard(List<StaffModel> staffList) {
    return Card(
      color: AppColors.surface,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الإجراءات السريعة',
              style: AppTextStyles.titleLargeStyle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildQuickActionButton(
                    icon: Icons.person_add,
                    label: 'إضافة موظف',
                    color: AppColors.primary,
                    onTap: () {
                      _showAddStaffDialog(context);
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildQuickActionButton(
                    icon: Icons.assessment,
                    label: 'تقييم الأداء',
                    color: AppColors.info,
                    onTap: () {
                      if (staffList.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('لا يوجد موظفين لتقييم أدائهم'),
                          ),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PerformanceTrackingPage(
                            staff: staffList.first,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildQuickActionButton(
                    icon: Icons.calendar_today,
                    label: 'الجداول',
                    color: AppColors.success,
                    onTap: () {
                      if (staffList.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('لا يوجد موظفين لعرض جداولهم'),
                          ),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ScheduleManagementPage(
                            staff: staffList.first,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddStaffDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'إضافة موظف جديد',
          style: AppTextStyles.titleLargeStyle,
          textAlign: TextAlign.right,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StaffFormPage(isEditing: false),
                  ),
                );
              },
              child: Text(
                'إضافة موظف جديد',
                style: AppTextStyles.buttonTextStyle,
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'إلغاء',
                style: AppTextStyles.buttonTextStyle.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleMenuItemSelection(String value, StaffModel staff) {
    switch (value) {
      case 'edit':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StaffFormPage(
              isEditing: true,
              staff: staff,
            ),
          ),
        );
        break;
      case 'performance':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PerformanceTrackingPage(
              staff: staff,
            ),
          ),
        );
        break;
      case 'schedule':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ScheduleManagementPage(
              staff: staff,
            ),
          ),
        );
        break;
      case 'delete':
        _showDeleteConfirmationDialog(staff);
        break;
    }
  }

  void _showDeleteConfirmationDialog(StaffModel staff) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'تأكيد الحذف',
          style: AppTextStyles.titleLargeStyle,
          textAlign: TextAlign.right,
        ),
        content: Text(
          'هل أنت متأكد من حذف الموظف ${staff.name}؟',
          style: AppTextStyles.bodyLargeStyle,
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'إلغاء',
              style: AppTextStyles.buttonTextStyle.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            onPressed: () {
              context.read<StaffBloc>().add(DeleteStaff(staff.id));
              Navigator.pop(context);
            },
            child: Text(
              'حذف',
              style: AppTextStyles.buttonTextStyle.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStaffList(List<StaffModel> staffList) {
    return Card(
      color: AppColors.surface,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'قائمة الموظفين',
                  style: AppTextStyles.titleLargeStyle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {
                    // TODO: Show filter dialog
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: staffList.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final staff = staffList[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: Text(
                      staff.name[0],
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ),
                  title: Text(
                    staff.name,
                    style: AppTextStyles.titleMediumStyle,
                  ),
                  subtitle: Text(
                    '${staff.position} - ${staff.department}',
                    style: AppTextStyles.bodySmallStyle,
                  ),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Text('تعديل'),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('حذف'),
                      ),
                    ],
                    onSelected: (value) => _handleMenuItemSelection(value, staff),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              radius: 24,
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: AppTextStyles.labelMediumStyle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 
