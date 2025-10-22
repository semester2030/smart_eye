import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import '../../data/models/staff_model.dart';
import 'package:intl/intl.dart';

class AttendanceTrackingPage extends StatefulWidget {
  final StaffModel staff;

  const AttendanceTrackingPage({Key? key, required this.staff}) : super(key: key);

  @override
  State<AttendanceTrackingPage> createState() => _AttendanceTrackingPageState();
}

class _AttendanceTrackingPageState extends State<AttendanceTrackingPage> {
  final List<AttendanceRecord> _attendanceRecords = [
    AttendanceRecord(
      date: DateTime.now().subtract(const Duration(days: 1)),
      checkIn: '8:00 AM',
      checkOut: '4:00 PM',
      status: AttendanceStatus.present,
    ),
    AttendanceRecord(
      date: DateTime.now().subtract(const Duration(days: 2)),
      checkIn: '8:15 AM',
      checkOut: '4:30 PM',
      status: AttendanceStatus.late,
    ),
    // Add more sample records as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'سجل الحضور - ${widget.staff.name}',
          style: AppTextStyles.appBarTitle,
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Column(
        children: [
          _buildAttendanceOverview(),
          const Divider(),
          _buildAttendanceList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddAttendanceDialog(context);
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildAttendanceOverview() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard(
                'الحضور',
                '85%',
                Icons.check_circle,
                AppColors.success,
              ),
              _buildStatCard(
                'التأخير',
                '10%',
                Icons.warning,
                AppColors.warning,
              ),
              _buildStatCard(
                'الغياب',
                '5%',
                Icons.cancel,
                AppColors.error,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: AppTextStyles.titleSmallStyle,
            ),
            Text(
              value,
              style: AppTextStyles.titleLargeStyle.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttendanceList() {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _attendanceRecords.length,
        itemBuilder: (context, index) {
          final record = _attendanceRecords[index];
          return _buildAttendanceCard(record);
        },
      ),
    );
  }

  Widget _buildAttendanceCard(AttendanceRecord record) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: record.status.color.withOpacity(0.1),
          child: Icon(record.status.icon, color: record.status.color),
        ),
        title: Text(
          DateFormat('dd/MM/yyyy').format(record.date),
          style: AppTextStyles.titleMediumStyle,
        ),
        subtitle: Text(
          'الدخول: ${record.checkIn} - الخروج: ${record.checkOut}',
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
          onSelected: (value) {
            // TODO: Handle attendance record actions
          },
        ),
      ),
    );
  }

  void _showAddAttendanceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة سجل حضور'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'التاريخ',
                icon: Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'وقت الحضور',
                icon: Icon(Icons.access_time),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'وقت الانصراف',
                icon: Icon(Icons.access_time),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Save new attendance record
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}

class AttendanceRecord {
  final DateTime date;
  final String checkIn;
  final String checkOut;
  final AttendanceStatus status;

  AttendanceRecord({
    required this.date,
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}

enum AttendanceStatus {
  present(Icons.check_circle, AppColors.success),
  late(Icons.warning, AppColors.warning),
  absent(Icons.cancel, AppColors.error);

  final IconData icon;
  final Color color;

  const AttendanceStatus(this.icon, this.color);
} 