import 'package:flutter/material.dart';

import '../providers/schedule_provider.dart';
import '../screens/home/home_screen.dart';

class AppRoutes {
  static const String home = '/';
}

class AppRouter {
  final ScheduleProvider scheduleProvider;

  const AppRouter({required this.scheduleProvider});

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => HomeScreen(provider: scheduleProvider),
        );
    }
  }
}
