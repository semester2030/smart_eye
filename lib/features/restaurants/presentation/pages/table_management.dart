import 'package:flutter/material.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../domain/entities/table.dart';

class TableManagement extends StatelessWidget {
  final String branchId;

  const TableManagement({
    Key? key,
    required this.branchId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // بيانات تجريبية للطاولات
    final List<RestaurantTable> demoTables = [
      RestaurantTable(
        id: 'table-1',
        branchId: branchId,
        number: 1,
        capacity: 4,
        isOccupied: true,
        status: TableStatus.occupied,
        lastOccupiedAt: DateTime.now().subtract(const Duration(hours: 1)),
        currentOrderId: 'order-123',
        waiterAssigned: 'محمد',
        location: const TableLocation(
          zone: 'داخلي',
          section: 'A',
          floorNumber: 1,
        ),
        type: TableType.family,
        isActive: true,
        qrCode: 'table-1-qr',
      ),
      RestaurantTable(
        id: 'table-2',
        branchId: branchId,
        number: 2,
        capacity: 6,
        isOccupied: false,
        status: TableStatus.available,
        lastOccupiedAt: DateTime.now().subtract(const Duration(hours: 3)),
        waiterAssigned: 'أحمد',
        location: const TableLocation(
          zone: 'خارجي',
          section: 'B',
          floorNumber: 1,
        ),
        type: TableType.outdoor,
        isActive: true,
        qrCode: 'table-2-qr',
      ),
      RestaurantTable(
        id: 'table-3',
        branchId: branchId,
        number: 3,
        capacity: 8,
        isOccupied: true,
        status: TableStatus.reserved,
        lastOccupiedAt: DateTime.now().subtract(const Duration(minutes: 30)),
        currentOrderId: 'order-124',
        waiterAssigned: 'علي',
        location: const TableLocation(
          zone: 'داخلي',
          section: 'A',
          floorNumber: 1,
        ),
        type: TableType.vip,
        isActive: true,
        qrCode: 'table-3-qr',
      ),
      RestaurantTable(
        id: 'table-4',
        branchId: branchId,
        number: 4,
        capacity: 2,
        isOccupied: false,
        status: TableStatus.cleaning,
        lastOccupiedAt: DateTime.now().subtract(const Duration(minutes: 15)),
        waiterAssigned: 'حسن',
        location: const TableLocation(
          zone: 'داخلي',
          section: 'C',
          floorNumber: 1,
        ),
        type: TableType.regular,
        isActive: true,
        qrCode: 'table-4-qr',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إدارة الطاولات',
          style: AppTextStyles.headlineMediumStyle.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: demoTables.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(
                'طاولة ${demoTables[index].number}',
                style: AppTextStyles.titleMediumStyle,
              ),
              subtitle: Text(
                'الحالة: ${_getStatusText(demoTables[index].status)}',
                style: AppTextStyles.bodyMediumStyle.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Tooltip(
                    message: 'هذه الطاولة تحت المراقبة الذكية بالكاميرا',
                    child: Icon(Icons.videocam, color: AppColors.primary, size: 22),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _showTableDetailsDialog(context, demoTables[index]),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _showDeleteTableDialog(context, demoTables[index]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTableDialog(context),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTypeChip(TableType type) {
    String label;
    Color color;

    switch (type) {
      case TableType.vip:
        label = 'VIP';
        color = AppColors.warning;
        break;
      case TableType.family:
        label = 'عائلية';
        color = AppColors.success;
        break;
      case TableType.outdoor:
        label = 'خارجية';
        color = AppColors.info;
        break;
      case TableType.private:
        label = 'خاصة';
        color = AppColors.error;
        break;
      default:
        label = 'عادية';
        color = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmallStyle.copyWith(color: color),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textSecondary),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodySmallStyle.copyWith(
                color: AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText(TableStatus status) {
    switch (status) {
      case TableStatus.available:
        return 'متاحة';
      case TableStatus.occupied:
        return 'مشغولة';
      case TableStatus.reserved:
        return 'محجوزة';
      case TableStatus.cleaning:
        return 'قيد التنظيف';
      case TableStatus.maintenance:
        return 'صيانة';
      case TableStatus.inactive:
        return 'غير نشطة';
    }
  }

  String _getTypeText(TableType type) {
    switch (type) {
      case TableType.regular:
        return 'عادية';
      case TableType.vip:
        return 'VIP';
      case TableType.family:
        return 'عائلية';
      case TableType.outdoor:
        return 'خارجية';
      case TableType.private:
        return 'خاصة';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.year}/${dateTime.month}/${dateTime.day} ${dateTime.hour}:${dateTime.minute}';
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            label,
            style: AppTextStyles.titleSmallStyle,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyMediumStyle.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTableDetailsDialog(BuildContext context, RestaurantTable table) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'تفاصيل الطاولة ${table.number}',
          style: AppTextStyles.titleLargeStyle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('رقم الطاولة:', '${table.number}'),
            _buildDetailRow('السعة:', '${table.capacity} أشخاص'),
            _buildDetailRow('الحالة:', _getStatusText(table.status)),
            _buildDetailRow('نوع الطاولة:', _getTypeText(table.type)),
            _buildDetailRow('الموقع:', '${table.location.zone} - قسم ${table.location.section} - طابق ${table.location.floorNumber}'),
            _buildDetailRow('المنادي المسؤول:', table.waiterAssigned ?? 'غير محدد'),
            if (table.lastOccupiedAt != null)
              _buildDetailRow('آخر استخدام:', _formatDateTime(table.lastOccupiedAt!)),
            if (table.currentOrderId != null)
              _buildDetailRow('رقم الطلب الحالي:', table.currentOrderId!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showAddTableDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'إضافة طاولة جديدة',
          style: AppTextStyles.titleLargeStyle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'رقم الطاولة',
                prefixIcon: Icon(Icons.tag),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'السعة',
                prefixIcon: Icon(Icons.people),
              ),
              keyboardType: TextInputType.number,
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
              // تنفيذ إضافة الطاولة
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  void _showDeleteTableDialog(BuildContext context, RestaurantTable table) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'حذف الطاولة',
          style: AppTextStyles.titleLargeStyle,
        ),
        content: Text(
          'هل أنت متأكد من حذف الطاولة ${table.number}؟',
          style: AppTextStyles.bodyLargeStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // تنفيذ حذف الطاولة
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
} 
