part of 'getter_bloc.dart';

@freezed
class GetterState with _$GetterState {
  const factory GetterState({
    @Default([]) List<User> users,
    @Default([]) List<User> searchedUsers,
    @Default(StatusNow.initial) StatusNow status,
    @Default('') String message,
  }) = _GetterState;

  factory GetterState.initial() => const GetterState();
}
