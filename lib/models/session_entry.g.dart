// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_entry.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SessionEntryAdapter extends TypeAdapter<SessionEntry> {
  @override
  final int typeId = 0;

  @override
  SessionEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SessionEntry(
      date: fields[0] as DateTime,
      softStartTime: fields[1] as String,
      startTime: fields[2] as String,
      endTime: fields[3] as String,
      triggerType: fields[4] as String,
      mentalState: fields[5] as String,
      mood: fields[6] as String,
      duration: fields[7] as String,
      satisfaction: fields[8] as String,
      climaxed: fields[9] as bool,
      motivationAfter: fields[10] as String,
      regret: fields[11] as String,
      toolsUsed: fields[12] as String,
      stimulantsUsed: fields[13] as String,
      location: fields[14] as String,
      hydrationLevel: fields[15] as String,
      drugs: fields[16] as String,
      ssri: fields[17] as String,
      notes: fields[18] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SessionEntry obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.softStartTime)
      ..writeByte(2)
      ..write(obj.startTime)
      ..writeByte(3)
      ..write(obj.endTime)
      ..writeByte(4)
      ..write(obj.triggerType)
      ..writeByte(5)
      ..write(obj.mentalState)
      ..writeByte(6)
      ..write(obj.mood)
      ..writeByte(7)
      ..write(obj.duration)
      ..writeByte(8)
      ..write(obj.satisfaction)
      ..writeByte(9)
      ..write(obj.climaxed)
      ..writeByte(10)
      ..write(obj.motivationAfter)
      ..writeByte(11)
      ..write(obj.regret)
      ..writeByte(12)
      ..write(obj.toolsUsed)
      ..writeByte(13)
      ..write(obj.stimulantsUsed)
      ..writeByte(14)
      ..write(obj.location)
      ..writeByte(15)
      ..write(obj.hydrationLevel)
      ..writeByte(16)
      ..write(obj.drugs)
      ..writeByte(17)
      ..write(obj.ssri)
      ..writeByte(18)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
