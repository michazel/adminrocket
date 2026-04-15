// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ServiceHiveAdapter extends TypeAdapter<ServiceHive> {
  @override
  final int typeId = 6;

  @override
  ServiceHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ServiceHive(
      id: fields[0] as String,
      categoryId: fields[1] as String?,
      name: fields[2] as String?,
      duration: fields[3] as int?,
      point: fields[4] as int?,
      isRedeem: fields[5] as bool?,
      isCompliment: fields[6] as bool?,
      price: (fields[7] as Map?)?.cast<String, int>(),
      createdAt: fields[8] as DateTime?,
      updatedAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ServiceHive obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.categoryId)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.duration)
      ..writeByte(4)
      ..write(obj.point)
      ..writeByte(5)
      ..write(obj.isRedeem)
      ..writeByte(6)
      ..write(obj.isCompliment)
      ..writeByte(7)
      ..write(obj.price)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ServiceHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
