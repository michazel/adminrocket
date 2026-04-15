part of 'stock_bloc.dart';

@freezed
class StockEvent with _$StockEvent {
  const factory StockEvent.onAddStock({
    final Stock? stock
  }) = _OnAddStock;

  const factory StockEvent.onEditStock({
    final Stock? stock
  }) = _OnEditStock;

  const factory StockEvent.onSearchStock({
    required String query,
  }) = _OnSearchStock;

  const factory StockEvent.onResetStatus() = _OnResetStatus;

  const factory StockEvent.onLoad() = _OnLoad;

  const factory StockEvent.onLoadAndWait({
    required Completer<void> completer,
  }) = _OnLoadAndWait;
}