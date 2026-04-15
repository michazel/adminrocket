// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CarHiveAdapter extends TypeAdapter<CarHive> {
  @override
  final int typeId = 7;

  @override
  CarHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CarHive(
      id: fields[0] as String,
      userId: fields[1] as String?,
      plate: fields[2] as String?,
      brand: fields[3] as String?,
      color: fields[4] as String?,
      size: fields[5] as String?,
      createdAt: fields[6] as DateTime?,
      updatedAt: fields[7] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, CarHive obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.plate)
      ..writeByte(3)
      ..write(obj.brand)
      ..writeByte(4)
      ..write(obj.color)
      ..writeByte(5)
      ..write(obj.size)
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
      other is CarHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
