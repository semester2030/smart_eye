import 'package:equatable/equatable.dart';

class StaffEntity extends Equatable {
  final String id;
  final String name;
  final String position;
  final String department;
  final String email;
  final String phone;
  final String imageUrl;
  final DateTime joinDate;
  final bool isActive;
  final Map<String, dynamic> performance;
  final Map<String, dynamic> schedule;

  const StaffEntity({
    required this.id,
    required this.name,
    required this.position,
    required this.department,
    required this.email,
    required this.phone,
    this.imageUrl = '',
    required this.joinDate,
    this.isActive = true,
    this.performance = const {},
    this.schedule = const {},
  });

  @override
  List<Object?> get props => [
        id,
        name,
        position,
        department,
        email,
        phone,
        imageUrl,
        joinDate,
        isActive,
        performance,
        schedule,
      ];
} 