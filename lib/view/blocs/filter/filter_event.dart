part of 'filter_bloc.dart';

@freezed
class FilterEvent with _$FilterEvent {
  const factory FilterEvent.onTypeChange({
    final String? type
  }) = _OnTypeChange;

  const factory FilterEvent.onSizeChange({
    final String? size
  }) = _OnSizeChange;

  const factory FilterEvent.onServiceChange({
    final String? service
  }) = _OnServiceChange;

  const factory FilterEvent.onSelectedDateChange({
    final PickerDateRange? selectedDate,
  }) = _OnSelectedDateChange;

  const factory FilterEvent.onSelectedModeChange({
    final int? mode,
  }) = _OnSelectedModeChange;

  const factory FilterEvent.onReset() = _OnReset;
}