import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_repository.dart';
import 'core/theme/presentation/bloc/theme_bloc.dart';
import 'core/navigation/app_router.dart';
import 'core/database/database.dart';
import 'core/database/sample_data_seeder.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/tasks/data/repositories/drift_task_repository.dart';
import 'features/tasks/domain/repositories/task_repository.dart';
import 'features/tasks/presentation/bloc/task_bloc.dart';
import 'core/loading/presentation/cubit/loading_cubit.dart';
import 'core/loading/presentation/widgets/loading_overlay.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final prefs = await SharedPreferences.getInstance();
  final themeRepository = ThemeRepository(prefs);
  final authRepository = AuthRepository(prefs);
  final database = AppDatabase();
  
  // Seed sample data if database is empty
  await SampleDataSeeder.seedIfEmpty(database);
  
  runApp(DigitalSanctuaryApp(
    themeRepository: themeRepository,
    authRepository: authRepository,
    database: database,
  ));
}

class DigitalSanctuaryApp extends StatelessWidget {
  final ThemeRepository themeRepository;
  final AuthRepository authRepository;
  final AppDatabase database;

  const DigitalSanctuaryApp({
    super.key,
    required this.themeRepository,
    required this.authRepository,
    required this.database,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TaskRepository>(
          create: (context) => DriftTaskRepository(database),
        ),
        RepositoryProvider<ThemeRepository>.value(
          value: themeRepository,
        ),
        RepositoryProvider<AuthRepository>.value(
          value: authRepository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ThemeBloc>(
            create: (context) => ThemeBloc(themeRepository),
          ),
          BlocProvider<TaskBloc>(
            create: (context) => TaskBloc(
              repository: RepositoryProvider.of<TaskRepository>(context),
            )..add(LoadTasks()),
          ),
          BlocProvider<LoadingCubit>(
            create: (context) => LoadingCubit(),
          ),
        ],
        child: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            return MaterialApp.router(
              title: 'Digital Sanctuary',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: state.theme == SanctuaryTheme.dark
                  ? ThemeMode.dark
                  : ThemeMode.light,
              routerConfig: AppRouter.router,
              builder: (context, child) {
                return LoadingOverlay(child: child!);
              },
            );
          },
        ),
      ),
    );
  }
}
