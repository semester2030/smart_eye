import 'package:equatable/equatable.dart';
import '../../domain/entities/violation_entity.dart';

abstract class ViolationEvent extends Equatable {
  const ViolationEvent();

  @override
  List<Object?> get props => [];
}

class GetActiveViolationsEvent extends ViolationEvent {}

class GetViolationByIdEvent extends ViolationEvent {
  final String id;

  const GetViolationByIdEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class ReportViolationEvent extends ViolationEvent {
  final ViolationEntity violation;

  const ReportViolationEvent(this.violation);

  @override
  List<Object?> get props => [violation];
}

class UpdateViolationStatusEvent extends ViolationEvent {
  final String id;
  final String status;

  const UpdateViolationStatusEvent(this.id, this.status);

  @override
  List<Object?> get props => [id, status];
}

class MarkViolationAsInactiveEvent extends ViolationEvent {
  final String id;

  const MarkViolationAsInactiveEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class GetStaffViolationsEvent extends ViolationEvent {
  final String staffId;

  const GetStaffViolationsEvent(this.staffId);

  @override
  List<Object?> get props => [staffId];
} 