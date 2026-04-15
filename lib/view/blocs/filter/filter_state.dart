part of 'filter_bloc.dart';

@freezed
class FilterState with _$FilterState {
  const factory FilterState({
    @Default('Semua') String? selectedType,
    @Default({}) Set<String>? selectedServices,
    @Default(null) PickerDateRange? selectedDate,
    @Default(0) int? mode,
    @Default('Small') String? selectedSize,
  }) = _FilterState;

  factory FilterState.initial() => const FilterState();
}
