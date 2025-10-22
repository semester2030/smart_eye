import 'package:equatable/equatable.dart';

class CameraSchedule extends Equatable {
  final String id;
  final String name;
  final DateTime startTime;
  final DateTime endTime;
  final bool isActive;
  final String location;

  const CameraSchedule({
    required this.id,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.isActive,
    required this.location,
  });

  @override
  List<Object> get props => [id, name, startTime, endTime, isActive, location];
}

class CameraEntity extends Equatable {
  final String id;
  final String name;
  final String location;
  final bool isActive;
  final List<CameraSchedule> schedules;

  const CameraEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.isActive,
    required this.schedules,
  });

  @override
  List<Object> get props => [id, name, location, isActive, schedules];
} 
