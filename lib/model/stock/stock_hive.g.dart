// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StockHiveAdapter extends TypeAdapter<StockHive> {
  @override
  final int typeId = 9;

  @override
  StockHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StockHive(
      id: fields[0] as String,
      name: fields[1] as String?,
      price: fields[2] as int?,
      qty: fields[3] as int?,
      type: fields[4] as String?,
      unit: fields[5] as String?,
      createdAt: fields[6] as DateTime?,
      updatedAt: fields[7] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, StockHive obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.qty)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.unit)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
