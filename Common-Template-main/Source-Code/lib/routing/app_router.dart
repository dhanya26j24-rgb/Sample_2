import 'package:flutter/material.dart';

import '../models/scheme_model.dart';
import '../providers/schedule_provider.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/calendar/government_calendar_screen.dart';
import '../screens/analytics/analytics_dashboard_screen.dart';
import '../screens/calendar/personal_events_screen.dart';
import '../screens/favorites/favourites_documents_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/search/global_search_screen.dart';
import '../screens/tasks/my_tasks_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/schemes/application_guide_screen.dart';
import '../screens/schemes/scheme_details_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/welcome/welcome_screen.dart';
import '../services/scheme_service.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String schemeDetails = '/scheme-details';
  static const String applicationGuide = '/application-guide';
  static const String calendar = '/calendar';
  static const String personalEvents = '/personal-events';
  static const String myTasks = '/my-tasks';
  static const String notifications = '/notifications';
  static const String favouritesDocuments = '/favourites-documents';
  static const String search = '/search';
  static const String analytics = '/analytics';
}

class AppRouter {
  final ScheduleProvider scheduleProvider;

  const AppRouter({required this.scheduleProvider});

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.welcome:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const WelcomeScreen(),
        );
      case AppRoutes.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LoginScreen(),
        );
      case AppRoutes.register:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const RegisterScreen(),
        );
      case AppRoutes.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => HomeScreen(provider: scheduleProvider),
        );
      case AppRoutes.schemeDetails:
        final scheme =
            settings.arguments as SchemeModel? ??
            SchemeService().getSampleSchemes().first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => SchemeDetailsScreen(scheme: scheme),
        );
      case AppRoutes.applicationGuide:
        final scheme =
            settings.arguments as SchemeModel? ??
            SchemeService().getSampleSchemes().first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ApplicationGuideScreen(scheme: scheme),
        );
      case AppRoutes.calendar:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const GovernmentCalendarScreen(),
        );
      case AppRoutes.personalEvents:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const PersonalEventsScreen(),
        );
      case AppRoutes.myTasks:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MyTasksScreen(),
        );
      case AppRoutes.notifications:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const NotificationsScreen(),
        );
      case AppRoutes.favouritesDocuments:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const FavouritesDocumentsScreen(),
        );
      case AppRoutes.search:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const GlobalSearchScreen(),
        );
      case AppRoutes.analytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AnalyticsDashboardScreen(),
        );
      case AppRoutes.splash:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
    }
  }
}
