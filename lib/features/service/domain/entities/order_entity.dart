import 'package:equatable/equatable.dart';

/// Entity representing an order
/// كيان يمثل طلب
class OrderEntity extends Equatable {
  final String id;
  final String restaurantId;
  final String branchId;
  final String tableNumber;
  final DateTime orderTime;
  final DateTime? preparationStartTime;
  final DateTime? preparationEndTime;
  final DateTime? deliveryTime;
  final OrderStatus status;
  final List<OrderItem> items;
  final double totalAmount;
  final double waitingTime;
  final String? staffId;
  final String? notes;
  final Map<String, dynamic>? metadata;

  const OrderEntity({
    required this.id,
    required this.restaurantId,
    required this.branchId,
    required this.tableNumber,
    required this.orderTime,
    this.preparationStartTime,
    this.preparationEndTime,
    this.deliveryTime,
    required this.status,
    required this.items,
    required this.totalAmount,
    this.waitingTime = 0,
    this.staffId,
    this.notes,
    this.metadata,
  });

  /// Calculate total preparation time in minutes
  /// حساب وقت التحضير الإجمالي بالدقائق
  double? get preparationTimeMinutes {
    if (preparationStartTime != null && preparationEndTime != null) {
      return preparationEndTime!.difference(preparationStartTime!).inMinutes.toDouble();
    }
    return null;
  }

  @override
  List<Object?> get props => [
        id,
        restaurantId,
        branchId,
        tableNumber,
        orderTime,
        preparationStartTime,
        preparationEndTime,
        deliveryTime,
        status,
        items,
        totalAmount,
        waitingTime,
        staffId,
        notes,
        metadata,
      ];
}

/// Order item class
/// فئة عنصر الطلب
class OrderItem extends Equatable {
  final String id;
  final String name;
  final int quantity;
  final double price;
  final String? notes;

  const OrderItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    this.notes,
  });

  @override
  List<Object?> get props => [id, name, quantity, price, notes];
}

/// Order status enumeration
/// تعداد حالة الطلب
enum OrderStatus {
  pending,
  preparing,
  ready,
  delivered,
  cancelled,
}

