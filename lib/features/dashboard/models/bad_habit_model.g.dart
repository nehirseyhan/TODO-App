// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bad_habit_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BadHabitAdapter extends TypeAdapter<BadHabit> {
  @override
  final int typeId = 3;

  @override
  BadHabit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BadHabit(
      id: fields[0] as int,
      name: fields[1] as String,
      currentStreak: fields[2] as int,
      maxPercentageLimit: fields[3] as double,
      monthlyAverages: (fields[4] as List?)?.cast<double>(),
    );
  }

  @override
  void write(BinaryWriter writer, BadHabit obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.currentStreak)
      ..writeByte(3)
      ..write(obj.maxPercentageLimit)
      ..writeByte(4)
      ..write(obj.monthlyAverages);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BadHabitAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
