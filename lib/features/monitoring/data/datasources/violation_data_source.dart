import '../models/violation_model.dart';

abstract class ViolationDataSource {
  Future<List<ViolationModel>> getActiveViolations();
  Future<ViolationModel> getViolationById(String id);
  Future<void> reportViolation(ViolationModel violation);
  Future<void> updateViolationStatus(String id, String status);
  Future<void> markViolationAsInactive(String id);
} 