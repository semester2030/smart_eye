import 'package:json_annotation/json_annotation.dart';
import '../base/base_model.dart';

part 'error_model.g.dart';

@JsonSerializable()
class ErrorModel extends BaseModel {
  final String message;
  final int code;
  final Map<String, List<String>>? errors;
  final String? type;

  ErrorModel({
    required this.message,
    required this.code,
    this.errors,
    this.type,
  });

  factory ErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ErrorModelToJson(this);

  // Helper constructors for common errors
  factory ErrorModel.networkError() => ErrorModel(
        message: 'Network connection error',
        code: -1,
        type: 'network_error',
      );

  factory ErrorModel.serverError() => ErrorModel(
        message: 'Internal server error',
        code: 500,
        type: 'server_error',
      );

  factory ErrorModel.validationError(Map<String, List<String>> errors) =>
      ErrorModel(
        message: 'Validation error',
        code: 422,
        errors: errors,
        type: 'validation_error',
      );

  factory ErrorModel.unauthorized() => ErrorModel(
        message: 'Unauthorized access',
        code: 401,
        type: 'unauthorized',
      );

  // Get first error message from errors map
  String? get firstError {
    if (errors == null || errors!.isEmpty) return null;
    final firstKey = errors!.keys.first;
    final messages = errors![firstKey];
    return messages?.isNotEmpty == true ? messages!.first : null;
  }

  // Get all error messages as a list
  List<String> get allErrors {
    if (errors == null) return [];
    return errors!.values
        .expand((messages) => messages)
        .toList();
  }

  // Check if error is of specific type
  bool isErrorType(String errorType) => type == errorType;
} 