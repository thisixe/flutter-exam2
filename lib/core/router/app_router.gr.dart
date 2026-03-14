// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AboutAppScreen]
class AboutAppRoute extends PageRouteInfo<void> {
  const AboutAppRoute({List<PageRouteInfo>? children})
    : super(AboutAppRoute.name, initialChildren: children);

  static const String name = 'AboutAppRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AboutAppScreen();
    },
  );
}

/// generated route for
/// [HistoryScreen]
class HistoryRoute extends PageRouteInfo<void> {
  const HistoryRoute({List<PageRouteInfo>? children})
    : super(HistoryRoute.name, initialChildren: children);

  static const String name = 'HistoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HistoryScreen();
    },
  );
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [MedicationDetailScreen]
class MedicationDetailRoute extends PageRouteInfo<MedicationDetailRouteArgs> {
  MedicationDetailRoute({
    Key? key,
    required int medicationId,
    List<PageRouteInfo>? children,
  }) : super(
         MedicationDetailRoute.name,
         args: MedicationDetailRouteArgs(key: key, medicationId: medicationId),
         initialChildren: children,
       );

  static const String name = 'MedicationDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MedicationDetailRouteArgs>();
      return MedicationDetailScreen(
        key: args.key,
        medicationId: args.medicationId,
      );
    },
  );
}

class MedicationDetailRouteArgs {
  const MedicationDetailRouteArgs({this.key, required this.medicationId});

  final Key? key;

  final int medicationId;

  @override
  String toString() {
    return 'MedicationDetailRouteArgs{key: $key, medicationId: $medicationId}';
  }
}

/// generated route for
/// [MedicationFormScreen]
class MedicationFormRoute extends PageRouteInfo<MedicationFormRouteArgs> {
  MedicationFormRoute({
    Key? key,
    Medication? medication,
    List<PageRouteInfo>? children,
  }) : super(
         MedicationFormRoute.name,
         args: MedicationFormRouteArgs(key: key, medication: medication),
         initialChildren: children,
       );

  static const String name = 'MedicationFormRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MedicationFormRouteArgs>(
        orElse: () => const MedicationFormRouteArgs(),
      );
      return MedicationFormScreen(key: args.key, medication: args.medication);
    },
  );
}

class MedicationFormRouteArgs {
  const MedicationFormRouteArgs({this.key, this.medication});

  final Key? key;

  final Medication? medication;

  @override
  String toString() {
    return 'MedicationFormRouteArgs{key: $key, medication: $medication}';
  }
}

/// generated route for
/// [NotificationSettingsScreen]
class NotificationSettingsRoute extends PageRouteInfo<void> {
  const NotificationSettingsRoute({List<PageRouteInfo>? children})
    : super(NotificationSettingsRoute.name, initialChildren: children);

  static const String name = 'NotificationSettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NotificationSettingsScreen();
    },
  );
}

/// generated route for
/// [PrivacySecurityScreen]
class PrivacySecurityRoute extends PageRouteInfo<void> {
  const PrivacySecurityRoute({List<PageRouteInfo>? children})
    : super(PrivacySecurityRoute.name, initialChildren: children);

  static const String name = 'PrivacySecurityRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PrivacySecurityScreen();
    },
  );
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileScreen();
    },
  );
}

/// generated route for
/// [ResultsScreen]
class ResultsRoute extends PageRouteInfo<ResultsRouteArgs> {
  ResultsRoute({
    Key? key,
    required Medication medication,
    List<PageRouteInfo>? children,
  }) : super(
         ResultsRoute.name,
         args: ResultsRouteArgs(key: key, medication: medication),
         initialChildren: children,
       );

  static const String name = 'ResultsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResultsRouteArgs>();
      return ResultsScreen(key: args.key, medication: args.medication);
    },
  );
}

class ResultsRouteArgs {
  const ResultsRouteArgs({this.key, required this.medication});

  final Key? key;

  final Medication medication;

  @override
  String toString() {
    return 'ResultsRouteArgs{key: $key, medication: $medication}';
  }
}

/// generated route for
/// [ScanningScreen]
class ScanningRoute extends PageRouteInfo<void> {
  const ScanningRoute({List<PageRouteInfo>? children})
    : super(ScanningRoute.name, initialChildren: children);

  static const String name = 'ScanningRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScanningScreen();
    },
  );
}
