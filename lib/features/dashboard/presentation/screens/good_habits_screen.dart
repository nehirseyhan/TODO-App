import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/good_habit_model.dart';
import '../../providers/dashboard_providers.dart';
import '../widgets/dashboard_create_sheets.dart';
import '../widgets/coin_counter_action.dart';

const _lightBlue = Color.fromARGB(255, 1, 99, 212);
const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _goodBoxColor = Color.fromARGB(255, 171, 226, 255);
const _textBlack = Colors.black;

class GoodHabitsScreen extends ConsumerWidget {
  const GoodHabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goodHabitsAsync = ref.watch(goodHabitsProvider);
    final statsAsync = ref.watch(userStatsProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: Colors.white,
              title: const Text(
                'Good Habits',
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
              sliver: goodHabitsAsync.when(
                data: (habits) {
                  if (habits.isEmpty) {
                    return SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 64,
                              color: _lightBlue.withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No good habits yet',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Add one to track your daily progress.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: _darkPurple.withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => showGoodHabitSheet(context),
                              icon: const Icon(Icons.add),
                              label: const Text('Add Good Habit'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _lightBlue,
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
                          child: _GoodHabitTile(entry: habits[index]),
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
        onPressed: () => showGoodHabitSheet(context),
        backgroundColor: _lightBlue,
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

class _GoodHabitTile extends ConsumerStatefulWidget {
  const _GoodHabitTile({required this.entry});

  final BoxEntry<GoodHabit> entry;

  @override
  ConsumerState<_GoodHabitTile> createState() => _GoodHabitTileState();
}

class _GoodHabitTileState extends ConsumerState<_GoodHabitTile> {
  late double _value;

  @override
  void initState() {
    super.initState();
    _value = widget.entry.value.dailyCompletionPercentage;
  }

  @override
  void didUpdateWidget(covariant _GoodHabitTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entry.value.dailyCompletionPercentage !=
        widget.entry.value.dailyCompletionPercentage) {
      _value = widget.entry.value.dailyCompletionPercentage;
    }
  }

  @override
  Widget build(BuildContext context) {
    final habit = widget.entry.value;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: _goodBoxColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: _lightBlue, width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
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
                FilledButton.tonal(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: _lightBlue.withValues(alpha: 0.20),
                    foregroundColor: _textBlack,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    '${_value.toStringAsFixed(0)}%',
                    style: textTheme.labelLarge?.copyWith(color: _textBlack),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                showValueIndicator: ShowValueIndicator.onDrag,
                trackHeight: 4,
                activeTrackColor: _lightBlue,
                inactiveTrackColor: _lightBlue.withValues(alpha: 0.24),
                thumbColor: _lightBlue,
                overlayColor: _lightBlue.withValues(alpha: 0.2),
                valueIndicatorColor: _lightBlue,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
              ),
              child: Slider(
                value: _value,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${_value.toStringAsFixed(0)}%',
                onChanged: (value) {
                  setState(() {
                    _value = value;
                  });
                },
                onChangeEnd: (value) {
                  ref
                      .read(dashboardRepositoryProvider)
                      .updateGoodHabitCompletion(
                        key: widget.entry.key,
                        newPercentage: value,
                      );
                },
              ),
            ),
            LinearProgressIndicator(
              value: _value / 100,
              backgroundColor: _lightBlue.withValues(alpha: 0.25),
              color: _lightBlue,
              minHeight: 5,
              borderRadius: BorderRadius.circular(999),
            ),
          ],
        ),
      ),
    );
  }
}
