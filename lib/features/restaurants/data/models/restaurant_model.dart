import 'package:flutter/material.dart';
import '../../domain/entities/restaurant.dart';

/// نموذج بيانات المطعم
class RestaurantModel extends Restaurant {
  const RestaurantModel({
    required String id,
    required String name,
    required String ownerId,
    required String ownerName,
    required String commercialRegistrationNo,
    required String address,
    required String phone,
    required String email,
    required List<String> branchIds,
    required bool isActive,
    required DateTime subscriptionEndDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String cuisineType,
    required double rating,
    required int reviewCount,
    required Map<String, WorkingHours> workingHours,
    required Location location,
    required List<String> images,
    required bool isMonitored,
    required int activeCamerasCount,
  }) : super(
          id: id,
          name: name,
          ownerId: ownerId,
          ownerName: ownerName,
          commercialRegistrationNo: commercialRegistrationNo,
          address: address,
          phone: phone,
          email: email,
          branchIds: branchIds,
          isActive: isActive,
          subscriptionEndDate: subscriptionEndDate,
          createdAt: createdAt,
          updatedAt: updatedAt,
          cuisineType: cuisineType,
          rating: rating,
          reviewCount: reviewCount,
          workingHours: workingHours,
          location: location,
          images: images,
          isMonitored: isMonitored,
          activeCamerasCount: activeCamerasCount,
        );

  /// تحويل من JSON
  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'] as String,
      name: json['name'] as String,
      ownerId: json['ownerId'] as String,
      ownerName: json['ownerName'] as String,
      commercialRegistrationNo: json['commercialRegistrationNo'] as String,
      address: json['address'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      branchIds: List<String>.from(json['branchIds'] as List),
      isActive: json['isActive'] as bool,
      subscriptionEndDate: DateTime.parse(json['subscriptionEndDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      cuisineType: json['cuisineType'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      workingHours: (json['workingHours'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          key,
          WorkingHoursModel.fromJson(value as Map<String, dynamic>),
        ),
      ),
      location: LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      images: List<String>.from(json['images'] as List),
      isMonitored: json['isMonitored'] as bool,
      activeCamerasCount: json['activeCamerasCount'] as int,
    );
  }

  /// تحويل إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'commercialRegistrationNo': commercialRegistrationNo,
      'address': address,
      'phone': phone,
      'email': email,
      'branchIds': branchIds,
      'isActive': isActive,
      'subscriptionEndDate': subscriptionEndDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'cuisineType': cuisineType,
      'rating': rating,
      'reviewCount': reviewCount,
      'workingHours': workingHours.map(
        (key, value) => MapEntry(key, (value as WorkingHoursModel).toJson()),
      ),
      'location': (location as LocationModel).toJson(),
      'images': images,
      'isMonitored': isMonitored,
      'activeCamerasCount': activeCamerasCount,
    };
  }
}

/// نموذج بيانات ساعات العمل
class WorkingHoursModel extends WorkingHours {
  const WorkingHoursModel({
    required TimeOfDay openTime,
    required TimeOfDay closeTime,
    required bool isOpen,
  }) : super(
          openTime: openTime,
          closeTime: closeTime,
          isOpen: isOpen,
        );

  factory WorkingHoursModel.fromJson(Map<String, dynamic> json) {
    return WorkingHoursModel(
      openTime: TimeOfDay(
        hour: json['openTime']['hour'] as int,
        minute: json['openTime']['minute'] as int,
      ),
      closeTime: TimeOfDay(
        hour: json['closeTime']['hour'] as int,
        minute: json['closeTime']['minute'] as int,
      ),
      isOpen: json['isOpen'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'openTime': {
        'hour': openTime.hour,
        'minute': openTime.minute,
      },
      'closeTime': {
        'hour': closeTime.hour,
        'minute': closeTime.minute,
      },
      'isOpen': isOpen,
    };
  }
}

/// نموذج بيانات الموقع
class LocationModel extends Location {
  const LocationModel({
    required double latitude,
    required double longitude,
    required String formattedAddress,
    required String city,
    required String area,
    required String street,
    String? buildingNo,
  }) : super(
          latitude: latitude,
          longitude: longitude,
          formattedAddress: formattedAddress,
          city: city,
          area: area,
          street: street,
          buildingNo: buildingNo,
        );

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      formattedAddress: json['formattedAddress'] as String,
      city: json['city'] as String,
      area: json['area'] as String,
      street: json['street'] as String,
      buildingNo: json['buildingNo'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'formattedAddress': formattedAddress,
      'city': city,
      'area': area,
      'street': street,
      'buildingNo': buildingNo,
    };
  }
} 
