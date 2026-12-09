import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_mock_datasource.dart';
import '../../features/auth/data/datasources/auth_real_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/auth_usecases.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/check_in/data/datasources/check_in_mock_datasource.dart';
import '../../features/check_in/data/datasources/check_in_real_datasource.dart';
import '../../features/check_in/data/datasources/check_in_remote_datasource.dart';
import '../../features/check_in/data/repositories/check_in_repository_impl.dart';
import '../../features/check_in/domain/repositories/check_in_repository.dart';
import '../../features/check_in/domain/usecases/get_check_in_availability_usecase.dart';
import '../../features/check_in/domain/usecases/submit_check_in_usecase.dart';
import '../../features/check_in/presentation/cubit/check_in_cubit.dart';
import '../../features/history/data/datasources/history_mock_datasource.dart';
import '../../features/history/data/datasources/history_real_datasource.dart';
import '../../features/history/data/datasources/history_remote_datasource.dart';
import '../../features/history/data/repositories/history_repository_impl.dart';
import '../../features/history/domain/repositories/history_repository.dart';
import '../../features/history/domain/usecases/get_history_usecase.dart';
import '../../features/history/presentation/cubit/history_cubit.dart';
import '../../features/prediction/data/datasources/prediction_mock_datasource.dart';
import '../../features/prediction/data/datasources/prediction_real_datasource.dart';
import '../../features/prediction/data/datasources/prediction_remote_datasource.dart';
import '../../features/prediction/data/repositories/prediction_repository_impl.dart';
import '../../features/prediction/domain/repositories/prediction_repository.dart';
import '../../features/prediction/domain/usecases/prediction_usecases.dart';
import '../../features/prediction/presentation/cubit/prediction_cubit.dart';
import '../../features/profile/data/datasources/profile_mock_datasource.dart';
import '../../features/profile/data/datasources/profile_real_datasource.dart';
import '../../features/profile/data/datasources/profile_remote_datasource.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/profile_usecases.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../api/api_consumer.dart';
import '../api/dio_consumer.dart';
import '../config/app_config.dart';

final GetIt sl = GetIt.instance;

/// Initializes all app dependencies.
///
/// Switching [AppConfig.useMockData] to `false` swaps all feature datasources
/// from mock implementations to real API implementations in this single place.
Future<void> initDependencies({
  bool useMockData = AppConfig.useMockData,
}) async {
  // Core
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(sl<Dio>()));

  // DataSources (single mock/real switch)
  if (useMockData) {
    sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthMockDataSource());
    sl.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileMockDataSource(),
    );
    sl.registerLazySingleton<CheckInRemoteDataSource>(
      () => CheckInMockDataSource(),
    );
    sl.registerLazySingleton<PredictionRemoteDataSource>(
      () => PredictionMockDataSource(),
    );
    sl.registerLazySingleton<HistoryRemoteDataSource>(
      () => HistoryMockDataSource(),
    );
  } else {
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRealDataSource(sl<ApiConsumer>()),
    );
    sl.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRealDataSource(sl<ApiConsumer>()),
    );
    sl.registerLazySingleton<CheckInRemoteDataSource>(
      () => CheckInRealDataSource(sl<ApiConsumer>()),
    );
    sl.registerLazySingleton<PredictionRemoteDataSource>(
      () => PredictionRealDataSource(sl<ApiConsumer>()),
    );
    sl.registerLazySingleton<HistoryRemoteDataSource>(
      () => HistoryRealDataSource(sl<ApiConsumer>()),
    );
  }

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );
  sl.registerLazySingleton<CheckInRepository>(
    () => CheckInRepositoryImpl(sl<CheckInRemoteDataSource>()),
  );
  sl.registerLazySingleton<PredictionRepository>(
    () => PredictionRepositoryImpl(sl<PredictionRemoteDataSource>()),
  );
  sl.registerLazySingleton<HistoryRepository>(
    () => HistoryRepositoryImpl(sl<HistoryRemoteDataSource>()),
  );

  // UseCases - Auth
  sl.registerLazySingleton(() => SignInUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => CreateAccountUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => ForgotPasswordUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignOutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl<AuthRepository>()));

  // UseCases - Profile
  sl.registerLazySingleton(() => GetWorkProfileUseCase(sl<ProfileRepository>()));
  sl.registerLazySingleton(
    () => SaveWorkProfileUseCase(sl<ProfileRepository>()),
  );

  // UseCases - Check-in
  sl.registerLazySingleton(
    () => GetCheckInAvailabilityUseCase(
      sl<CheckInRepository>(),
      sl<PredictionRepository>(),
    ),
  );
  sl.registerLazySingleton(() => SubmitCheckInUseCase(sl<CheckInRepository>()));

  // UseCases - Prediction
  sl.registerLazySingleton(
    () => GetLatestPredictionUseCase(sl<PredictionRepository>()),
  );
  sl.registerLazySingleton(
    () => CalculatePredictionUseCase(sl<PredictionRepository>()),
  );

  // UseCases - History
  sl.registerLazySingleton(() => GetHistoryUseCase(sl<HistoryRepository>()));

  // Cubits
  sl.registerFactory(
    () => AuthCubit(
      signInUseCase: sl<SignInUseCase>(),
      createAccountUseCase: sl<CreateAccountUseCase>(),
      forgotPasswordUseCase: sl<ForgotPasswordUseCase>(),
      signOutUseCase: sl<SignOutUseCase>(),
      getCurrentUserUseCase: sl<GetCurrentUserUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ProfileCubit(
      getWorkProfileUseCase: sl<GetWorkProfileUseCase>(),
      saveWorkProfileUseCase: sl<SaveWorkProfileUseCase>(),
    ),
  );
  sl.registerFactory(
    () => CheckInCubit(
      getCheckInAvailabilityUseCase: sl<GetCheckInAvailabilityUseCase>(),
      submitCheckInUseCase: sl<SubmitCheckInUseCase>(),
    ),
  );
  sl.registerFactory(
    () => PredictionCubit(
      getLatestPredictionUseCase: sl<GetLatestPredictionUseCase>(),
      calculatePredictionUseCase: sl<CalculatePredictionUseCase>(),
    ),
  );
  sl.registerFactory(
    () => HistoryCubit(getHistoryUseCase: sl<GetHistoryUseCase>()),
  );
}
