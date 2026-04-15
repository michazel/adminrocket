import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock.freezed.dart';
part 'stock.g.dart';

@freezed
class Stock with _$Stock {
  const factory Stock({
    String? id,
    String? name,
    int? price,
    int? qty,
    String? type,
    String? unit,
    DateTime? createdAt,
    DateTime? updatedAt
  }) = _Stock;

  factory Stock.fromJson(Map<String, dynamic> json) => _$StockFromJson(json);
}