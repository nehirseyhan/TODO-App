import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class AvatarModel extends HiveObject {
  @HiveField(0)
  String gender;

  @HiveField(1)
  String skinColor;

  @HiveField(2)
  String eyeColor;

  @HiveField(3)
  String hairColor;

  AvatarModel({
    required this.gender,
    required this.skinColor,
    required this.eyeColor,
    required this.hairColor,
  });

  factory AvatarModel.defaultAvatar() {
    return AvatarModel(
      gender: 'Neutral',
      skinColor: 'Light',
      eyeColor: 'Brown',
      hairColor: 'Black',
    );
  }
}
