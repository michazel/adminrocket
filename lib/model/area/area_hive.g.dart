// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AreaHiveAdapter extends TypeAdapter<AreaHive> {
  @override
  final int typeId = 5;

  @override
  AreaHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AreaHive(
      id: fields[0] as String,
      name: fields[1] as String?,
      desc: fields[2] as String?,
      isActive: fields[3] as bool?,
      allowedCategories: (fields[4] as List?)?.cast<String>(),
      createdAt: fields[5] as DateTime?,
      updatedAt: fields[6] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, AreaHive obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.isActive)
      ..writeByte(4)
      ..write(obj.allowedCategories)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AreaHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
