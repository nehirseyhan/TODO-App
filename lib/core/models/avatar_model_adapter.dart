import 'package:hive/hive.dart';
import 'avatar_model.dart';

class AvatarModelAdapter extends TypeAdapter<AvatarModel> {
  @override
  final int typeId = 0;

  @override
  AvatarModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AvatarModel(
      gender: fields[0] as String,
      skinColor: fields[1] as String,
      eyeColor: fields[2] as String,
      hairColor: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AvatarModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.gender)
      ..writeByte(1)
      ..write(obj.skinColor)
      ..writeByte(2)
      ..write(obj.eyeColor)
      ..writeByte(3)
      ..write(obj.hairColor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AvatarModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
