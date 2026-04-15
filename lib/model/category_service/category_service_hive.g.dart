// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_service_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CategoryServiceHiveAdapter extends TypeAdapter<CategoryServiceHive> {
  @override
  final int typeId = 4;

  @override
  CategoryServiceHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CategoryServiceHive(
      id: fields[0] as String,
      category: fields[1] as String?,
      choose: fields[2] as String?,
      isMandatory: fields[3] as bool?,
      createdAt: fields[4] as DateTime?,
      updatedAt: fields[5] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, CategoryServiceHive obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.category)
      ..writeByte(2)
      ..write(obj.choose)
      ..writeByte(3)
      ..write(obj.isMandatory)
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
      other is CategoryServiceHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
