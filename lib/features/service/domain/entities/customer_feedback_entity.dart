import 'package:equatable/equatable.dart';

/// Entity representing customer feedback
/// كيان يمثل ملاحظات العملاء
class CustomerFeedbackEntity extends Equatable {
  final String id;
  final String restaurantId;
  final String branchId;
  final DateTime timestamp;
  final String customerId;
  final String? customerName;
  final double rating;
  final String? comment;
  final FeedbackType type;
  final FeedbackStatus status;
  final String? response;
  final DateTime? responseDate;
  final List<String> categories;
  final Map<String, dynamic>? metadata;

  const CustomerFeedbackEntity({
    required this.id,
    required this.restaurantId,
    required this.branchId,
    required this.timestamp,
    required this.customerId,
    this.customerName,
    required this.rating,
    this.comment,
    required this.type,
    required this.status,
    this.response,
    this.responseDate,
    this.categories = const [],
    this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        restaurantId,
        branchId,
        timestamp,
        customerId,
        customerName,
        rating,
        comment,
        type,
        status,
        response,
        responseDate,
        categories,
        metadata,
      ];
}

/// Feedback type enumeration
/// تعداد نوع الملاحظات
enum FeedbackType {
  praise,
  complaint,
  suggestion,
  question,
}

/// Feedback status enumeration
/// تعداد حالة الملاحظات
enum FeedbackStatus {
  pending,
  reviewing,
  resolved,
  closed,
}

