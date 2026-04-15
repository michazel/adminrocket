part of 'employee_bloc.dart';

@freezed
class EmployeeEvent with _$EmployeeEvent {
  const factory EmployeeEvent.onSearchUser({
    required String query,
    required List<User> users,
  }) = _OnSearchUser;

  const factory EmployeeEvent.onSelectedUserChange({
    final User? selectedUser
  }) = _OnSelectedUserChange;
}