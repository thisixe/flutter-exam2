import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/localization/app_localizations.dart';
import 'core/services/language_provider.dart';
import 'data/datasources/local/hive_cache.dart';
import 'presentation/blocs/auth/auth_cubit.dart';
import 'presentation/blocs/auth/auth_state.dart';
import 'presentation/blocs/scanner/scanner_cubit.dart';
import 'presentation/blocs/history/history_cubit.dart';
import 'presentation/blocs/profile/profile_cubit.dart';
import 'presentation/blocs/settings/settings_cubit.dart';
import 'presentation/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: '.env');

  // Initialize Hive
  await Hive.initFlutter();
  
  // Initialize dependencies (get_it)
  await initDependencies();

  // Initialize Hive cache
  await sl<HiveCache>().init();

  runApp(const MedicationScannerApp());
}

class MedicationScannerApp extends StatefulWidget {
  const MedicationScannerApp({super.key});

  @override
  State<MedicationScannerApp> createState() => _MedicationScannerAppState();
}

class _MedicationScannerAppState extends State<MedicationScannerApp> {
  final _appRouter = AppRouter();
  late LanguageProvider _languageProvider;

  @override
  void initState() {
    super.initState();
    _languageProvider = sl<LanguageProvider>();
    _languageProvider.addListener(_onLanguageChange);
  }

  void _onLanguageChange() {
    setState(() {});
  }

  @override
  void dispose() {
    _languageProvider.removeListener(_onLanguageChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => sl<AuthCubit>()..checkAuth(),
        ),
        BlocProvider<ScannerCubit>(
          create: (_) => sl<ScannerCubit>(),
        ),
        BlocProvider<HistoryCubit>(
          create: (_) => sl<HistoryCubit>(),
        ),
        BlocProvider<ProfileCubit>(
          create: (_) => sl<ProfileCubit>(),
        ),
        BlocProvider<SettingsCubit>(
          create: (_) => sl<SettingsCubit>(),
        ),
      ],
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            _appRouter.replaceAll([const HomeRoute()]);
          } else if (state is Unauthenticated) {
            _appRouter.replaceAll([const LoginRoute()]);
          }
        },
        child: MaterialApp.router(
          title: 'AI Med-Assistant',
          theme: AppTheme.lightTheme,
          locale: _languageProvider.locale,
          localizationsDelegates: const [
            AppLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('th'),
          ],
          routerConfig: _appRouter.config(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
