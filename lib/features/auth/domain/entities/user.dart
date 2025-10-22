import 'package:equatable/equatable.dart';
import 'user_type.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final UserType userType;
  final String? profileImage;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String>? restaurantIds; // IDs of restaurants owned by this user

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.userType,
    this.profileImage,
    this.metadata,
    required this.createdAt,
    required this.updatedAt,
    this.restaurantIds,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String,
      userType: UserTypeExtension.fromString(json['userType'] as String),
      profileImage: json['profileImage'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      restaurantIds: json['restaurantIds'] as List<String>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'userType': userType.value,
      'profileImage': profileImage,
      'metadata': metadata,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'restaurantIds': restaurantIds,
    };
  }

  bool get isAdmin => userType == UserType.admin;
  bool get isRestaurantOwner => userType == UserType.restaurantOwner;
  bool get isStaff => userType == UserType.staff;
  bool get isGuest => userType == UserType.guest;

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phoneNumber,
        userType,
        profileImage,
        metadata,
        createdAt,
        updatedAt,
        restaurantIds,
      ];
} 
