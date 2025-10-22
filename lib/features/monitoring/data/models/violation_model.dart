import '../../domain/entities/violation_entity.dart';

class ViolationModel extends ViolationEntity {
  const ViolationModel({
    required String id,
    required String type,
    required String description,
    required String location,
    required DateTime timestamp,
    required String severity,
    required bool isActive,
    required String status,
    String? imageUrl,
    String? reportedBy,
  }) : super(
          id: id,
          type: type,
          description: description,
          location: location,
          timestamp: timestamp,
          severity: severity,
          isActive: isActive,
          status: status,
          imageUrl: imageUrl,
          reportedBy: reportedBy,
        );

  factory ViolationModel.fromJson(Map<String, dynamic> json) {
    return ViolationModel(
      id: json['id'],
      type: json['type'],
      description: json['description'],
      location: json['location'],
      timestamp: DateTime.parse(json['timestamp']),
      severity: json['severity'],
      isActive: json['isActive'],
      status: json['status'],
      imageUrl: json['imageUrl'],
      reportedBy: json['reportedBy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'description': description,
      'location': location,
      'timestamp': timestamp.toIso8601String(),
      'severity': severity,
      'isActive': isActive,
      'status': status,
      'imageUrl': imageUrl,
      'reportedBy': reportedBy,
    };
  }

  factory ViolationModel.fromEntity(ViolationEntity entity) {
    return ViolationModel(
      id: entity.id,
      type: entity.type,
      description: entity.description,
      location: entity.location,
      timestamp: entity.timestamp,
      severity: entity.severity,
      isActive: entity.isActive,
      status: entity.status,
      imageUrl: entity.imageUrl,
      reportedBy: entity.reportedBy,
    );
  }

  ViolationModel copyWith({
    String? id,
    String? type,
    String? description,
    String? location,
    DateTime? timestamp,
    String? severity,
    bool? isActive,
    String? status,
    String? imageUrl,
    String? reportedBy,
  }) {
    return ViolationModel(
      id: id ?? this.id,
      type: type ?? this.type,
      description: description ?? this.description,
      location: location ?? this.location,
      timestamp: timestamp ?? this.timestamp,
      severity: severity ?? this.severity,
      isActive: isActive ?? this.isActive,
      status: status ?? this.status,
      imageUrl: imageUrl ?? this.imageUrl,
      reportedBy: reportedBy ?? this.reportedBy,
    );
  }
}
