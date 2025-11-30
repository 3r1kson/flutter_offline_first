import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline_first/modules/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:flutter_offline_first/modules/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:flutter_offline_first/modules/features/todo/presentation/pages/todo_page.dart';
import 'config/routes/app_routes.dart';
import 'config/theme/app_theme.dart';
import 'core/di/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoBloc>(
          create: (_) => getIt<TodoBloc>(),
        ),
        BlocProvider<SyncBloc>(
          create: (_) => getIt<SyncBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Offline First Todo App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomePage(),
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline First App'),
        elevation: 0,
      ),
      body: const TodoPage(),
    );
  }
}
