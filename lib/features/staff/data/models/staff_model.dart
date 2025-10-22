import 'package:equatable/equatable.dart';

class StaffModel extends Equatable {
  final String id;
  final String name;
  final String position;
  final String department;
  final String email;
  final String phone;
  final String imageUrl;
  final DateTime joinDate;
  final bool isActive;
  final String supervisorName;
  final Map<String, dynamic> performance;
  final Map<String, dynamic> schedule;

  const StaffModel({
    required this.id,
    required this.name,
    required this.position,
    required this.department,
    required this.email,
    required this.phone,
    this.imageUrl = '',
    required this.joinDate,
    this.isActive = true,
    required this.supervisorName,
    this.performance = const {},
    this.schedule = const {},
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    return StaffModel(
      id: json['id'] as String,
      name: json['name'] as String,
      position: json['position'] as String,
      department: json['department'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      imageUrl: json['imageUrl'] as String? ?? '',
      joinDate: DateTime.parse(json['joinDate'] as String),
      isActive: json['isActive'] as bool? ?? true,
      supervisorName: json['supervisorName'] as String,
      performance: json['performance'] as Map<String, dynamic>? ?? {},
      schedule: json['schedule'] as Map<String, dynamic>? ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'department': department,
      'email': email,
      'phone': phone,
      'imageUrl': imageUrl,
      'joinDate': joinDate.toIso8601String(),
      'isActive': isActive,
      'supervisorName': supervisorName,
      'performance': performance,
      'schedule': schedule,
    };
  }

  StaffModel copyWith({
    String? id,
    String? name,
    String? position,
    String? department,
    String? email,
    String? phone,
    String? imageUrl,
    DateTime? joinDate,
    bool? isActive,
    String? supervisorName,
    Map<String, dynamic>? performance,
    Map<String, dynamic>? schedule,
  }) {
    return StaffModel(
      id: id ?? this.id,
      name: name ?? this.name,
      position: position ?? this.position,
      department: department ?? this.department,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
      joinDate: joinDate ?? this.joinDate,
      isActive: isActive ?? this.isActive,
      supervisorName: supervisorName ?? this.supervisorName,
      performance: performance ?? this.performance,
      schedule: schedule ?? this.schedule,
    );
  }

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
        supervisorName,
        performance,
        schedule,
      ];
} 
