import 'package:flutter/material.dart';
import 'package:smart_eye/core/styles/colors/app_colors.dart';
import 'package:smart_eye/core/styles/typography/app_text_styles.dart';
import '../../data/models/staff_model.dart';
import 'package:table_calendar/table_calendar.dart';

class ScheduleManagementPage extends StatefulWidget {
  final StaffModel staff;

  const ScheduleManagementPage({Key? key, required this.staff}) : super(key: key);

  @override
  State<ScheduleManagementPage> createState() => _ScheduleManagementPageState();
}

class _ScheduleManagementPageState extends State<ScheduleManagementPage> {
  late DateTime _selectedDay;
  late DateTime _focusedDay;
  late Map<DateTime, List<dynamic>> _events;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _focusedDay = DateTime.now();
    _events = {};
    // TODO: Load events from staff schedule
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'جدول العمل - ${widget.staff.name}',
          style: AppTextStyles.appBarTitle,
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Column(
        children: [
          _buildCalendar(),
          const Divider(),
          _buildScheduleDetails(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddScheduleDialog(context);
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCalendar() {
    return TableCalendar(
      firstDay: DateTime.utc(2024, 1, 1),
      lastDay: DateTime.utc(2024, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      calendarFormat: CalendarFormat.month,
      eventLoader: (day) => _events[day] ?? [],
      startingDayOfWeek: StartingDayOfWeek.sunday,
      calendarStyle: CalendarStyle(
        selectedDecoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        todayDecoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        markerDecoration: BoxDecoration(
          color: AppColors.secondary,
          shape: BoxShape.circle,
        ),
      ),
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
      },
    );
  }

  Widget _buildScheduleDetails() {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تفاصيل الجدول',
              style: AppTextStyles.titleLargeStyle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _buildScheduleCard(
              'الدوام الصباحي',
              '8:00 ص - 4:00 م',
              Icons.wb_sunny,
              AppColors.warning,
            ),
            _buildScheduleCard(
              'استراحة الغداء',
              '12:00 م - 1:00 م',
              Icons.restaurant,
              AppColors.info,
            ),
            _buildScheduleCard(
              'اجتماع فريق العمل',
              '2:00 م - 3:00 م',
              Icons.groups,
              AppColors.success,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleCard(
    String title,
    String time,
    IconData icon,
    Color color,
  ) {
    return Card(
      color: AppColors.surface,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: AppTextStyles.titleMediumStyle,
        ),
        subtitle: Text(
          time,
          style: AppTextStyles.bodySmallStyle.copyWith(
            color: AppColors.textSecondary,
          ),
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
            // TODO: Handle schedule item actions
          },
        ),
      ),
    );
  }

  void _showAddScheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة موعد جديد'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'العنوان',
                icon: Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'الوقت',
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
              // TODO: Save new schedule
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
