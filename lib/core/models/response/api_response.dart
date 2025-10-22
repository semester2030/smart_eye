import 'package:json_annotation/json_annotation.dart';
import '../base/base_model.dart';

part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> extends BaseModel {
  final bool success;
  final String message;
  final T? data;
  final Map<String, dynamic>? errors;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.errors,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  @override
  Map<String, dynamic> toJson() => _$ApiResponseToJson(
        this,
        (Object? value) => value as Map<String, dynamic>,
      );

  bool get hasErrors => errors != null && errors!.isNotEmpty;
  
  String? getError(String field) => errors?[field] as String?;
  
  List<String> get errorMessages => 
      errors?.values.map((e) => e.toString()).toList() ?? [];
} 