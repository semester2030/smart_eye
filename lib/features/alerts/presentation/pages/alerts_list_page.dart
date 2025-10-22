import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/smart_eye_logo.dart';
import '../../domain/entities/alert_entity.dart';

/// Alerts List Page
/// صفحة قائمة التنبيهات
class AlertsListPage extends StatefulWidget {
  final String? restaurantId;
  final String? branchId;

  const AlertsListPage({
    super.key,
    this.restaurantId,
    this.branchId,
  });

  @override
  State<AlertsListPage> createState() => _AlertsListPageState();
}

class _AlertsListPageState extends State<AlertsListPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Filter state
  AlertType? _selectedType;
  AlertSeverity? _selectedSeverity;
  bool _showOnlyUnread = false;

  // Dummy alerts data
  final List<AlertEntity> _dummyAlerts = [
    AlertEntity(
      id: '1',
      cameraId: 'camera_1',
      cameraName: 'كاميرا المطبخ',
      restaurantId: 'rest_1',
      branchId: 'branch_1',
      type: AlertType.ppeMissing,
      severity: AlertSeverity.high,
      message: 'معدات وقاية مفقودة',
      description: 'تم اكتشاف عامل بدون قفازات لمدة 15 ثانية',
      snapshotUrl: null,
      isBlurred: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isRead: false,
      isHandled: false,
    ),
    AlertEntity(
      id: '2',
      cameraId: 'camera_2',
      cameraName: 'كاميرا صالة الطعام',
      restaurantId: 'rest_1',
      branchId: 'branch_1',
      type: AlertType.queueThreshold,
      severity: AlertSeverity.medium,
      message: 'طابور طويل',
      description: '8 أشخاص في الطابور لمدة 90 ثانية',
      snapshotUrl: null,
      isBlurred: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
      isRead: true,
      isHandled: false,
    ),
    AlertEntity(
      id: '3',
      cameraId: 'camera_1',
      cameraName: 'كاميرا المطبخ',
      restaurantId: 'rest_1',
      branchId: 'branch_1',
      type: AlertType.hygiene,
      severity: AlertSeverity.critical,
      message: 'مخالفة نظافة خطيرة',
      description: 'تم اكتشاف طعام على الأرض لفترة طويلة',
      snapshotUrl: null,
      isBlurred: true,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      isRead: true,
      isHandled: true,
      handledBy: 'أحمد محمد',
      handledAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<AlertEntity> get _filteredAlerts {
    return _dummyAlerts.where((alert) {
      if (_selectedType != null && alert.type != _selectedType) return false;
      if (_selectedSeverity != null && alert.severity != _selectedSeverity) {
        return false;
      }
      if (_showOnlyUnread && alert.isRead) return false;
      return true;
    }).toList();
  }

  int get _unreadCount => _dummyAlerts.where((a) => !a.isRead).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SmartEyeLogoAppBar(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('التنبيهات'),
                  Text(
                    'جميع التنبيهات النشطة',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('النشطة'),
                  if (_unreadCount > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _unreadCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Tab(text: 'المعالجة'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _showFilterDialog,
            icon: const Icon(Icons.filter_list),
            tooltip: 'تصفية',
          ),
          IconButton(
            onPressed: _markAllAsRead,
            icon: const Icon(Icons.done_all),
            tooltip: 'تحديد الكل كمقروء',
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAlertsList(false),
          _buildAlertsList(true),
        ],
      ),
    );
  }

  Widget _buildAlertsList(bool showHandled) {
    final alerts = _filteredAlerts
        .where((a) => a.isHandled == showHandled)
        .toList();

    if (alerts.isEmpty) {
      return _buildEmptyState(showHandled);
    }

    return RefreshIndicator(
      onRefresh: () async {
        // TODO: Reload alerts
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          return _buildAlertCard(alerts[index]);
        },
      ),
    );
  }

  Widget _buildAlertCard(AlertEntity alert) {
    final severityColor = _getSeverityColor(alert.severity);
    final typeIcon = _getTypeIcon(alert.type);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _showAlertDetails(alert),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border(
              right: BorderSide(
                color: severityColor,
                width: 4,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: severityColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        typeIcon,
                        color: severityColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  alert.message,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: alert.isRead
                                        ? Colors.grey.shade700
                                        : Colors.black,
                                  ),
                                ),
                              ),
                              if (!alert.isRead)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.videocam,
                                size: 12,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                alert.cameraName,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                Icons.access_time,
                                size: 12,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _formatTimestamp(alert.timestamp),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Description
                if (alert.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    alert.description!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],

                // Severity badge
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    _buildBadge(
                      _getSeverityLabel(alert.severity),
                      severityColor,
                    ),
                    _buildBadge(
                      _getTypeLabel(alert.type),
                      Colors.grey.shade600,
                    ),
                  ],
                ),

                // Handled info
                if (alert.isHandled) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green.shade700,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'تم المعالجة بواسطة ${alert.handledBy} • ${_formatTimestamp(alert.handledAt!)}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.green.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // Actions
                if (!alert.isHandled) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () => _markAsHandled(alert),
                        icon: const Icon(Icons.done, size: 16),
                        label: const Text('تم التعامل'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool showHandled) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            showHandled ? Icons.check_circle_outline : Icons.notifications_off,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            showHandled ? 'لا توجد تنبيهات معالجة' : 'لا توجد تنبيهات نشطة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            showHandled
                ? 'التنبيهات التي تم التعامل معها ستظهر هنا'
                : 'رائع! لا توجد مشاكل تتطلب اهتمامك',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تصفية التنبيهات'),
        content: StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('النوع:', style: TextStyle(fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('الكل'),
                    selected: _selectedType == null,
                    onSelected: (selected) {
                      setState(() => _selectedType = null);
                    },
                  ),
                  ...AlertType.values.map((type) {
                    return FilterChip(
                      label: Text(_getTypeLabel(type)),
                      selected: _selectedType == type,
                      onSelected: (selected) {
                        setState(() => _selectedType = selected ? type : null);
                      },
                    );
                  }),
                ],
              ),
              const SizedBox(height: 16),
              const Text('الخطورة:', style: TextStyle(fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('الكل'),
                    selected: _selectedSeverity == null,
                    onSelected: (selected) {
                      setState(() => _selectedSeverity = null);
                    },
                  ),
                  ...AlertSeverity.values.map((severity) {
                    return FilterChip(
                      label: Text(_getSeverityLabel(severity)),
                      selected: _selectedSeverity == severity,
                      onSelected: (selected) {
                        setState(() => _selectedSeverity = selected ? severity : null);
                      },
                    );
                  }),
                ],
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('غير المقروءة فقط'),
                value: _showOnlyUnread,
                onChanged: (value) {
                  setState(() => _showOnlyUnread = value ?? false);
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedType = null;
                _selectedSeverity = null;
                _showOnlyUnread = false;
              });
              Navigator.pop(context);
            },
            child: const Text('مسح'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text('تطبيق'),
          ),
        ],
      ),
    );
  }

  void _showAlertDetails(AlertEntity alert) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Handle bar
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Title
                  Text(
                    alert.message,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Details
                  _buildDetailRow('الكاميرا', alert.cameraName),
                  _buildDetailRow('الوقت', DateFormat('dd/MM/yyyy - HH:mm').format(alert.timestamp)),
                  _buildDetailRow('النوع', _getTypeLabel(alert.type)),
                  _buildDetailRow('الخطورة', _getSeverityLabel(alert.severity)),
                  
                  if (alert.description != null) ...[
                    const SizedBox(height: 16),
                    const Text(
                      'التفاصيل:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(alert.description!),
                  ],
                  
                  const SizedBox(height: 24),
                  
                  // Actions
                  if (!alert.isHandled) ...[
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _markAsHandled(alert);
                      },
                      icon: const Icon(Icons.done),
                      label: const Text('تم التعامل مع التنبيه'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
    
    // Mark as read
    if (!alert.isRead) {
      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {
          // TODO: Update in backend
        });
      });
    }
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  void _markAsHandled(AlertEntity alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد المعالجة'),
        content: const Text('هل تريد تحديد هذا التنبيه كمعالج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                // TODO: Update in backend
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 8),
                      Text('تم تحديد التنبيه كمعالج'),
                    ],
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  void _markAllAsRead() {
    setState(() {
      // TODO: Update all in backend
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم تحديد جميع التنبيهات كمقروءة'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Color _getSeverityColor(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.low:
        return Colors.blue;
      case AlertSeverity.medium:
        return Colors.orange;
      case AlertSeverity.high:
        return Colors.red;
      case AlertSeverity.critical:
        return Colors.red.shade900;
    }
  }

  IconData _getTypeIcon(AlertType type) {
    switch (type) {
      case AlertType.ppeMissing:
        return Icons.warning;
      case AlertType.queueThreshold:
        return Icons.people;
      case AlertType.hygiene:
        return Icons.cleaning_services;
      case AlertType.safety:
        return Icons.health_and_safety;
      case AlertType.unauthorized:
        return Icons.block;
      case AlertType.other:
        return Icons.info;
    }
  }

  String _getTypeLabel(AlertType type) {
    switch (type) {
      case AlertType.ppeMissing:
        return 'معدات وقاية';
      case AlertType.queueThreshold:
        return 'طابور';
      case AlertType.hygiene:
        return 'نظافة';
      case AlertType.safety:
        return 'سلامة';
      case AlertType.unauthorized:
        return 'دخول غير مصرح';
      case AlertType.other:
        return 'أخرى';
    }
  }

  String _getSeverityLabel(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.low:
        return 'منخفض';
      case AlertSeverity.medium:
        return 'متوسط';
      case AlertSeverity.high:
        return 'عالي';
      case AlertSeverity.critical:
        return 'حرج';
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'الآن';
    } else if (difference.inMinutes < 60) {
      return 'منذ ${difference.inMinutes} دقيقة';
    } else if (difference.inHours < 24) {
      return 'منذ ${difference.inHours} ساعة';
    } else {
      return DateFormat('dd/MM/yyyy').format(timestamp);
    }
  }
}

