import 'package:adminrocket/model/stock/stock.dart';
import 'package:hive/hive.dart';

part 'stock_hive.g.dart';

@HiveType(typeId: 9)
class StockHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? name;

  @HiveField(2)
  int? price;

  @HiveField(3)
  int? qty;

  @HiveField(4)
  String? type;

  @HiveField(5)
  String? unit;

  @HiveField(6)
  DateTime? createdAt;

  @HiveField(7)
  DateTime? updatedAt;

  StockHive({
    required this.id,
    this.name,
    this.price,
    this.qty,
    this.type,
    this.unit,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory StockHive.fromStock(Stock stock) {
    return StockHive(
      id: stock.id!,
      name: stock.name,
      price: stock.price,
      qty: stock.qty,
      type: stock.type,
      unit: stock.unit,
      createdAt: stock.createdAt,
      updatedAt: stock.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Stock toStock() {
    return Stock(
      id: id,
      name: name,
      price: price,
      qty: qty,
      type: type,
      unit: unit,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  StockHive copyWith({
    String? id,
    String? name,
    int? price,
    int? qty,
    String? type,
    String? unit,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StockHive(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      qty: qty ?? this.qty,
      type: type ?? this.type,
      unit: unit ?? this.unit,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt
    );
  }
}
