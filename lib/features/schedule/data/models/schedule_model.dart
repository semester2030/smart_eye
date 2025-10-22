import 'package:equatable/equatable.dart';
import 'package:smart_eye/features/schedule/domain/entities/schedule.dart';

class ScheduleModel extends Equatable {
  final String id;
  final String staffId;
  final DateTime date;
  final String shift;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ScheduleModel({
    required this.id,
    required this.staffId,
    required this.date,
    required this.shift,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'],
      staffId: json['staffId'],
      date: DateTime.parse(json['date']),
      shift: json['shift'],
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'staffId': staffId,
      'date': date.toIso8601String(),
      'shift': shift,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Schedule toEntity() {
    return Schedule(
      id: id,
      staffId: staffId,
      date: date,
      shift: shift,
      status: status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, staffId, date, shift, status, createdAt, updatedAt];
} 