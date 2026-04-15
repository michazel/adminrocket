part of 'employee_bloc.dart';

@freezed
class EmployeeState with _$EmployeeState {
  const factory EmployeeState({
    @Default([]) List<User> searchedUsers,
    @Default(null) User? selectedUser,
    @Default(StatusNow.initial) StatusNow status,
    @Default('') String message,
  }) = _EmployeeState;

  factory EmployeeState.initial() => const EmployeeState();
}
