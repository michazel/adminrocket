part of 'finance_bloc.dart';

@freezed
class FinanceState with _$FinanceState {
  const factory FinanceState({
    @Default(null) PickerDateRange? selectedDate,
    @Default(null) DateTime? date,
    @Default(null) DateTime? time,
    @Default(null) String? selectedSource,
    @Default(null) String? selectedCategory,
    @Default(null) String? subCategory,
    @Default(null) String? subSource,
    @Default(null) int? price,
  }) = _FinanceState;

  factory FinanceState.initial() => const FinanceState();
}