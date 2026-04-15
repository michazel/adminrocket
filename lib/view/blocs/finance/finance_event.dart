part of 'finance_bloc.dart';

@freezed
class FinanceEvent with _$FinanceEvent {
  const factory FinanceEvent.onDateChange({
    final DateTime? date
  }) = _OnDateChange;

  const factory FinanceEvent.onTimeChange({
    final DateTime? time
  }) = _OnTimeChange;

  const factory FinanceEvent.onSourceChange({
    final String? source
  }) = _OnSourceChange;

  const factory FinanceEvent.onCategoryChange({
    final String? category
  }) = _OnCategoryChange;

  const factory FinanceEvent.onSelectedDateChange({
    final PickerDateRange? selectedDate,
  }) = _OnSelectedDateChange;

  const factory FinanceEvent.onFinanceChange({
    final int? price,
    final String? subCategory,
    final String? subSource
  }) = _OnFinanceChange;
}