import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/violation_repository.dart';
import 'violation_event.dart';
import 'violation_state.dart';

class ViolationBloc extends Bloc<ViolationEvent, ViolationState> {
  final ViolationRepository repository;

  ViolationBloc({required this.repository}) : super(ViolationInitial()) {
    on<GetActiveViolationsEvent>(_onGetActiveViolations);
    on<GetViolationByIdEvent>(_onGetViolationById);
    on<ReportViolationEvent>(_onReportViolation);
    on<UpdateViolationStatusEvent>(_onUpdateViolationStatus);
    on<MarkViolationAsInactiveEvent>(_onMarkViolationAsInactive);
    on<GetStaffViolationsEvent>(_onGetStaffViolations);
  }

  Future<void> _onGetActiveViolations(
    GetActiveViolationsEvent event,
    Emitter<ViolationState> emit,
  ) async {
    emit(ViolationLoading());
    final result = await repository.getActiveViolations();
    result.fold(
      (failure) => emit(ViolationError('فشل في تحميل المخالفات')),
      (violations) => emit(ActiveViolationsLoaded(violations)),
    );
  }

  Future<void> _onGetViolationById(
    GetViolationByIdEvent event,
    Emitter<ViolationState> emit,
  ) async {
    emit(ViolationLoading());
    final result = await repository.getViolationById(event.id);
    result.fold(
      (failure) => emit(ViolationError('فشل في تحميل المخالفة')),
      (violation) => emit(SingleViolationLoaded(violation)),
    );
  }

  Future<void> _onReportViolation(
    ReportViolationEvent event,
    Emitter<ViolationState> emit,
  ) async {
    emit(ViolationLoading());
    final result = await repository.reportViolation(event.violation);
    result.fold(
      (failure) => emit(ViolationError('فشل في تسجيل المخالفة')),
      (_) => emit(ViolationOperationSuccess()),
    );
  }

  Future<void> _onUpdateViolationStatus(
    UpdateViolationStatusEvent event,
    Emitter<ViolationState> emit,
  ) async {
    emit(ViolationLoading());
    final result = await repository.updateViolationStatus(event.id, event.status);
    result.fold(
      (failure) => emit(ViolationError('فشل في تحديث حالة المخالفة')),
      (_) => emit(ViolationOperationSuccess()),
    );
  }

  Future<void> _onMarkViolationAsInactive(
    MarkViolationAsInactiveEvent event,
    Emitter<ViolationState> emit,
  ) async {
    emit(ViolationLoading());
    final result = await repository.markViolationAsInactive(event.id);
    result.fold(
      (failure) => emit(ViolationError('فشل في إغلاق المخالفة')),
      (_) => emit(ViolationOperationSuccess()),
    );
  }

  Future<void> _onGetStaffViolations(
    GetStaffViolationsEvent event,
    Emitter<ViolationState> emit,
  ) async {
    emit(ViolationLoading());
    try {
      // Get all active violations
      final result = await repository.getActiveViolations();
      result.fold(
        (failure) => emit(ViolationError('فشل في تحميل المخالفات')),
        (violations) {
          // Filter violations for the specific staff member
          // This is a temporary solution until we implement proper backend filtering
          final staffViolations = violations.where((v) => 
            v.reportedBy == event.staffId || 
            v.location.contains(event.staffId)
          ).toList();
          emit(StaffViolationsLoaded(staffViolations));
        },
      );
    } catch (e) {
      emit(ViolationError('حدث خطأ أثناء تحميل المخالفات'));
    }
  }
} 