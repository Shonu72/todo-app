import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_router.dart';
import 'features/tasks/data/repositories/mock_task_repository.dart';
import 'features/tasks/domain/repositories/task_repository.dart';
import 'features/tasks/presentation/bloc/task_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DigitalSanctuaryApp());
}

class DigitalSanctuaryApp extends StatelessWidget {
  const DigitalSanctuaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TaskRepository>(
          create: (context) => MockTaskRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TaskBloc>(
            create: (context) => TaskBloc(
              repository: RepositoryValues.of<TaskRepository>(context),
            )..add(LoadTasks()),
          ),
        ],
        child: MaterialApp.router(
          title: 'Digital Sanctuary',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.router,
        ),
      ),
    );
  }
}

// Utility to handle generic repository values if needed, 
// though standard RepositoryProvider.of is preferred.
class RepositoryValues {
  static T of<T>(BuildContext context) => RepositoryProvider.of<T>(context);
}
