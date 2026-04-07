// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'good_habit_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GoodHabitAdapter extends TypeAdapter<GoodHabit> {
  @override
  final int typeId = 2;

  @override
  GoodHabit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GoodHabit(
      id: fields[0] as int,
      name: fields[1] as String,
      dailyCompletionPercentage: fields[2] as double,
    );
  }

  @override
  void write(BinaryWriter writer, GoodHabit obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.dailyCompletionPercentage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoodHabitAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
