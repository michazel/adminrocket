part of 'stock_bloc.dart';

@freezed
class StockState with _$StockState {
  const factory StockState({
    @Default(null) Stock? stock,
    @Default([]) List<Stock> stocks,
    @Default([]) List<Stock> searchedStocks,
    @Default(StatusNow.initial) StatusNow status,
    @Default('') String message,
  }) = _StockState;

  factory StockState.initial() => const StockState();
}
