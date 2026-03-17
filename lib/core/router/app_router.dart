import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/notes/presentation/screens/notes_screen.dart';
import '../../features/notes/presentation/screens/note_detail_screen.dart';
import '../../features/tasks/presentation/screens/tasks_screen.dart';
import '../../features/audio/presentation/screens/audio_screen.dart';
import '../../features/audio/presentation/screens/audio_recording_screen.dart';
import '../../features/links/presentation/screens/links_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return Scaffold(
          body: child,
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _calculateSelectedIndex(state.uri.path),
            onTap: (int index) => _onItemTapped(index, context),
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Notes'),
              BottomNavigationBarItem(icon: Icon(Icons.check_circle_outline), label: 'Tasks'),
              BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'Audio'),
              BottomNavigationBarItem(icon: Icon(Icons.link), label: 'Links'),
            ],
          ),
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/notes',
          builder: (context, state) => const NotesScreen(),
          routes: [
            GoRoute(
              path: 'detail/:id',
              parentNavigatorKey: _rootNavigatorKey,
              builder: (context, state) {
                final id = state.pathParameters['id'];
                return NoteDetailScreen(id: id!);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/tasks',
          builder: (context, state) => const TasksScreen(),
        ),
        GoRoute(
          path: '/audio',
          builder: (context, state) => const AudioScreen(),
          routes: [
            GoRoute(
              path: 'record',
              parentNavigatorKey: _rootNavigatorKey,
              builder: (context, state) => const AudioRecordingScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/links',
          builder: (context, state) => const LinksScreen(),
        ),
      ],
    ),
  ],
);

int _calculateSelectedIndex(String location) {
  if (location.startsWith('/notes')) return 1;
  if (location.startsWith('/tasks')) return 2;
  if (location.startsWith('/audio')) return 3;
  if (location.startsWith('/links')) return 4;
  return 0; // Default to Dashboard
}

void _onItemTapped(int index, BuildContext context) {
  switch (index) {
    case 0:
      context.go('/');
      break;
    case 1:
      context.go('/notes');
      break;
    case 2:
      context.go('/tasks');
      break;
    case 3:
      context.go('/audio');
      break;
    case 4:
      context.go('/links');
      break;
  }
}
