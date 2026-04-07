import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/bad_habit_model.dart';
import '../../providers/dashboard_providers.dart';
import '../widgets/dashboard_create_sheets.dart';
import '../widgets/coin_counter_action.dart';

const _warningMagenta = Color(0xFFAD1457);
const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _badBoxColor = Color.fromARGB(255, 240, 129, 157);
const _textBlack = Colors.black;

class BadHabitsScreen extends ConsumerWidget {
  const BadHabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badHabitsAsync = ref.watch(badHabitsProvider);
    final statsAsync = ref.watch(userStatsProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: Colors.white,
              title: const Text(
                'Bad Habits',
                style: TextStyle(
                  color: _darkPurple,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: false,
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: statsAsync.when(
                    data: (stats) => CoinCounterAction(coins: stats.coins),
                    loading: () => const SizedBox(height: 34, width: 34),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: badHabitsAsync.when(
                data: (habits) {
                  if (habits.isEmpty) {
                    return SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.warning_outlined,
                              size: 64,
                              color: _warningMagenta.withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No bad habits yet',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Add one to monitor streak and monthly pressure.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: _darkPurple.withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => showBadHabitSheet(context),
                              icon: const Icon(Icons.add),
                              label: const Text('Add Bad Habit'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _warningMagenta,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _BadHabitCard(
                            habit: habits.toList()[index].value,
                          ),
                        );
                      },
                      childCount: habits.length,
                    ),
                  );
                },
                loading: () => const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (error, _) => SliverFillRemaining(
                  child: Center(
                    child: Text('Error: ${error.toString()}'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showBadHabitSheet(context),
        backgroundColor: _warningMagenta,
        elevation: 8,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class _BadHabitCard extends StatelessWidget {
  const _BadHabitCard({required this.habit});

  final BadHabit habit;

  @override
  Widget build(BuildContext context) {
    final currentPercentage = habit.monthlyAverages.isEmpty
        ? 0.0
        : habit.monthlyAverages.last;
    final overLimit = currentPercentage > habit.maxPercentageLimit;
    final limitRemaining = (habit.maxPercentageLimit - currentPercentage).clamp(
      0.0,
      100.0,
    );
    final overBy = currentPercentage - habit.maxPercentageLimit;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: _badBoxColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: _warningMagenta, width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    habit.name,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _textBlack,
                    ),
                  ),
                ),
                Icon(
                  overLimit ? Icons.trending_up_rounded : Icons.shield_outlined,
                  color: _warningMagenta,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _MetricChip(
                  label: 'Streak',
                  value: '${habit.currentStreak}d',
                  borderColor: _warningMagenta,
                ),
                _MetricChip(
                  label: 'Now',
                  value: '${currentPercentage.toStringAsFixed(0)}%',
                  borderColor: _warningMagenta,
                ),
                _MetricChip(
                  label: 'Limit',
                  value: '${habit.maxPercentageLimit.toStringAsFixed(0)}%',
                  borderColor: _warningMagenta,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              overLimit
                  ? 'Above the limit by ${overBy.toStringAsFixed(0)}%'
                  : 'Remaining room ${limitRemaining.toStringAsFixed(0)}%',
              style: textTheme.bodyMedium?.copyWith(color: _textBlack),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: (currentPercentage / 100).clamp(0.0, 1.0),
                minHeight: 7,
                backgroundColor: _warningMagenta.withValues(alpha: 0.25),
                color: _warningMagenta,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.label,
    required this.value,
    required this.borderColor,
  });

  final String label;
  final String value;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Chip(
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: borderColor.withValues(alpha: 0.7)),
      backgroundColor: borderColor.withValues(alpha: 0.10),
      label: Text(
        '$label: $value',
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: _textBlack),
      ),
    );
  }
}
