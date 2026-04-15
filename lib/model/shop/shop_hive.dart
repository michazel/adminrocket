import 'package:adminrocket/model/shop/shop.dart';
import 'package:hive/hive.dart';

part 'shop_hive.g.dart';

@HiveType(typeId: 1)
class ShopHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? address;

  @HiveField(2)
  String? phone;

  @HiveField(3)
  String? email;

  @HiveField(4)
  DateTime? createdAt;

  @HiveField(5)
  DateTime? updatedAt;

  ShopHive({
    required this.id,
    this.address,
    this.email,
    this.phone,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory ShopHive.fromShop(Shop shop) {
    return ShopHive(
      id: shop.id!,
      address: shop.address,
      email: shop.email,
      phone: shop.phone,
      createdAt: shop.createdAt,
      updatedAt: shop.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Shop toShop() {
    return Shop(
      id: id,
      address: address,
      email: email,
      phone: phone,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  ShopHive copyWith({
    String? id,
    String? address,
    String? phone,
    String? email,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return ShopHive(
      id: id ?? this.id,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
