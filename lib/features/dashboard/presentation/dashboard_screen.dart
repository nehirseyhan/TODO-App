import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/bad_habit_model.dart';
import '../models/good_habit_model.dart';
import '../models/todo_model.dart';
import '../providers/dashboard_providers.dart';
import 'widgets/dashboard_create_sheets.dart';

const _bgSalmon = Colors.white;
const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _lightBlue = Color.fromARGB(255, 1, 99, 212);
const _warningMagenta = Color(0xFFAD1457);
const _goodBoxColor = Color.fromARGB(255, 171, 226, 255);
const _badBoxColor = Color.fromARGB(255, 240, 129, 157);
const _todoBoxColor = Color.fromARGB(255, 231, 175, 255);
const _textBlack = Colors.black;

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goodHabitsAsync = ref.watch(goodHabitsProvider);
    final badHabitsAsync = ref.watch(badHabitsProvider);
    final todosAsync = ref.watch(todosProvider);
    final statsAsync = ref.watch(userStatsProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: _bgSalmon,
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: statsAsync.when(
                    data: (stats) => _CoinsActionChip(coins: stats.coins),
                    loading: () => const SizedBox(height: 34, width: 34),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _SectionHeader(
                    title: 'Good Habits',
                    accentColor: _lightBlue,
                    actionIcon: Icons.add_circle_outline,
                    onActionPressed: () => showGoodHabitSheet(context),
                  ),
                  const SizedBox(height: 8),
                  goodHabitsAsync.when(
                    data: (habits) {
                      if (habits.isEmpty) {
                        return _CompactEmptyState(
                          title: 'No good habits yet',
                          message: 'Add one to track your daily progress.',
                          actionIcon: Icons.add,
                          accentColor: _lightBlue,
                          onActionPressed: () => showGoodHabitSheet(context),
                        );
                      }

                      return Column(
                        children: habits
                            .map(
                              (entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _GoodHabitTile(entry: entry),
                              ),
                            )
                            .toList(),
                      );
                    },
                    loading: () => const _LoadingCard(),
                    error: (error, _) => _ErrorCard(message: error.toString()),
                  ),
                  const SizedBox(height: 24),
                  _SectionHeader(
                    title: 'Todo List',
                    accentColor: _darkPurple,
                    actionIcon: Icons.add_task,
                    onActionPressed: () => showTodoSheet(context),
                  ),
                  const SizedBox(height: 8),
                  todosAsync.when(
                    data: (todos) {
                      if (todos.isEmpty) {
                        return _CompactEmptyState(
                          title: 'No todos yet',
                          message:
                              'Create a task with a deadline to get started.',
                          actionIcon: Icons.add_task,
                          accentColor: _darkPurple,
                          onActionPressed: () => showTodoSheet(context),
                        );
                      }

                      return Column(
                        children: todos
                            .map(
                              (entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _TodoTile(entry: entry),
                              ),
                            )
                            .toList(),
                      );
                    },
                    loading: () => const _LoadingCard(),
                    error: (error, _) => _ErrorCard(message: error.toString()),
                  ),
                  const SizedBox(height: 24),
                  _SectionHeader(
                    title: 'Bad Habits',
                    accentColor: _warningMagenta,
                    actionIcon: Icons.add_circle_outline,
                    onActionPressed: () => showBadHabitSheet(context),
                  ),
                  const SizedBox(height: 8),
                  badHabitsAsync.when(
                    data: (habits) {
                      if (habits.isEmpty) {
                        return _CompactEmptyState(
                          title: 'No bad habits yet',
                          message:
                              'Add one to monitor streak and monthly pressure.',
                          actionIcon: Icons.add,
                          accentColor: _warningMagenta,
                          onActionPressed: () => showBadHabitSheet(context),
                        );
                      }

                      return Column(
                        children: habits
                            .map(
                              (entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _BadHabitCard(habit: entry.value),
                              ),
                            )
                            .toList(),
                      );
                    },
                    loading: () => const _LoadingCard(),
                    error: (error, _) => _ErrorCard(message: error.toString()),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoinsActionChip extends StatelessWidget {
  const _CoinsActionChip({required this.coins});

  final int coins;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: () {},
      avatar: const Icon(
        Icons.monetization_on_outlined,
        size: 18,
        color: _lightBlue,
      ),
      label: Text(
        '$coins',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: _textBlack,
          fontWeight: FontWeight.w700,
        ),
      ),
      backgroundColor: _lightBlue.withValues(alpha: 0.25),
      side: const BorderSide(color: Color(0x2940C4FF)),
      padding: const EdgeInsets.symmetric(horizontal: 6),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.accentColor,
    required this.actionIcon,
    required this.onActionPressed,
  });

  final String title;
  final Color accentColor;
  final IconData actionIcon;
  final VoidCallback onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: _textBlack,
            ),
          ),
        ),
        IconButton.filled(
          onPressed: onActionPressed,
          icon: Icon(actionIcon),
          color: Colors.white,
          style: IconButton.styleFrom(
            backgroundColor: accentColor,
            foregroundColor: Colors.white,
          ),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}

class _CompactEmptyState extends StatelessWidget {
  const _CompactEmptyState({
    required this.title,
    required this.message,
    required this.actionIcon,
    required this.accentColor,
    required this.onActionPressed,
  });

  final String title;
  final String message;
  final IconData actionIcon;
  final Color accentColor;
  final VoidCallback onActionPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final boxColor = accentColor == _lightBlue
        ? _goodBoxColor
        : accentColor == _warningMagenta
        ? _badBoxColor
        : _todoBoxColor;
    final borderColor = accentColor == _darkPurple ? _darkPurple : accentColor;

    return Material(
      color: boxColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor, width: 1.2),
      ),
      child: InkWell(
        onTap: onActionPressed,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Icon(Icons.add_circle_outline, color: accentColor),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      message,
                      style: textTheme.bodySmall?.copyWith(color: _textBlack),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: onActionPressed,
                style: TextButton.styleFrom(foregroundColor: accentColor),
                icon: Icon(actionIcon, color: accentColor),
                label: Text(
                  'Add',
                  style: textTheme.labelLarge?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: LinearProgressIndicator(minHeight: 3),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          message,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: _textBlack),
        ),
      ),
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
                showValueIndicator: ShowValueIndicator.always,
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

class _TodoTile extends ConsumerWidget {
  const _TodoTile({required this.entry});

  final BoxEntry<Todo> entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = entry.value;
    final now = DateTime.now();
    final dueSoon =
        !todo.isCompleted &&
        todo.deadline.difference(now).inHours <= 24 &&
        todo.deadline.isAfter(now);
    final overdue = !todo.isCompleted && todo.deadline.isBefore(now);
    final theme = Theme.of(context);
    final backgroundColor = _todoBoxColor;

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: _darkPurple, width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(6, 2, 8, 2),
        child: CheckboxListTile(
          value: todo.isCompleted,
          activeColor: _darkPurple,
          checkColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 6),
          controlAffinity: ListTileControlAffinity.leading,
          onChanged: (value) {
            if (value == null) {
              return;
            }

            ref
                .read(dashboardRepositoryProvider)
                .setTodoCompleted(key: entry.key, completed: value);
          },
          title: Text(
            todo.name,
            style: theme.textTheme.titleMedium?.copyWith(
              color: _textBlack,
              decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Text(
            _formatDeadline(context, todo.deadline),
            style: theme.textTheme.bodyMedium?.copyWith(color: _textBlack),
          ),
          secondary: Icon(
            overdue
                ? Icons.error_outline
                : dueSoon
                ? Icons.schedule
                : Icons.checklist,
            color: _darkPurple,
          ),
        ),
      ),
    );
  }

  String _formatDeadline(BuildContext context, DateTime deadline) {
    final date = MaterialLocalizations.of(context).formatMediumDate(deadline);
    final time = MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(deadline));
    return '$date • $time';
  }
}
