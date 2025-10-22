import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smart_eye/features/monitoring/data/models/violation_model.dart';
import 'package:smart_eye/features/monitoring/data/datasources/violation_data_source.dart';
import '../../domain/entities/violation_entity.dart';

class ViolationDataSourceImpl implements ViolationDataSource {
  // قائمة مركزية للمخالفات الوهمية
  static final List<ViolationModel> _mockViolations = [
    ViolationModel(
      id: 'vio-2024-001',
      type: 'safety',
      description: 'درجة حرارة الفلاحة تجاوزت 8 درجات مئوية',
      location: 'المطبخ الرئيسي',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      severity: 'حرجة',
      isActive: true,
      status: 'جديدة',
      imageUrl: null,
      reportedBy: 'المشرف أحمد',
    ),
    ViolationModel(
      id: 'vio-2024-002',
      type: 'hygiene',
      description: 'تواجد حشرات في منطقة تخزين المواد الجافة',
      location: 'مخزن المواد',
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      severity: 'مرتفعة',
      isActive: true,
      status: 'قيد المعالجة',
      imageUrl: null,
      reportedBy: 'المشرفة سارة',
    ),
    ViolationModel(
      id: 'vio-2024-003',
      type: 'safety',
      description: 'عدم ارتداء الزي الرسمي للعمل',
      location: 'قاعة الطعام',
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      severity: 'متوسطة',
      isActive: false,
      status: 'تمت المعالجة',
      imageUrl: null,
      reportedBy: 'المشرف فهد',
    ),
  ];

  ViolationDataSourceImpl();

  @override
  Future<List<ViolationModel>> getActiveViolations() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockViolations.where((v) => v.isActive).toList();
  }

  @override
  Future<ViolationModel> getViolationById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _mockViolations.firstWhere((v) => v.id == id);
  }

  @override
  Future<void> reportViolation(ViolationEntity violation) async {
    _mockViolations.add(ViolationModel.fromEntity(violation));
  }

  @override
  Future<void> updateViolationStatus(String id, String status) async {
    final index = _mockViolations.indexWhere((v) => v.id == id);
    if (index != -1) {
      _mockViolations[index] = _mockViolations[index].copyWith(status: status);
    }
  }

  @override
  Future<void> markViolationAsInactive(String id) async {
    final index = _mockViolations.indexWhere((v) => v.id == id);
    if (index != -1) {
      _mockViolations[index] = _mockViolations[index].copyWith(isActive: false);
    }
  }
} 