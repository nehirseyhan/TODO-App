import 'dart:math';

import 'package:hive/hive.dart';

import '../../../core/logic/reward_calculator.dart';
import '../models/bad_habit_model.dart';
import '../models/good_habit_model.dart';
import '../models/todo_model.dart';
import '../models/user_stats_model.dart';

class DashboardRepository {
  DashboardRepository({
    required Box<GoodHabit> goodHabitBox,
    required Box<BadHabit> badHabitBox,
    required Box<Todo> todoBox,
    required Box<UserStats> userStatsBox,
  })  : _goodHabitBox = goodHabitBox,
        _badHabitBox = badHabitBox,
        _todoBox = todoBox,
        _userStatsBox = userStatsBox;

  final Box<GoodHabit> _goodHabitBox;
  final Box<BadHabit> _badHabitBox;
  final Box<Todo> _todoBox;
  final Box<UserStats> _userStatsBox;

  Future<UserStats> _ensureUserStats() async {
    final existing = _userStatsBox.get(0);
    if (existing != null) {
      return existing;
    }

    final fresh = UserStats(id: 0, coins: 0, depressionScore: 0.0, burnoutScore: 0.0);
    await _userStatsBox.put(0, fresh);
    return fresh;
  }

  Future<void> _adjustCoins(int delta) async {
    if (delta == 0) {
      return;
    }

    final stats = await _ensureUserStats();
    stats.coins = max(0, stats.coins + delta);
    await _userStatsBox.put(0, stats);
  }

  Future<void> createGoodHabit(String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return;
    }

    final habit = GoodHabit(name: trimmedName);
    final key = await _goodHabitBox.add(habit);
    habit.id = key;
    await _goodHabitBox.put(key, habit);
  }

  Future<void> updateGoodHabitCompletion({
    required int key,
    required double newPercentage,
  }) async {
    final habit = _goodHabitBox.get(key);
    if (habit == null) {
      return;
    }

    final oldCoins = calculateGoodHabitCoins(habit.dailyCompletionPercentage);
    final newCoins = calculateGoodHabitCoins(newPercentage);
    final delta = newCoins - oldCoins;

    habit.dailyCompletionPercentage = newPercentage;
    await _goodHabitBox.put(key, habit);
    await _adjustCoins(delta);
  }

  Future<void> createBadHabit({
    required String name,
    required int currentStreak,
    required double maxPercentageLimit,
    required double currentPercentage,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return;
    }

    final habit = BadHabit(
      name: trimmedName,
      currentStreak: max(0, currentStreak),
      maxPercentageLimit: maxPercentageLimit,
      monthlyAverages: [currentPercentage.clamp(0.0, 100.0)],
    );

    final key = await _badHabitBox.add(habit);
    habit.id = key;
    await _badHabitBox.put(key, habit);

    final penalty = calculateBadHabitPenalty(currentPercentage, maxPercentageLimit);
    await _adjustCoins(-penalty);
  }

  Future<void> createTodo({
    required String name,
    required DateTime deadline,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return;
    }

    final todo = Todo(name: trimmedName, deadline: deadline);
    final key = await _todoBox.add(todo);
    todo.id = key;
    await _todoBox.put(key, todo);
  }

  Future<void> setTodoCompleted({
    required int key,
    required bool completed,
  }) async {
    final todo = _todoBox.get(key);
    if (todo == null || todo.isCompleted == completed) {
      return;
    }

    if (completed) {
      final reward = calculateTodoCoins(true, todo.deadline);
      todo.isCompleted = true;
      todo.rewardCoins = reward;
      await _todoBox.put(key, todo);
      await _adjustCoins(reward);
      return;
    }

    final penalty = todo.rewardCoins;
    todo.isCompleted = false;
    todo.rewardCoins = 0;
    await _todoBox.put(key, todo);
    await _adjustCoins(-penalty);
  }

  Future<bool> buyFurnitureItem({
    required String itemId,
    required int price,
  }) async {
    final stats = await _ensureUserStats();
    if (stats.unlockedFurniture.contains(itemId)) {
      return true;
    }

    if (stats.coins < price) {
      return false;
    }

    stats.coins -= price;
    stats.unlockedFurniture = [...stats.unlockedFurniture, itemId];
    if (!stats.activeFurniture.contains(itemId)) {
      stats.activeFurniture = [...stats.activeFurniture, itemId];
    }
    await _userStatsBox.put(0, stats);
    return true;
  }

  Future<void> setFurnitureActive({
    required String itemId,
    required bool isActive,
  }) async {
    final stats = await _ensureUserStats();
    if (!stats.unlockedFurniture.contains(itemId)) {
      return;
    }

    final isCurrentlyActive = stats.activeFurniture.contains(itemId);
    if (isActive == isCurrentlyActive) {
      return;
    }

    if (isActive) {
      stats.activeFurniture = [...stats.activeFurniture, itemId];
    } else {
      stats.activeFurniture =
          stats.activeFurniture.where((id) => id != itemId).toList();
    }

    await _userStatsBox.put(0, stats);
  }
}