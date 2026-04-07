import 'package:hive/hive.dart';

part 'bad_habit_model.g.dart';

@HiveType(typeId: 3)
class BadHabit extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int currentStreak;

  @HiveField(3)
  double maxPercentageLimit;

  @HiveField(4)
  List<double> monthlyAverages;

  BadHabit({
    this.id = 0,
    required this.name,
    this.currentStreak = 0,
    required this.maxPercentageLimit,
    List<double>? monthlyAverages,
  }) : monthlyAverages = monthlyAverages ?? [];
}
