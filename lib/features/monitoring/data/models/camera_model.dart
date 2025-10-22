import '../../domain/entities/camera_entity.dart';

class CameraScheduleModel extends CameraSchedule {
  const CameraScheduleModel({
    required String id,
    required String name,
    required DateTime startTime,
    required DateTime endTime,
    required bool isActive,
    required String location,
  }) : super(
          id: id,
          name: name,
          startTime: startTime,
          endTime: endTime,
          isActive: isActive,
          location: location,
        );

  factory CameraScheduleModel.fromEntity(CameraSchedule entity) {
    return CameraScheduleModel(
      id: entity.id,
      name: entity.name,
      startTime: entity.startTime,
      endTime: entity.endTime,
      isActive: entity.isActive,
      location: entity.location,
    );
  }

  factory CameraScheduleModel.fromJson(Map<String, dynamic> json) {
    return CameraScheduleModel(
      id: json['id'] as String,
      name: json['name'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      isActive: json['isActive'] as bool,
      location: json['location'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'isActive': isActive,
      'location': location,
    };
  }
}

class CameraModel extends CameraEntity {
  const CameraModel({
    required String id,
    required String name,
    required String location,
    required bool isActive,
    required List<CameraSchedule> schedules,
  }) : super(
          id: id,
          name: name,
          location: location,
          isActive: isActive,
          schedules: schedules,
        );

  factory CameraModel.fromEntity(CameraEntity entity) {
    return CameraModel(
      id: entity.id,
      name: entity.name,
      location: entity.location,
      isActive: entity.isActive,
      schedules: entity.schedules,
    );
  }

  factory CameraModel.fromJson(Map<String, dynamic> json) {
    return CameraModel(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      isActive: json['isActive'] as bool,
      schedules: (json['schedules'] as List)
          .map((schedule) => CameraScheduleModel.fromJson(schedule as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'isActive': isActive,
      'schedules': schedules.map((schedule) => (schedule as CameraScheduleModel).toJson()).toList(),
    };
  }
} 
