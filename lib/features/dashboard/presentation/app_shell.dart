import 'package:flutter/material.dart';
import '../../home/presentation/home_screen.dart';
import 'screens/bad_habits_screen.dart';
import 'screens/good_habits_screen.dart';
import 'screens/todos_screen.dart';

const _darkPurple = Color.fromARGB(255, 54, 9, 82);
const _lightBlue = Color(0xFF40C4FF);
const _warningMagenta = Color(0xFFAD1457);
const _todoPurple = Color.fromARGB(255, 156, 39, 176);

class AppShell extends StatefulWidget {
  const AppShell({Key? key}) : super(key: key);

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 3;

  final List<Widget> _pages = [
    const GoodHabitsScreen(),
    const BadHabitsScreen(),
    const TodosScreen(),
    const HomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Colors.grey.shade200,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          height: 80,
          destinations: [
            NavigationDestination(
              icon: Icon(
                Icons.check_circle_outline,
                color: _lightBlue,
              ),
              selectedIcon: const Icon(
                Icons.check_circle,
                color: _lightBlue,
              ),
              label: 'Good Habits',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.warning_outlined,
                color: _warningMagenta,
              ),
              selectedIcon: const Icon(
                Icons.warning,
                color: _warningMagenta,
              ),
              label: 'Bad Habits',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.task_outlined,
                color: _todoPurple,
              ),
              selectedIcon: const Icon(
                Icons.task_alt,
                color: _todoPurple,
              ),
              label: 'Todos',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.home_outlined,
                color: _darkPurple,
              ),
              selectedIcon: const Icon(
                Icons.home,
                color: _darkPurple,
              ),
              label: 'Home',
            ),
          ],
        ),
      ),
    );
  }
}
