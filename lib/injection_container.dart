import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:offline_first_movie_app/core/database/app_database.dart';
import 'package:offline_first_movie_app/core/network/connectivity_service.dart';
import 'package:offline_first_movie_app/core/network/dio_client.dart';
import 'package:offline_first_movie_app/core/sync/sync_service.dart';
import 'package:offline_first_movie_app/features/users/data/datasources/user_remote_datasources.dart';
import 'package:offline_first_movie_app/features/users/domain/repositories/user_repositary.dart';
import 'package:offline_first_movie_app/features/users/domain/usecases/add_user.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_bloc.dart';

import 'features/users/data/repositories/user_repository_impl.dart';
import 'features/users/domain/usecases/get_users.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => DioClient().dio);

  sl.registerLazySingleton(() => Connectivity());

  // Core
  sl.registerLazySingleton(() => ConnectivityService(sl()));
  sl.registerLazySingleton(() => AppDatabase());

  // DataSource
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl(), sl(), sl()),
  );

  // Usecases
  sl.registerLazySingleton(() => AddUser(sl()));
  sl.registerLazySingleton(() => GetUsers(sl()));

  // Sync
  sl.registerLazySingleton(() => SyncService(sl(), sl()));

  // Bloc
  sl.registerFactory(() => UserBloc(sl(), sl()));
}
