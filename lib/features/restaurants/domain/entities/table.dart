import 'package:equatable/equatable.dart';

class RestaurantTable extends Equatable {
  final String id;
  final String branchId;
  final int number;
  final int capacity;
  final bool isOccupied;
  final TableStatus status;
  final DateTime? lastOccupiedAt;
  final String? currentOrderId;
  final String? waiterAssigned;
  final TableLocation location;
  final List<String>? reservations;
  final TableType type;
  final bool isActive;
  final String? qrCode;

  const RestaurantTable({
    required this.id,
    required this.branchId,
    required this.number,
    required this.capacity,
    required this.isOccupied,
    required this.status,
    this.lastOccupiedAt,
    this.currentOrderId,
    this.waiterAssigned,
    required this.location,
    this.reservations,
    required this.type,
    required this.isActive,
    this.qrCode,
  });

  @override
  List<Object?> get props => [
        id,
        branchId,
        number,
        capacity,
        isOccupied,
        status,
        lastOccupiedAt,
        currentOrderId,
        waiterAssigned,
        location,
        reservations,
        type,
        isActive,
        qrCode,
      ];
}

enum TableStatus {
  available,    // متاحة
  occupied,     // مشغولة
  reserved,     // محجوزة
  cleaning,     // قيد التنظيف
  maintenance,  // صيانة
  inactive      // غير نشطة
}

enum TableType {
  regular,      // عادية
  vip,          // كبار الشخصيات
  family,       // عائلية
  outdoor,      // خارجية
  private       // خاصة
}

class TableLocation {
  final String zone;      // المنطقة (مثل: داخلي، خارجي، الطابق الأول)
  final String section;   // القسم (مثل: قسم A، قسم B)
  final int floorNumber; // رقم الطابق

  const TableLocation({
    required this.zone,
    required this.section,
    required this.floorNumber,
  });
} 