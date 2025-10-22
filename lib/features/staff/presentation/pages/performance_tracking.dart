import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/typography/app_text_styles.dart';
import '../../data/models/staff_model.dart';
import '../bloc/staff_bloc.dart';
import '../bloc/staff_event.dart';
import '../bloc/staff_state.dart';
import '../../../../features/monitoring/domain/entities/violation_entity.dart';
import '../../../../features/monitoring/presentation/bloc/violation_bloc.dart';
import '../../../../features/monitoring/presentation/bloc/violation_event.dart';
import '../../../../features/monitoring/presentation/bloc/violation_state.dart';

class PerformanceTrackingPage extends StatefulWidget {
  final StaffModel staff;

  const PerformanceTrackingPage({
    Key? key,
    required this.staff,
  }) : super(key: key);

  @override
  State<PerformanceTrackingPage> createState() => _PerformanceTrackingPageState();
}

class _PerformanceTrackingPageState extends State<PerformanceTrackingPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _taskController;
  late TextEditingController _notesController;
  late TabController _tabController;
  List<ViolationEntity> _staffViolations = [];
  
  // معايير التقييم المرتبطة بالمراقبة
  final Map<String, Map<String, dynamic>> _evaluationCriteria = {
    'النظافة الشخصية': {
      'rating': 3.0,
      'icon': Icons.cleaning_services,
      'description': 'الالتزام بمعايير النظافة الشخصية والزي الرسمي',
      'cameraData': true,
      'violationTypes': ['noGloves', 'personalHygiene'],
    },
    'نظافة مكان العمل': {
      'rating': 3.0,
      'icon': Icons.restaurant_menu,
      'description': 'الحفاظ على نظافة وترتيب منطقة العمل',
      'cameraData': true,
      'violationTypes': ['uncleanArea', 'wasteManagement'],
    },
    'سلامة الغذاء': {
      'rating': 3.0,
      'icon': Icons.health_and_safety,
      'description': 'اتباع معايير سلامة الغذاء والتخزين',
      'cameraData': true,
      'violationTypes': ['temperatureViolation', 'crossContamination', 'unsafeStorage'],
    },
    'الالتزام بالإجراءات': {
      'rating': 3.0,
      'icon': Icons.rule,
      'description': 'اتباع إجراءات العمل القياسية',
      'cameraData': true,
      'violationTypes': ['equipmentMisuse'],
    },
  };

  @override
  void initState() {
    super.initState();
    _taskController = TextEditingController();
    _notesController = TextEditingController();
    _tabController = TabController(length: 3, vsync: this);
    _loadViolations();
  }

  void _loadViolations() {
    context.read<ViolationBloc>().add(GetStaffViolationsEvent(widget.staff.id));
  }

  void _updateRatingsBasedOnViolations(List<ViolationEntity> violations) {
    // تحديث التقييمات بناءً على المخالفات
    for (var violation in violations) {
      for (var criterion in _evaluationCriteria.entries) {
        final violationTypes = criterion.value['violationTypes'] as List<String>;
        if (violationTypes.contains(violation.type)) {
          // خفض التقييم بناءً على خطورة المخالفة
          setState(() {
            criterion.value['rating'] = _calculateNewRating(
              criterion.value['rating'] as double,
              violation.severity,
            );
          });
        }
      }
    }
  }

  double _calculateNewRating(double currentRating, String severity) {
    switch (severity) {
      case 'high':
        return currentRating - 1.0;
      case 'medium':
        return currentRating - 0.5;
      case 'low':
        return currentRating - 0.25;
      default:
        return currentRating;
    }
  }

  void _submitPerformance() {
    if (_formKey.currentState!.validate()) {
      try {
        final now = DateTime.now();
        final dateString = now.toIso8601String();
        
        // حساب متوسط التقييم من جميع المعايير
        double averageRating = _evaluationCriteria.values
            .map((data) => data['rating'] as double)
            .reduce((a, b) => a + b) / _evaluationCriteria.length;
        
        final performance = {
          'task': _taskController.text,
          'rating': averageRating,
          'criteriaRatings': Map.fromEntries(
            _evaluationCriteria.entries.map(
              (entry) => MapEntry(entry.key, entry.value['rating'] as double),
            ),
          ),
          'notes': _notesController.text,
          'date': dateString,
          'evaluator': widget.staff.supervisorName,
          'cameraAnalysis': true,
          'violations': _staffViolations.map((v) => v.id).toList(),
        };

        final updatedStaff = widget.staff.copyWith(
          performance: {
            ...widget.staff.performance,
            dateString: performance,
          },
        );

        context.read<StaffBloc>().add(UpdateStaff(updatedStaff));
        _resetForm();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم حفظ التقييم بنجاح'),
            backgroundColor: AppColors.success,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('حدث خطأ أثناء حفظ التقييم'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _resetForm() {
    _taskController.clear();
    _notesController.clear();
    setState(() {
      for (var data in _evaluationCriteria.values) {
        data['rating'] = 3.0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'تقييم أداء ${widget.staff.name}',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'إضافة تقييم'),
            Tab(text: 'المخالفات'),
            Tab(text: 'سجل التقييمات'),
          ],
        ),
      ),
      body: BlocListener<ViolationBloc, ViolationState>(
        listener: (context, state) {
          if (state is StaffViolationsLoaded) {
            setState(() {
              _staffViolations = state.violations;
              _updateRatingsBasedOnViolations(state.violations);
            });
          }
        },
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildNewEvaluationForm(),
            _buildViolationsTab(),
            _buildPerformanceHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildNewEvaluationForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEmployeeInfoCard(),
            const SizedBox(height: 24),
            _buildEvaluationCriteria(),
            const SizedBox(height: 24),
            TextFormField(
              controller: _taskController,
              decoration: const InputDecoration(
                labelText: 'المهام المنجزة',
                border: OutlineInputBorder(),
                helperText: 'أدخل المهام الرئيسية التي تم إنجازها',
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال المهام المنجزة';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'ملاحظات وتوصيات',
                border: OutlineInputBorder(),
                helperText: 'أضف أي ملاحظات أو توصيات للتطوير',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: _submitPerformance,
              child: const Text(
                'حفظ التقييم',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmployeeInfoCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: 35, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.staff.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.staff.position,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow('القسم', widget.staff.department),
            _buildInfoRow('تاريخ التعيين', _formatDate(DateTime.now())), // يمكن أن يأتي من البيانات الفعلية
            _buildInfoRow('المدير المباشر', 'محمد أحمد'), // يمكن أن يأتي من البيانات الفعلية
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCriterionCard(String criterion, Map<String, dynamic> data) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(data['icon'] as IconData, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        criterion,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        data['description'] as String,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (data['cameraData'] as bool)
                  Tooltip(
                    message: 'يتم التقييم بناءً على تحليل بيانات الكاميرا',
                    child: const Icon(
                      Icons.videocam,
                      color: AppColors.info,
                      size: 20,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'التقييم: ${(data['rating'] as double).toStringAsFixed(1)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${(data['rating'] as double).toStringAsFixed(1)}/5.0',
                  style: TextStyle(
                    color: _getRatingColor(data['rating'] as double),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Slider(
              value: data['rating'] as double,
              min: 0,
              max: 5,
              divisions: 10,
              label: (data['rating'] as double).toStringAsFixed(1),
              activeColor: _getRatingColor(data['rating'] as double),
              onChanged: (newValue) {
                setState(() {
                  data['rating'] = newValue;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEvaluationCriteria() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'معايير التقييم',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                const Icon(Icons.videocam, color: AppColors.info, size: 16),
                const SizedBox(width: 4),
                Text(
                  'تقييم آلي من الكاميرا',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        ..._evaluationCriteria.entries.map(
          (entry) => _buildCriterionCard(entry.key, entry.value),
        ),
      ],
    );
  }

  Widget _buildViolationsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _staffViolations.length,
      itemBuilder: (context, index) {
        final violation = _staffViolations[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            leading: Icon(
              _getViolationIcon(violation.type),
              color: _getViolationSeverityColor(violation.severity),
            ),
            title: Text(violation.description),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('الموقع: ${violation.location}'),
                Text('التاريخ: ${_formatDate(violation.timestamp)}'),
              ],
            ),
            trailing: violation.imageUrl != null
                ? Image.network(
                    violation.imageUrl!,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  )
                : null,
          ),
        );
      },
    );
  }

  IconData _getViolationIcon(String type) {
    switch (type) {
      case 'noGloves':
        return Icons.pan_tool;
      case 'personalHygiene':
        return Icons.person;
      case 'uncleanArea':
        return Icons.cleaning_services;
      case 'wasteManagement':
        return Icons.delete;
      case 'temperatureViolation':
        return Icons.thermostat;
      case 'crossContamination':
        return Icons.warning;
      case 'unsafeStorage':
        return Icons.inventory;
      case 'equipmentMisuse':
        return Icons.build;
      default:
        return Icons.error;
    }
  }

  Color _getViolationSeverityColor(String severity) {
    switch (severity) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  Widget _buildPerformanceHistory() {
    // بيانات تجريبية للعرض
    final samplePerformance = [
      {
        'date': DateTime.now().subtract(const Duration(days: 30)),
        'rating': 4.5,
        'task': 'إنجاز تقرير المبيعات الشهري وتحليل البيانات',
        'notes': 'أداء ممتاز في تحليل البيانات وتقديم التوصيات',
        'evaluator': 'أحمد محمد',
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 60)),
        'rating': 4.2,
        'task': 'تدريب الموظفين الجدد على نظام المبيعات',
        'notes': 'قدرة جيدة على التواصل والشرح',
        'evaluator': 'سارة أحمد',
      },
      // يمكن إضافة المزيد من التقييمات السابقة
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: samplePerformance.length,
      itemBuilder: (context, index) {
        final performance = samplePerformance[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDate(performance['date'] as DateTime),
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getRatingColor(performance['rating'] as double),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(performance['rating'] as double).toStringAsFixed(1)} / 5.0',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Text(
                  'المهام المنجزة:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(performance['task'] as String),
                const SizedBox(height: 16),
                Text(
                  'الملاحظات:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(performance['notes'] as String),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      'المقيم: ${performance['evaluator']}',
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 4.5) return Colors.green;
    if (rating >= 4.0) return Colors.blue;
    if (rating >= 3.0) return Colors.orange;
    return Colors.red;
  }

  String _formatDate(DateTime date) {
    try {
      return '${date.year}/${date.month}/${date.day}';
    } catch (e) {
      return 'تاريخ غير صالح';
    }
  }
} 
