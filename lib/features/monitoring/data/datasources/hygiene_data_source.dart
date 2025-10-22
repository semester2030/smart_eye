import '../models/violation_model.dart';

abstract class HygieneDataSource {
  // Monitoring functions
  Future<void> startMonitoring();
  Future<void> stopMonitoring();
  Future<void> refreshMonitoring();

  // Violation management functions
  Future<List<ViolationModel>> getActiveViolations();
  Future<ViolationModel> getViolationById(String id);
  Future<void> reportViolation(ViolationModel violation);
  Future<void> updateViolationStatus(String id, String status);
  Future<void> markViolationAsInactive(String id);
}
