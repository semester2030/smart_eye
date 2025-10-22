import 'package:equatable/equatable.dart';
import '../../domain/entities/violation_entity.dart';

abstract class ViolationState extends Equatable {
  const ViolationState();

  @override
  List<Object?> get props => [];
}

class ViolationInitial extends ViolationState {}

class ViolationLoading extends ViolationState {}

class ActiveViolationsLoaded extends ViolationState {
  final List<ViolationEntity> violations;

  const ActiveViolationsLoaded(this.violations);

  @override
  List<Object?> get props => [violations];
}

class SingleViolationLoaded extends ViolationState {
  final ViolationEntity violation;

  const SingleViolationLoaded(this.violation);

  @override
  List<Object?> get props => [violation];
}

class ViolationOperationSuccess extends ViolationState {}

class ViolationError extends ViolationState {
  final String message;

  const ViolationError(this.message);

  @override
  List<Object?> get props => [message];
}

class StaffViolationsLoaded extends ViolationState {
  final List<ViolationEntity> violations;

  const StaffViolationsLoaded(this.violations);

  @override
  List<Object?> get props => [violations];
} 