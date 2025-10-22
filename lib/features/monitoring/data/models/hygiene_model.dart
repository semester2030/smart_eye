import '../../domain/entities/hygiene_entity.dart';

class HygieneModel extends HygieneEntity {
  HygieneModel({
    required String id,
    required String status,
    required DateTime lastCheck,
    required String notes,
  }) : super(id: id, status: status, lastCheck: lastCheck, notes: notes);

  factory HygieneModel.fromJson(Map<String, dynamic> json) => HygieneModel(
        id: json['id'],
        status: json['status'],
        lastCheck: DateTime.parse(json['lastCheck']),
        notes: json['notes'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'status': status,
        'lastCheck': lastCheck.toIso8601String(),
        'notes': notes,
      };
}
