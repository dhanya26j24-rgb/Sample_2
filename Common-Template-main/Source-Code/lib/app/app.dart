import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';
import '../providers/schedule_provider.dart';
import '../routing/app_router.dart';

class ScheduvaApp extends StatefulWidget {
  const ScheduvaApp({super.key});

  @override
  State<ScheduvaApp> createState() => _ScheduvaAppState();
}

class _ScheduvaAppState extends State<ScheduvaApp> {
  late final ScheduleProvider _scheduleProvider;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _scheduleProvider = ScheduleProvider();
    _appRouter = AppRouter(scheduleProvider: _scheduleProvider);
  }

  @override
  void dispose() {
    _scheduleProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: _appRouter.onGenerateRoute,
    );
  }
}
