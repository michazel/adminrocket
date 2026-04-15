// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HolidayHiveAdapter extends TypeAdapter<HolidayHive> {
  @override
  final int typeId = 2;

  @override
  HolidayHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HolidayHive(
      id: fields[0] as String,
      title: fields[1] as String?,
      desc: fields[2] as String?,
      dateFrom: fields[3] as DateTime?,
      dateUntil: fields[4] as DateTime?,
      timeFrom: fields[5] as DateTime?,
      timeUntil: fields[6] as DateTime?,
      createdAt: fields[7] as DateTime?,
      updatedAt: fields[8] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, HolidayHive obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.desc)
      ..writeByte(3)
      ..write(obj.dateFrom)
      ..writeByte(4)
      ..write(obj.dateUntil)
      ..writeByte(5)
      ..write(obj.timeFrom)
      ..writeByte(6)
      ..write(obj.timeUntil)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HolidayHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
