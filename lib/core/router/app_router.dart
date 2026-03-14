import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/medication.dart';

import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/scanning_screen.dart';
import '../../presentation/screens/results_screen.dart';
import '../../presentation/screens/history_screen.dart';
import '../../presentation/screens/user_profile_screen.dart';
import '../../presentation/screens/medication_detail_screen.dart';
import '../../presentation/screens/medication_form_screen.dart';
import '../../presentation/screens/login_screen.dart';
import '../../presentation/screens/notification_settings_screen.dart';
import '../../presentation/screens/privacy_security_screen.dart';
import '../../presentation/screens/about_app_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: LoginRoute.page, initial: true),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: ScanningRoute.page),
        AutoRoute(page: ResultsRoute.page),
        AutoRoute(page: HistoryRoute.page),
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: MedicationDetailRoute.page),
        AutoRoute(page: MedicationFormRoute.page),
        AutoRoute(page: NotificationSettingsRoute.page),
        AutoRoute(page: PrivacySecurityRoute.page),
        AutoRoute(page: AboutAppRoute.page),
      ];
}
