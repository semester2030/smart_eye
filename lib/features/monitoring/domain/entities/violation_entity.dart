import 'package:equatable/equatable.dart';

class ViolationEntity extends Equatable {
  final String id;
  final String type;
  final String description;
  final String location;
  final DateTime timestamp;
  final String severity;
  final bool isActive;
  final String status;
  final String? imageUrl;
  final String? reportedBy;

  const ViolationEntity({
    required this.id,
    required this.type,
    required this.description,
    required this.location,
    required this.timestamp,
    required this.severity,
    required this.isActive,
    required this.status,
    this.imageUrl,
    this.reportedBy,
  });

  @override
  List<Object?> get props => [
        id,
        type,
        description,
        location,
        timestamp,
        severity,
        isActive,
        status,
        imageUrl,
        reportedBy,
      ];

  ViolationEntity copyWith({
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
    return ViolationEntity(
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
