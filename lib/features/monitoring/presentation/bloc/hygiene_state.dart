import 'package:equatable/equatable.dart';
import '../../domain/entities/violation_entity.dart';
import '../../domain/entities/hygiene_entity.dart';

abstract class HygieneState extends Equatable {
  const HygieneState();

  @override
  List<Object> get props => [];
}

class HygieneInitial extends HygieneState {
  @override
  List<Object> get props => [];
}

class HygieneLoading extends HygieneState {
  @override
  List<Object> get props => [];
}

class HygieneMonitoring extends HygieneState {
  final bool isActive;
  final List<ViolationEntity> violations;

  HygieneMonitoring({
    required this.isActive,
    required this.violations,
  });

  @override
  List<Object> get props => [isActive, violations];
}

class HygieneError extends HygieneState {
  final String message;

  HygieneError(this.message);

  @override
  List<Object> get props => [message];
}

class HygieneLoaded extends HygieneState {
  final HygieneEntity hygiene;
  const HygieneLoaded(this.hygiene);
  @override
  List<Object> get props => [hygiene];
}
