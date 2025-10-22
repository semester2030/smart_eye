import 'package:equatable/equatable.dart';

class Schedule extends Equatable {
  final String id;
  final String staffId;
  final DateTime date;
  final String shift;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Schedule({
    required this.id,
    required this.staffId,
    required this.date,
    required this.shift,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, staffId, date, shift, status, createdAt, updatedAt];
} 