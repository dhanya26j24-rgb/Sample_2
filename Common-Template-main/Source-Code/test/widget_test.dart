import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scheduva/app/app.dart';
import 'package:scheduva/core/theme/app_theme.dart';
import 'package:scheduva/screens/analytics/analytics_dashboard_screen.dart';
import 'package:scheduva/screens/auth/login_screen.dart';
import 'package:scheduva/screens/auth/register_screen.dart';
import 'package:scheduva/screens/calendar/government_calendar_screen.dart';
import 'package:scheduva/screens/favorites/favourites_documents_screen.dart';
import 'package:scheduva/screens/notifications/notifications_screen.dart';
import 'package:scheduva/screens/schemes/application_guide_screen.dart';
import 'package:scheduva/screens/schemes/scheme_details_screen.dart';
import 'package:scheduva/screens/search/global_search_screen.dart';
import 'package:scheduva/screens/tasks/my_tasks_screen.dart';
import 'package:scheduva/services/scheme_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrap(Widget child) {
  return MaterialApp(theme: AppTheme.lightTheme, home: child);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Splash screen renders and navigates to Welcome screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScheduvaApp());

    expect(find.text('Scheduva'), findsOneWidget);
    expect(find.text('Plan your day with clarity'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Citizen Scheduling Made Simple'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
  });

  testWidgets('Login screen renders fields and validates empty submit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const LoginScreen()));

    expect(find.text('Sign in to Scheduva'), findsOneWidget);
    expect(find.text('Remember Me'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();
    expect(find.text('Username is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('Registration screen renders all 6 fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const RegisterScreen()));

    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
  });

  testWidgets('Scheme Details and Application Guide render', (
    WidgetTester tester,
  ) async {
    final scheme = SchemeService().getSampleSchemes().first;

    await tester.pumpWidget(_wrap(SchemeDetailsScreen(scheme: scheme)));
    expect(find.text(scheme.title), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Eligibility'), findsOneWidget);

    await tester.pumpWidget(_wrap(ApplicationGuideScreen(scheme: scheme)));
    expect(find.text('Application Guide'), findsOneWidget);
    expect(find.text('1. Verify Eligibility'), findsOneWidget);
  });

  testWidgets('Government Calendar renders monthly view', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const GovernmentCalendarScreen()));
    expect(find.text('Government Calendar'), findsOneWidget);
    expect(find.text('January 2027'), findsOneWidget);
  });

  testWidgets('My Tasks renders tracking card and filters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const MyTasksScreen()));
    await tester.pumpAndSettle();

    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('Task Completion'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Pending'), findsWidgets);
  });

  testWidgets('Notifications screen renders and supports delete', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const NotificationsScreen()));
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Scheme Deadline Approaching'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pump();
    expect(find.text('Scheme Deadline Approaching'), findsNothing);
  });

  testWidgets('Favourites, Search, and Analytics screens render', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const FavouritesDocumentsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Favourites & Documents'), findsOneWidget);

    await tester.pumpWidget(_wrap(const GlobalSearchScreen()));
    expect(find.text('Search Schemes & Services'), findsOneWidget);

    await tester.pumpWidget(_wrap(const AnalyticsDashboardScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Analytics Dashboard'), findsOneWidget);
    expect(find.text('Saved Schemes'), findsOneWidget);
    expect(find.text('Completed Tasks'), findsOneWidget);
  });
}
