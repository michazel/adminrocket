part of 'setting_bloc.dart';

@freezed
class SettingState with _$SettingState {
  const factory SettingState({
    @Default([]) List<Car> cars,
    @Default(null) User? user,
    @Default(null) Shop? shop,
    @Default(null) Holiday? holiday,
    @Default([]) List<Schedule> schedules,
    @Default([]) List<Schedule> originalSchedules,
    @Default([]) List<Holiday> holidays,
    @Default({}) Set<String> holidayIds,
    @Default(StatusNow.initial) StatusNow status,
    @Default('') String message,
  }) = _SettingState;

  factory SettingState.initial() => const SettingState();
}
