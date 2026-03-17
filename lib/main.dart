import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/di/injector.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/notes/presentation/viewmodels/notes_viewmodel.dart';
import 'features/tasks/presentation/viewmodels/tasks_viewmodel.dart';
import 'features/audio/presentation/viewmodels/audio_viewmodel.dart';
import 'features/links/presentation/viewmodels/links_viewmodel.dart';
import 'features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupInjector();
  runApp(const MyDaysApp());
}

class MyDaysApp extends StatelessWidget {
  const MyDaysApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => getIt<NotesViewModel>()..loadNotes()),
        ChangeNotifierProvider(create: (_) => getIt<TasksViewModel>()..loadTasks()),
        ChangeNotifierProvider(create: (_) => getIt<AudioViewModel>()..loadMemos()),
        ChangeNotifierProvider(create: (_) => getIt<LinksViewModel>()..loadData()),
        ChangeNotifierProvider(create: (_) => getIt<DashboardViewModel>()..loadDashboardData()),
      ],
      child: MaterialApp.router(
        title: 'MyDays',
        theme: AppTheme.light,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
