// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ShopHiveAdapter extends TypeAdapter<ShopHive> {
  @override
  final int typeId = 1;

  @override
  ShopHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ShopHive(
      id: fields[0] as String,
      address: fields[1] as String?,
      email: fields[3] as String?,
      phone: fields[2] as String?,
      createdAt: fields[4] as DateTime?,
      updatedAt: fields[5] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ShopHive obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.address)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShopHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
