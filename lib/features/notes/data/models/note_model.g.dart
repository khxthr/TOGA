// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NoteModelAdapter extends TypeAdapter<NoteModel> {
  @override
  final int typeId = 1;

  @override
  NoteModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NoteModel(
      id: fields[0] as String,
      title: fields[1] as String,
      content: fields[2] as String,
      createdAt: fields[3] as DateTime,
      syncStatus: fields[4] as NoteSyncStatus,
    );
  }

  @override
  void write(BinaryWriter writer, NoteModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.content)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.syncStatus);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NoteModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NoteSyncStatusAdapter extends TypeAdapter<NoteSyncStatus> {
  @override
  final int typeId = 2;

  @override
  NoteSyncStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return NoteSyncStatus.pending;
      case 1:
        return NoteSyncStatus.syncing;
      case 2:
        return NoteSyncStatus.synced;
      case 3:
        return NoteSyncStatus.failed;
      default:
        return NoteSyncStatus.pending;
    }
  }

  @override
  void write(BinaryWriter writer, NoteSyncStatus obj) {
    switch (obj) {
      case NoteSyncStatus.pending:
        writer.writeByte(0);
        break;
      case NoteSyncStatus.syncing:
        writer.writeByte(1);
        break;
      case NoteSyncStatus.synced:
        writer.writeByte(2);
        break;
      case NoteSyncStatus.failed:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NoteSyncStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
