import 'package:hive/hive.dart';

part 'user_stats_model.g.dart';

@HiveType(typeId: 1)
class UserStats extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  int coins;

  @HiveField(2)
  double depressionScore;

  @HiveField(3)
  double burnoutScore;

  @HiveField(4)
  List<String> unlockedItems;

  @HiveField(8)
  List<String> unlockedFurniture;

  @HiveField(9)
  List<String> activeFurniture;

  UserStats({
    this.id = 0,
    this.coins = 0,
    this.depressionScore = 0.0,
    this.burnoutScore = 0.0,
    List<String>? unlockedItems,
    List<String>? unlockedFurniture,
    List<String>? activeFurniture,
  })  : unlockedItems = unlockedItems ?? <String>[],
      unlockedFurniture = unlockedFurniture ?? <String>[],
      activeFurniture = activeFurniture ?? (unlockedFurniture ?? <String>[]);
}
