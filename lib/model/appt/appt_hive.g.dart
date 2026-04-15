// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appt_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ApptHiveAdapter extends TypeAdapter<ApptHive> {
  @override
  final int typeId = 8;

  @override
  ApptHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ApptHive(
      id: fields[0] as String,
      branchId: fields[1] as String?,
      user: fields[2] as UserHive?,
      slotKeys: (fields[3] as List?)?.cast<String>(),
      services: (fields[4] as List?)?.cast<ServiceHive>(),
      areas: (fields[5] as List?)?.cast<AreaHive>(),
      car: fields[6] as CarHive?,
      shift: fields[7] as String?,
      statusAppt: fields[8] as String?,
      statusPayment: fields[9] as String?,
      getPoint: fields[10] as int?,
      usedPoint: fields[11] as int?,
      paymentMethod: fields[12] as String?,
      paymentName: fields[13] as String?,
      redeem: fields[14] as int?,
      compliment: fields[15] as int?,
      totalPrice: fields[16] as int?,
      note: fields[17] as String?,
      createdAt: fields[18] as DateTime?,
      datePayment: fields[19] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ApptHive obj) {
    writer
      ..writeByte(20)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.branchId)
      ..writeByte(2)
      ..write(obj.user)
      ..writeByte(3)
      ..write(obj.slotKeys)
      ..writeByte(4)
      ..write(obj.services)
      ..writeByte(5)
      ..write(obj.areas)
      ..writeByte(6)
      ..write(obj.car)
      ..writeByte(7)
      ..write(obj.shift)
      ..writeByte(8)
      ..write(obj.statusAppt)
      ..writeByte(9)
      ..write(obj.statusPayment)
      ..writeByte(10)
      ..write(obj.getPoint)
      ..writeByte(11)
      ..write(obj.usedPoint)
      ..writeByte(12)
      ..write(obj.paymentMethod)
      ..writeByte(13)
      ..write(obj.paymentName)
      ..writeByte(14)
      ..write(obj.redeem)
      ..writeByte(15)
      ..write(obj.compliment)
      ..writeByte(16)
      ..write(obj.totalPrice)
      ..writeByte(17)
      ..write(obj.note)
      ..writeByte(18)
      ..write(obj.createdAt)
      ..writeByte(19)
      ..write(obj.datePayment);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApptHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
