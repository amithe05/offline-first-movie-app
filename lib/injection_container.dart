import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:offline_first_movie_app/core/database/app_database.dart';
import 'package:offline_first_movie_app/core/network/connectivity_service.dart';
import 'package:offline_first_movie_app/core/network/dio_client.dart';
import 'package:offline_first_movie_app/core/sync/sync_service.dart';

// USERS
import 'package:offline_first_movie_app/features/users/data/datasources/user_remote_datasources.dart';
import 'package:offline_first_movie_app/features/users/data/repositories/user_repository_impl.dart';
import 'package:offline_first_movie_app/features/users/domain/repositories/user_repositary.dart';
import 'package:offline_first_movie_app/features/users/domain/usecases/add_user.dart';
import 'package:offline_first_movie_app/features/users/domain/usecases/get_users.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_bloc.dart';

// MOVIES
import 'package:offline_first_movie_app/features/movies/data/datasources/movie_remote_datasource.dart';
import 'package:offline_first_movie_app/features/movies/data/repositories/movie_repository_impl.dart';
import 'package:offline_first_movie_app/features/movies/domain/repositories/movie_repository.dart';
import 'package:offline_first_movie_app/features/movies/domain/usecases/get_movies.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // =======================
  // 🔧 CORE
  // =======================

  sl.registerLazySingleton(() => DioClient().dio);
  sl.registerLazySingleton(() => Connectivity());

  sl.registerLazySingleton(() => ConnectivityService(sl()));
  sl.registerLazySingleton(() => AppDatabase());

  // =======================
  // 👤 USERS FEATURE
  // =======================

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

  // =======================
  // 🎬 MOVIES FEATURE
  // =======================

  // DataSource
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(sl(), sl()),
  );

  // Usecases
  sl.registerLazySingleton(() => GetMovies(sl()));
  sl.registerLazySingleton(() => GetMovieDetail(sl())); // 🔥 FIX ADDED

  // Bloc
  sl.registerFactory(() => MovieBloc(sl(), sl(), sl()));
}
