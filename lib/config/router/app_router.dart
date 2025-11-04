import 'package:go_router/go_router.dart';
import 'package:habits/presentation/screens/home_screen.dart';
import 'package:habits/presentation/screens/create_habit_screen.dart';
import 'package:habits/presentation/views/habits_view.dart';
import 'package:habits/presentation/views/home_view.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, __, navigationShell) =>
          HomeScreen(childView: navigationShell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HomeView(),
              routes: [
                GoRoute(
                  path: '/create',
                  builder: (context, state) => const CreateHabitScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/habits',
              builder: (context, state) => const HabitsView(),
            ),
          ],
        ),
      ],
    ),
  ],
);
