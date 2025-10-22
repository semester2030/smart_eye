import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/hygiene_usecases.dart';
import 'hygiene_event.dart';
import 'hygiene_state.dart';

class HygieneBloc extends Bloc<HygieneEvent, HygieneState> {
  final StartHygieneMonitoring startHygieneMonitoring;
  final StopHygieneMonitoring stopHygieneMonitoring;

  HygieneBloc({
    required this.startHygieneMonitoring,
    required this.stopHygieneMonitoring,
  }) : super(HygieneInitial()) {
    on<StartHygieneEvent>(_onStartHygiene);
    on<StopHygieneEvent>(_onStopHygiene);
  }

  Future<void> _onStartHygiene(
    StartHygieneEvent event,
    Emitter<HygieneState> emit,
  ) async {
    emit(HygieneLoading());
    final result = await startHygieneMonitoring(NoParams());
    result.fold(
      (failure) => emit(HygieneError(failure.toString())),
      (_) => emit(HygieneMonitoring(isActive: true, violations: [])),
    );
  }

  Future<void> _onStopHygiene(
    StopHygieneEvent event,
    Emitter<HygieneState> emit,
  ) async {
    emit(HygieneLoading());
    final result = await stopHygieneMonitoring(NoParams());
    result.fold(
      (failure) => emit(HygieneError(failure.toString())),
      (_) => emit(HygieneMonitoring(isActive: false, violations: [])),
    );
  }
}
