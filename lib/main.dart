import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/models/avatar_model.dart';
import 'core/models/avatar_model_adapter.dart';
import 'features/dashboard/models/bad_habit_model.dart';
import 'features/dashboard/models/good_habit_model.dart';
import 'features/dashboard/models/todo_model.dart';
import 'features/dashboard/models/user_stats_model.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/dashboard/presentation/app_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(AvatarModelAdapter());
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(UserStatsAdapter());
  }
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(GoodHabitAdapter());
  }
  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter(BadHabitAdapter());
  }
  if (!Hive.isAdapterRegistered(4)) {
    Hive.registerAdapter(TodoAdapter());
  }
  await Hive.openBox<AvatarModel>('avatarBox');
  await Hive.openBox<UserStats>('userStatsBox');
  await Hive.openBox<GoodHabit>('goodHabitsBox');
  await Hive.openBox<BadHabit>('badHabitsBox');
  await Hive.openBox<Todo>('todosBox');

  runApp(const ProviderScope(child: HabitTrackerApp()));
}

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<AvatarModel>('avatarBox');
    final bool hasAvatar = box.isNotEmpty;
    const darkPurple = Color.fromARGB(255, 54, 9, 82);
    const lightBlue = Color.fromARGB(255, 64, 196, 255);
    const warningMagenta = Color.fromARGB(255, 173, 20, 87);
    const bgWhite = Colors.white;

    final baseTextTheme = GoogleFonts.dmSansTextTheme();

    return MaterialApp(
      title: 'Habit Tracker',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: darkPurple,
          onPrimary: Colors.white,
          secondary: lightBlue,
          onSecondary: Color(0xFF10232E),
          tertiary: warningMagenta,
          onTertiary: Colors.white,
          error: warningMagenta,
          onError: Colors.white,
          surface: bgWhite,
          onSurface: darkPurple,
          surfaceContainerLowest: bgWhite,
          surfaceContainerLow: bgWhite,
          surfaceContainer: bgWhite,
          surfaceContainerHigh: bgWhite,
          surfaceContainerHighest: bgWhite,
          onSurfaceVariant: Color(0xFF7A3A8E),
          outline: Color(0x339B4DBF),
          outlineVariant: Color(0x22A55DC5),
        ),
        scaffoldBackgroundColor: bgWhite,
        canvasColor: bgWhite,
        cardColor: bgWhite,
        textTheme: baseTextTheme
            .apply(bodyColor: darkPurple, displayColor: darkPurple)
            .copyWith(
              headlineSmall: baseTextTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              titleLarge: baseTextTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              titleMedium: baseTextTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bgWhite,
          foregroundColor: darkPurple,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: bgWhite,
          side: const BorderSide(color: Color(0x33000000)),
          labelStyle: baseTextTheme.labelLarge?.copyWith(color: darkPurple),
          iconTheme: const IconThemeData(color: darkPurple),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: darkPurple),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return darkPurple;
            }
            return Colors.transparent;
          }),
          checkColor: WidgetStateProperty.all(Colors.white),
          side: const BorderSide(color: darkPurple, width: 1.4),
        ),
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.white,
          modalBackgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
        ),
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: hasAvatar ? const AppShell() : const OnboardingScreen(),
    );
  }
}
