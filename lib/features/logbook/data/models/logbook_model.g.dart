// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logbook_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LogbookModelAdapter extends TypeAdapter<LogbookModel> {
  @override
  final int typeId = 0;

  @override
  LogbookModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LogbookModel(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      aircraftType: fields[2] as String,
      registration: fields[3] as String,
      routeFrom: fields[4] as String,
      routeTo: fields[5] as String,
      totalTime: fields[6] as double,
      picName: fields[7] as String,
      remarks: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, LogbookModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.aircraftType)
      ..writeByte(3)
      ..write(obj.registration)
      ..writeByte(4)
      ..write(obj.routeFrom)
      ..writeByte(5)
      ..write(obj.routeTo)
      ..writeByte(6)
      ..write(obj.totalTime)
      ..writeByte(7)
      ..write(obj.picName)
      ..writeByte(8)
      ..write(obj.remarks);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LogbookModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
