import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart' show TimeOfDay;

/// كيان يمثل المطعم في النظام
/// يحتوي على جميع المعلومات الأساسية للمطعم
class Restaurant extends Equatable {
  /// المعرف الفريد للمطعم
  final String id;
  
  /// اسم المطعم
  final String name;
  
  /// معرف مالك المطعم
  final String ownerId;

  /// اسم مالك المطعم
  final String ownerName;

  /// رقم السجل التجاري
  final String commercialRegistrationNo;
  
  /// عنوان المطعم الرئيسي
  final String address;
  
  /// رقم الهاتف الرئيسي
  final String phone;

  /// البريد الإلكتروني
  final String email;

  /// معرفات الفروع
  final List<String> branchIds;
  
  /// حالة نشاط المطعم
  final bool isActive;

  /// تاريخ انتهاء الاشتراك
  final DateTime subscriptionEndDate;
  
  /// حالة المراقبة
  final bool isMonitored;
  
  /// عدد الكاميرات النشطة
  final int activeCamerasCount;
  
  /// التصنيف (من 1 إلى 5)
  final double rating;
  
  /// عدد التقييمات
  final int reviewCount;

  /// نوع المطبخ
  final String cuisineType;

  /// ساعات العمل
  final Map<String, WorkingHours> workingHours;

  /// الموقع الجغرافي
  final Location location;

  /// صور المطعم
  final List<String> images;
  
  /// وقت إنشاء السجل
  final DateTime createdAt;
  
  /// آخر تحديث للسجل
  final DateTime updatedAt;

  const Restaurant({
    required this.id,
    required this.name,
    required this.ownerId,
    required this.ownerName,
    required this.commercialRegistrationNo,
    required this.address,
    required this.phone,
    required this.email,
    required this.branchIds,
    required this.isActive,
    required this.subscriptionEndDate,
    required this.isMonitored,
    required this.activeCamerasCount,
    required this.rating,
    required this.reviewCount,
    required this.cuisineType,
    required this.workingHours,
    required this.location,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        ownerId,
        ownerName,
        commercialRegistrationNo,
        address,
        phone,
        email,
        branchIds,
        isActive,
        subscriptionEndDate,
        isMonitored,
        activeCamerasCount,
        rating,
        reviewCount,
        cuisineType,
        workingHours,
        location,
        images,
        createdAt,
        updatedAt,
      ];

  /// نسخ الكيان مع تحديث بعض القيم
  Restaurant copyWith({
    String? name,
    String? ownerName,
    String? commercialRegistrationNo,
    String? address,
    String? phone,
    String? email,
    List<String>? branchIds,
    bool? isActive,
    DateTime? subscriptionEndDate,
    bool? isMonitored,
    int? activeCamerasCount,
    double? rating,
    int? reviewCount,
    String? cuisineType,
    Map<String, WorkingHours>? workingHours,
    Location? location,
    List<String>? images,
    DateTime? updatedAt,
  }) {
    return Restaurant(
      id: id,
      name: name ?? this.name,
      ownerId: ownerId,
      ownerName: ownerName ?? this.ownerName,
      commercialRegistrationNo: commercialRegistrationNo ?? this.commercialRegistrationNo,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      branchIds: branchIds ?? this.branchIds,
      isActive: isActive ?? this.isActive,
      subscriptionEndDate: subscriptionEndDate ?? this.subscriptionEndDate,
      isMonitored: isMonitored ?? this.isMonitored,
      activeCamerasCount: activeCamerasCount ?? this.activeCamerasCount,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      cuisineType: cuisineType ?? this.cuisineType,
      workingHours: workingHours ?? this.workingHours,
      location: location ?? this.location,
      images: images ?? this.images,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}

/// كيان يمثل ساعات العمل
class WorkingHours extends Equatable {
  final TimeOfDay openTime;
  final TimeOfDay closeTime;
  final bool isOpen;

  const WorkingHours({
    required this.openTime,
    required this.closeTime,
    required this.isOpen,
  });

  @override
  List<Object?> get props => [openTime, closeTime, isOpen];
}

/// كيان يمثل الموقع الجغرافي
class Location extends Equatable {
  final double latitude;
  final double longitude;
  final String formattedAddress;
  final String city;
  final String area;
  final String street;
  final String? buildingNo;

  const Location({
    required this.latitude,
    required this.longitude,
    required this.formattedAddress,
    required this.city,
    required this.area,
    required this.street,
    this.buildingNo,
  });

  @override
  List<Object?> get props => [
        latitude,
        longitude,
        formattedAddress,
        city,
        area,
        street,
        buildingNo,
      ];
} 