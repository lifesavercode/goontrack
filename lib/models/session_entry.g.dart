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
      startTime: fields[1] as String,
      endTime: fields[2] as String,
      triggerType: fields[3] as String,
      mentalState: fields[4] as String,
      mood: fields[5] as String,
      duration: fields[6] as String,
      satisfaction: fields[7] as String,
      climaxed: fields[8] as bool,
      motivationAfter: fields[9] as String,
      regret: fields[10] as String,
      toolsUsed: fields[11] as String,
      location: fields[12] as String,
      hydrationLevel: fields[13] as String,
      drugs: fields[14] as String,
      ssriUsage: fields[15] as String,
      notes: fields[16] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SessionEntry obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.startTime)
      ..writeByte(2)
      ..write(obj.endTime)
      ..writeByte(3)
      ..write(obj.triggerType)
      ..writeByte(4)
      ..write(obj.mentalState)
      ..writeByte(5)
      ..write(obj.mood)
      ..writeByte(6)
      ..write(obj.duration)
      ..writeByte(7)
      ..write(obj.satisfaction)
      ..writeByte(8)
      ..write(obj.climaxed)
      ..writeByte(9)
      ..write(obj.motivationAfter)
      ..writeByte(10)
      ..write(obj.regret)
      ..writeByte(11)
      ..write(obj.toolsUsed)
      ..writeByte(12)
      ..write(obj.location)
      ..writeByte(13)
      ..write(obj.hydrationLevel)
      ..writeByte(14)
      ..write(obj.drugs)
      ..writeByte(15)
      ..write(obj.ssriUsage)
      ..writeByte(16)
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
