import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final bool success;
  final int statusCode;
  final String? message;
  final T? data;
  final Map<String, dynamic>? errors;
  @JsonKey(defaultValue: false)
  final bool isLoading;

  const ApiResponse({
    required this.success,
    required this.statusCode,
    this.message,
    this.data,
    this.errors,
    this.isLoading = false,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T? value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);

  // Helper constructors
  factory ApiResponse.loading() => const ApiResponse(
        success: false,
        statusCode: 0,
        isLoading: true,
      );

  factory ApiResponse.success({
    required T data,
    String? message,
    int statusCode = 200,
  }) =>
      ApiResponse(
        success: true,
        statusCode: statusCode,
        message: message,
        data: data,
      );

  factory ApiResponse.error({
    required String message,
    required int statusCode,
    Map<String, dynamic>? errors,
  }) =>
      ApiResponse(
        success: false,
        statusCode: statusCode,
        message: message,
        errors: errors,
      );

  factory ApiResponse.networkError() => const ApiResponse(
        success: false,
        statusCode: -1,
        message: 'Network connection error',
      );

  factory ApiResponse.serverError() => const ApiResponse(
        success: false,
        statusCode: 500,
        message: 'Internal server error',
      );
} 
