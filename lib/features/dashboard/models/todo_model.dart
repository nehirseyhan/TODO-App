import 'package:hive/hive.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 4)
class Todo extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  DateTime deadline;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  int rewardCoins;

  Todo({
    this.id = 0,
    required this.name,
    required this.deadline,
    this.isCompleted = false,
    this.rewardCoins = 0,
  });
}
