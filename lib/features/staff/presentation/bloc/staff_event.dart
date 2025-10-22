import 'package:equatable/equatable.dart';
import '../../data/models/staff_model.dart';

abstract class StaffEvent extends Equatable {
  const StaffEvent();

  @override
  List<Object> get props => [];
}

class LoadStaffList extends StaffEvent {}

class AddStaff extends StaffEvent {
  final StaffModel staff;

  const AddStaff(this.staff);

  @override
  List<Object> get props => [staff];
}

class UpdateStaff extends StaffEvent {
  final StaffModel staff;

  const UpdateStaff(this.staff);

  @override
  List<Object> get props => [staff];
}

class DeleteStaff extends StaffEvent {
  final String staffId;

  const DeleteStaff(this.staffId);

  @override
  List<Object> get props => [staffId];
}

class FilterStaff extends StaffEvent {
  final String query;
  final String? department;
  final bool? isActive;

  const FilterStaff({
    required this.query,
    this.department,
    this.isActive,
  });

  @override
  List<Object> get props => [query, department ?? '', isActive ?? false];
} 
