import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/dashboard_providers.dart';

const _sheetGoodBlue = Color.fromARGB(255, 1, 99, 212);
const _sheetBadRed = Color(0xFFAD1457);
const _sheetTodoPurple = Color.fromARGB(255, 54, 9, 82);

Future<void> showGoodHabitSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => const _GoodHabitSheet(),
  );
}

Future<void> showBadHabitSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => const _BadHabitSheet(),
  );
}

Future<void> showTodoSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => const _TodoSheet(),
  );
}

InputDecoration _sheetInputDecoration({
  required String label,
  required Color accentColor,
  String? hint,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    filled: true,
    labelStyle: TextStyle(color: accentColor),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: accentColor.withValues(alpha: 0.55)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: accentColor.withValues(alpha: 0.55)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: accentColor, width: 1.6),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
  );
}

class _SheetShell extends StatelessWidget {
  const _SheetShell({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, 16 + bottomInset),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.black),
              ),
              const SizedBox(height: 14),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _GoodHabitSheet extends ConsumerStatefulWidget {
  const _GoodHabitSheet();

  @override
  ConsumerState<_GoodHabitSheet> createState() => _GoodHabitSheetState();
}

class _GoodHabitSheetState extends ConsumerState<_GoodHabitSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    await ref
        .read(dashboardRepositoryProvider)
        .createGoodHabit(_nameController.text);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _SheetShell(
      title: 'Add Good Habit',
      subtitle: 'Start with one focused habit and track it daily.',
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.done,
              decoration: _sheetInputDecoration(
                label: 'Habit name',
                hint: 'Drink water, read, walk...',
                accentColor: _sheetGoodBlue,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter a habit name';
                }
                return null;
              },
              onFieldSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: _sheetGoodBlue,
                      foregroundColor: Colors.black,
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BadHabitSheet extends ConsumerStatefulWidget {
  const _BadHabitSheet();

  @override
  ConsumerState<_BadHabitSheet> createState() => _BadHabitSheetState();
}

class _BadHabitSheetState extends ConsumerState<_BadHabitSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _streakController = TextEditingController(text: '0');

  double _maxLimit = 80;
  double _currentPercentage = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _streakController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final currentStreak = int.tryParse(_streakController.text) ?? 0;
    await ref
        .read(dashboardRepositoryProvider)
        .createBadHabit(
          name: _nameController.text,
          currentStreak: currentStreak,
          maxPercentageLimit: _maxLimit,
          currentPercentage: _currentPercentage,
        );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _SheetShell(
      title: 'Add Bad Habit',
      subtitle: 'Set baseline values to monitor your monthly trend.',
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: _sheetInputDecoration(
                label: 'Habit name',
                hint: 'Smoking, junk food...',
                accentColor: _sheetBadRed,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter a habit name';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _streakController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: _sheetInputDecoration(
                label: 'Current streak (days)',
                accentColor: _sheetBadRed,
              ),
            ),
            const SizedBox(height: 14),
            _SliderField(
              label: 'Current monthly percentage',
              value: _currentPercentage,
              accentColor: _sheetBadRed,
              onChanged: (value) => setState(() => _currentPercentage = value),
            ),
            const SizedBox(height: 8),
            _SliderField(
              label: 'Monthly max limit',
              value: _maxLimit,
              accentColor: _sheetBadRed,
              onChanged: (value) => setState(() => _maxLimit = value),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: _sheetBadRed,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TodoSheet extends ConsumerStatefulWidget {
  const _TodoSheet();

  @override
  ConsumerState<_TodoSheet> createState() => _TodoSheetState();
}

class _TodoSheetState extends ConsumerState<_TodoSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  DateTime _deadline = DateTime.now().add(const Duration(days: 1));

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );
    if (pickedDate == null) {
      return;
    }

    setState(() {
      _deadline = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        _deadline.hour,
        _deadline.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_deadline),
    );
    if (pickedTime == null) {
      return;
    }

    setState(() {
      _deadline = DateTime(
        _deadline.year,
        _deadline.month,
        _deadline.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    await ref
        .read(dashboardRepositoryProvider)
        .createTodo(name: _nameController.text, deadline: _deadline);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final timeOfDay = TimeOfDay.fromDateTime(_deadline);
    final localizations = MaterialLocalizations.of(context);

    return _SheetShell(
      title: 'Add Todo',
      subtitle: 'Capture a task and give it a clear deadline.',
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.done,
              decoration: _sheetInputDecoration(
                label: 'Todo title',
                hint: 'Finish proposal, call doctor...',
                accentColor: _sheetTodoPurple,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter a todo title';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_month_outlined),
                    label: Text(localizations.formatMediumDate(_deadline)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.schedule_outlined),
                    label: Text(localizations.formatTimeOfDay(timeOfDay)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: _sheetTodoPurple,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add_task),
                    label: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SliderField extends StatelessWidget {
  const _SliderField({
    required this.label,
    required this.value,
    required this.accentColor,
    required this.onChanged,
  });

  final String label;
  final double value;
  final Color accentColor;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: accentColor),
              ),
            ),
            Text(
              '${value.toStringAsFixed(0)}%',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: accentColor),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 100,
            label: '${value.toStringAsFixed(0)}%',
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
