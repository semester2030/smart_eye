import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/safety_usecases.dart';
import 'safety_event.dart';
import 'safety_state.dart';

class SafetyBloc extends Bloc<SafetyEvent, SafetyState> {
  final StartSafetyMonitoring startSafetyMonitoring;
  final StopSafetyMonitoring stopSafetyMonitoring;

  SafetyBloc({
    required this.startSafetyMonitoring,
    required this.stopSafetyMonitoring,
  }) : super(SafetyInitial()) {
    on<StartSafetyEvent>(_onStartSafety);
    on<StopSafetyEvent>(_onStopSafety);
  }

  Future<void> _onStartSafety(
    StartSafetyEvent event,
    Emitter<SafetyState> emit,
  ) async {
    emit(SafetyLoading());
    final result = await startSafetyMonitoring(NoParams());
    result.fold(
      (failure) => emit(SafetyError(failure.toString())),
      (_) => emit(SafetyMonitoring(isActive: true, violations: [])),
    );
  }

  Future<void> _onStopSafety(
    StopSafetyEvent event,
    Emitter<SafetyState> emit,
  ) async {
    emit(SafetyLoading());
    final result = await stopSafetyMonitoring(NoParams());
    result.fold(
      (failure) => emit(SafetyError(failure.toString())),
      (_) => emit(SafetyMonitoring(isActive: false, violations: [])),
    );
  }
}
