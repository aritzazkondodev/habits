import 'package:go_router/go_router.dart';
import 'package:habits/presentation/screens/home_screen.dart';
import 'package:habits/presentation/views/habits_view.dart';
import 'package:habits/presentation/views/home_view.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, __, navigationShell) =>
          HomeScreen(childView: navigationShell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeView(),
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
