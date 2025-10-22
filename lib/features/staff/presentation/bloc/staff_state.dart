import 'package:equatable/equatable.dart';
import '../../data/models/staff_model.dart';

abstract class StaffState extends Equatable {
  const StaffState();

  @override
  List<Object> get props => [];
}

class StaffInitial extends StaffState {}

class StaffLoading extends StaffState {}

class StaffSuccess extends StaffState {
  final String message;

  const StaffSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class StaffError extends StaffState {
  final String message;

  const StaffError(this.message);

  @override
  List<Object> get props => [message];
}

class StaffListLoaded extends StaffState {
  final List<StaffModel> staffList;

  const StaffListLoaded(this.staffList);

  @override
  List<Object> get props => [staffList];
}

class StaffLoaded extends StaffState {
  final StaffModel staff;

  const StaffLoaded(this.staff);

  @override
  List<Object> get props => [staff];
}

class StaffAdded extends StaffState {
  final StaffModel staff;

  const StaffAdded(this.staff);

  @override
  List<Object> get props => [staff];
}

class StaffUpdated extends StaffState {
  final StaffModel staff;

  const StaffUpdated(this.staff);

  @override
  List<Object> get props => [staff];
}

class StaffDeleted extends StaffState {
  final String staffId;

  const StaffDeleted(this.staffId);

  @override
  List<Object> get props => [staffId];
} 
