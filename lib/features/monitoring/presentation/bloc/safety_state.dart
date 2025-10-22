import 'package:equatable/equatable.dart';
import '../../domain/entities/violation_entity.dart';

abstract class SafetyState extends Equatable {
  const SafetyState();

  @override
  List<Object> get props => [];
}

class SafetyInitial extends SafetyState {
  @override
  List<Object> get props => [];
}

class SafetyLoading extends SafetyState {
  @override
  List<Object> get props => [];
}

class SafetyMonitoring extends SafetyState {
  final bool isActive;
  final List<ViolationEntity> violations;

  SafetyMonitoring({
    required this.isActive,
    required this.violations,
  });

  @override
  List<Object> get props => [isActive, violations];
}

class SafetyError extends SafetyState {
  final String message;

  SafetyError(this.message);

  @override
  List<Object> get props => [message];
}
