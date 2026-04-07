import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../data/dashboard_repository.dart';
import '../models/bad_habit_model.dart';
import '../models/good_habit_model.dart';
import '../models/todo_model.dart';
import '../models/user_stats_model.dart';

class BoxEntry<T> {
  const BoxEntry({required this.key, required this.value});

  final int key;
  final T value;
}

final goodHabitBoxProvider = Provider<Box<GoodHabit>>((ref) {
  return Hive.box<GoodHabit>('goodHabitsBox');
});

final badHabitBoxProvider = Provider<Box<BadHabit>>((ref) {
  return Hive.box<BadHabit>('badHabitsBox');
});

final todoBoxProvider = Provider<Box<Todo>>((ref) {
  return Hive.box<Todo>('todosBox');
});

final userStatsBoxProvider = Provider<Box<UserStats>>((ref) {
  return Hive.box<UserStats>('userStatsBox');
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(
    goodHabitBox: ref.watch(goodHabitBoxProvider),
    badHabitBox: ref.watch(badHabitBoxProvider),
    todoBox: ref.watch(todoBoxProvider),
    userStatsBox: ref.watch(userStatsBoxProvider),
  );
});

final goodHabitsProvider = StreamProvider<List<BoxEntry<GoodHabit>>>((ref) {
  final box = ref.watch(goodHabitBoxProvider);
  return _watchBoxEntries(box);
});

final badHabitsProvider = StreamProvider<List<BoxEntry<BadHabit>>>((ref) {
  final box = ref.watch(badHabitBoxProvider);
  return _watchBoxEntries(box);
});

final todosProvider = StreamProvider<List<BoxEntry<Todo>>>((ref) {
  final box = ref.watch(todoBoxProvider);
  return _watchBoxEntries(box);
});

final userStatsProvider = StreamProvider<UserStats>((ref) {
  final box = ref.watch(userStatsBoxProvider);
  return _watchUserStats(box);
});

Stream<List<BoxEntry<T>>> _watchBoxEntries<T>(Box<T> box) async* {
  yield _readEntries(box);
  await for (final _ in box.watch()) {
    yield _readEntries(box);
  }
}

List<BoxEntry<T>> _readEntries<T>(Box<T> box) {
  return box.keys.whereType<int>().fold<List<BoxEntry<T>>>([], (entries, key) {
    final value = box.get(key);
    if (value != null) {
      entries.add(BoxEntry<T>(key: key, value: value));
    }
    return entries;
  })
    ..sort((left, right) => left.key.compareTo(right.key));
}

Stream<UserStats> _watchUserStats(Box<UserStats> box) async* {
  yield box.get(0) ?? UserStats();
  await for (final _ in box.watch(key: 0)) {
    yield box.get(0) ?? UserStats();
  }
}