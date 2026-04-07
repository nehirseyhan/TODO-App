import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/todo_model.dart';
import '../../providers/dashboard_providers.dart';
import '../widgets/dashboard_create_sheets.dart';
import '../widgets/coin_counter_action.dart';

const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _todoPurple = Color.fromARGB(255, 231, 175, 255);
const _textBlack = Colors.black;

class TodosScreen extends ConsumerWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(todosProvider);
    final statsAsync = ref.watch(userStatsProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: Colors.white,
              title: const Text(
                'Todo List',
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
              sliver: todosAsync.when(
                data: (todos) {
                  if (todos.isEmpty) {
                    return SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.task_outlined,
                              size: 64,
                              color: _darkPurple.withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No todos yet',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Create a task with a deadline to get started.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: _darkPurple.withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => showTodoSheet(context),
                              icon: const Icon(Icons.add_task),
                              label: const Text('Add Todo'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _darkPurple,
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
                          child: _TodoTile(
                            entry: todos[index],
                          ),
                        );
                      },
                      childCount: todos.length,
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
        onPressed: () => showTodoSheet(context),
        backgroundColor: _darkPurple,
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
    final backgroundColor = _todoPurple;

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
