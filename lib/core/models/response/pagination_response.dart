import 'package:json_annotation/json_annotation.dart';
import '../base/base_model.dart';

part 'pagination_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class PaginationResponse<T> extends BaseModel {
  @JsonKey(name: 'current_page')
  final int currentPage;
  
  @JsonKey(name: 'per_page')
  final int perPage;
  
  final int total;
  
  @JsonKey(name: 'total_pages')
  final int totalPages;
  
  final List<T> data;
  
  @JsonKey(name: 'has_next')
  final bool hasNext;
  
  @JsonKey(name: 'has_previous')
  final bool hasPrevious;

  PaginationResponse({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.totalPages,
    required this.data,
    required this.hasNext,
    required this.hasPrevious,
  });

  factory PaginationResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PaginationResponseFromJson(json, fromJsonT);

  Map<String, dynamic> _toJson(Object? Function(T value) toJsonT) =>
      _$PaginationResponseToJson(this, toJsonT);

  @override
  Map<String, dynamic> toJson() => _toJson((value) => (value as dynamic).toJson());

  bool get isFirstPage => currentPage == 1;
  bool get isLastPage => currentPage == totalPages;
  
  int? get nextPage => hasNext ? currentPage + 1 : null;
  int? get previousPage => hasPrevious ? currentPage - 1 : null;

  PaginationResponse<T> copyWith({
    int? currentPage,
    int? perPage,
    int? total,
    int? totalPages,
    List<T>? data,
    bool? hasNext,
    bool? hasPrevious,
  }) {
    return PaginationResponse<T>(
      currentPage: currentPage ?? this.currentPage,
      perPage: perPage ?? this.perPage,
      total: total ?? this.total,
      totalPages: totalPages ?? this.totalPages,
      data: data ?? this.data,
      hasNext: hasNext ?? this.hasNext,
      hasPrevious: hasPrevious ?? this.hasPrevious,
    );
  }

  static PaginationResponse<T> empty<T>() {
    return PaginationResponse<T>(
      currentPage: 1,
      perPage: 0,
      total: 0,
      totalPages: 0,
      data: [],
      hasNext: false,
      hasPrevious: false,
    );
  }
} 