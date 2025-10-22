import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_staff_list.dart';
import '../../domain/usecases/get_staff_by_id.dart';
import '../../domain/usecases/add_staff.dart';
import '../../domain/usecases/update_staff.dart';
import '../../domain/usecases/delete_staff.dart';
import '../../domain/usecases/update_staff_performance.dart';
import '../../domain/usecases/update_staff_schedule.dart';
import 'staff_event.dart';
import 'staff_state.dart';

class StaffBloc extends Bloc<StaffEvent, StaffState> {
  final GetStaffListUseCase getStaffList;
  final GetStaffByIdUseCase getStaffById;
  final AddStaffUseCase addStaff;
  final UpdateStaffUseCase updateStaff;
  final DeleteStaffUseCase deleteStaff;
  final UpdateStaffPerformanceUseCase updateStaffPerformance;
  final UpdateStaffScheduleUseCase updateStaffSchedule;

  StaffBloc({
    required this.getStaffList,
    required this.getStaffById,
    required this.addStaff,
    required this.updateStaff,
    required this.deleteStaff,
    required this.updateStaffPerformance,
    required this.updateStaffSchedule,
  }) : super(StaffInitial()) {
    on<LoadStaffList>(_onLoadStaffList);
    on<AddStaff>(_onAddStaff);
    on<UpdateStaff>(_onUpdateStaff);
    on<DeleteStaff>(_onDeleteStaff);
    on<FilterStaff>(_onFilterStaff);
  }

  Future<void> _onLoadStaffList(LoadStaffList event, Emitter<StaffState> emit) async {
    emit(StaffLoading());
    final result = await getStaffList(NoParams());
    result.fold(
      (failure) => emit(StaffError(failure.message)),
      (staffList) => emit(StaffListLoaded(staffList)),
    );
  }

  Future<void> _onAddStaff(AddStaff event, Emitter<StaffState> emit) async {
    emit(StaffLoading());
    final result = await addStaff(event.staff);
    result.fold(
      (failure) => emit(StaffError(failure.message)),
      (staff) => emit(StaffSuccess('تم إضافة الموظف بنجاح')),
    );
  }

  Future<void> _onUpdateStaff(UpdateStaff event, Emitter<StaffState> emit) async {
    emit(StaffLoading());
    final result = await updateStaff(event.staff);
    result.fold(
      (failure) => emit(StaffError(failure.message)),
      (staff) => emit(StaffSuccess('تم تحديث بيانات الموظف بنجاح')),
    );
  }

  Future<void> _onDeleteStaff(DeleteStaff event, Emitter<StaffState> emit) async {
    emit(StaffLoading());
    final result = await deleteStaff(DeleteStaffParams(id: event.staffId));
    result.fold(
      (failure) => emit(StaffError(failure.message)),
      (_) => emit(StaffSuccess('تم حذف الموظف بنجاح')),
    );
  }

  Future<void> _onFilterStaff(FilterStaff event, Emitter<StaffState> emit) async {
    // TODO: Implement staff filtering
  }
} 
