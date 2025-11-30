import 'package:flutter/material.dart';
import 'package:flutter_offline_first/modules/features/todo/presentation/pages/todo_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String todoDetail = '/todo-detail';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const TodoPage(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Not Found')),
            body: const Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
