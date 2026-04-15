part of 'setting_bloc.dart';

@freezed
class SettingEvent with _$SettingEvent {
  const factory SettingEvent.onRegister({
    final User? user,
    final bool? isNew
  }) = _OnRegister;

  const factory SettingEvent.onAddCar({
    final Car? car,
    final String? phone
  }) = _OnAddCar;

  const factory SettingEvent.onEditProfile({
    final User? user
  }) = _OnEditProfile;

  const factory SettingEvent.onEditShop({
    final Shop? shop
  }) = _OnEditShop;

  const factory SettingEvent.onSaveSchedules({
    final List<Schedule>? schedules
  }) = _OnSaveSchedules;

  const factory SettingEvent.onAddHoliday({
    final Holiday? holiday
  }) = _OnAddHoliday;

  const factory SettingEvent.onEditHoliday({
    final Holiday? holiday
  }) = _OnEditHoliday;

  const factory SettingEvent.onHolidayIdsChange({
    final String? id
  }) = _OnHolidayIdsChange;

  const factory SettingEvent.onLoadSetting({
    String? keycloakId
  }) = _OnLoadSetting;
  
  const factory SettingEvent.onLoadAndWait({
    required Completer<void> completer,
    required String keycloakId
  }) = _OnLoadAndWait;

  const factory SettingEvent.onEditSchedules() = _OnEditSchedules;
  
  const factory SettingEvent.onDeleteHoliday() = _OnDeleteHoliday;

  const factory SettingEvent.onResetHolidayIds() = _OnResetHolidayIds;

  const factory SettingEvent.onResetStatus() = _OnResetStatus;

  const factory SettingEvent.onReset() = _OnReset;
}