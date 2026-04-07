import 'package:hive/hive.dart';

part 'good_habit_model.g.dart';

@HiveType(typeId: 2)
class GoodHabit extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  double dailyCompletionPercentage;

  GoodHabit({
    this.id = 0,
    required this.name,
    this.dailyCompletionPercentage = 0.0,
  });
}
