// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_stats_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserStatsAdapter extends TypeAdapter<UserStats> {
  @override
  final int typeId = 1;

  @override
  UserStats read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserStats(
      id: fields[0] as int,
      coins: fields[1] as int,
      depressionScore: fields[2] as double,
      burnoutScore: fields[3] as double,
      unlockedItems: (fields[4] as List?)?.cast<String>(),
      unlockedFurniture: (fields[8] as List?)?.cast<String>(),
      activeFurniture: (fields[9] as List?)?.cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserStats obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.coins)
      ..writeByte(2)
      ..write(obj.depressionScore)
      ..writeByte(3)
      ..write(obj.burnoutScore)
      ..writeByte(4)
      ..write(obj.unlockedItems)
      ..writeByte(8)
      ..write(obj.unlockedFurniture)
      ..writeByte(9)
      ..write(obj.activeFurniture);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserStatsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
