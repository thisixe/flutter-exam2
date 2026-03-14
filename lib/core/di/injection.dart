import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/local/medication_database.dart';
import '../../data/datasources/local/hive_cache.dart';
import '../../data/datasources/local/user_preferences.dart';
import '../../data/datasources/remote/gemini_service.dart';
import '../../data/datasources/remote/ml_kit_service.dart';
import '../../data/repositories/medication_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../data/repositories/ai_repository_impl.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/repositories/ai_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/scan_label.dart';
import '../../domain/usecases/analyze_medication.dart';
import '../../domain/usecases/check_allergy.dart';
import '../../presentation/blocs/auth/auth_cubit.dart';
import '../../presentation/blocs/scanner/scanner_cubit.dart';
import '../../presentation/blocs/history/history_cubit.dart';
import '../../presentation/blocs/profile/profile_cubit.dart';
import '../../presentation/blocs/settings/settings_cubit.dart';
import '../network/dio_client.dart';
import '../network/connectivity_service.dart';
import '../services/language_provider.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // --- External ---
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  // --- Core ---
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<ConnectivityService>(() => ConnectivityService());
  sl.registerLazySingleton<LanguageProvider>(() => LanguageProvider());

  // --- Data Sources ---
  sl.registerLazySingleton<MedicationDatabase>(() => MedicationDatabase());
  sl.registerLazySingleton<HiveCache>(() => HiveCache());
  sl.registerLazySingleton<UserPreferences>(() => UserPreferences(sl()));
  sl.registerLazySingleton<GeminiService>(() => GeminiService());
  sl.registerLazySingleton<MlKitService>(() => MlKitService());

  // --- Repositories ---
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<MedicationRepository>(
    () => MedicationRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AIRepository>(
    () => AIRepositoryImpl(sl(), sl(), sl()),
  );

  // --- Use Cases ---
  sl.registerLazySingleton(() => ScanLabel(sl()));
  sl.registerLazySingleton(() => AnalyzeMedication(sl()));
  sl.registerLazySingleton(() => CheckAllergy());

  // --- Blocs / Cubits ---
  sl.registerFactory(() => AuthCubit(sl()));
  sl.registerFactory(() => ScannerCubit(
        scanLabel: sl(),
        analyzeMedication: sl(),
        medicationRepository: sl(),
        userRepository: sl(),
        authRepository: sl(),
      ));
  sl.registerFactory(() => HistoryCubit(sl(), sl()));
  sl.registerFactory(() => ProfileCubit(sl(), sl()));
  sl.registerFactory(() => SettingsCubit(sl()));
}
