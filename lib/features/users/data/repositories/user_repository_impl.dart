import 'package:drift/drift.dart';
import 'package:offline_first_movie_app/core/database/app_database.dart'
    hide User;
import 'package:offline_first_movie_app/core/network/connectivity_service.dart';
import 'package:offline_first_movie_app/features/users/data/datasources/user_remote_datasources.dart';
import 'package:offline_first_movie_app/features/users/domain/entities/user.dart';
import 'package:offline_first_movie_app/features/users/domain/repositories/user_repositary.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final AppDatabase db;
  final ConnectivityService connectivity;

  UserRepositoryImpl(this.remoteDataSource, this.db, this.connectivity);

  @override
  Future<List<User>> getUsers(int page) async {
    final localUsers = await _getLocalUsers();

    List<User> remoteUsers = [];

    try {
      remoteUsers = await remoteDataSource.getUsers(page);
    } catch (e) {
      print("Remote fetch failed: $e");
    }

    if (page == 1) {
      return [...localUsers, ...remoteUsers];
    }

    return remoteUsers;
  }

  @override
  Future<void> addUser(String name, String job) async {
    final isOnline = await connectivity.isOnline();

    if (isOnline) {
      try {
        await remoteDataSource.addUser(name, job);
      } catch (_) {
        await _saveOffline(name, job);
      }
    } else {
      await _saveOffline(name, job);
    }
  }

  Future<void> _saveOffline(String name, String job) async {
    await db.insertUser(
      UsersCompanion(
        name: Value(name),
        job: Value(job),
        isSynced: const Value(false),
      ),
    );
  }

  Future<List<User>> _getLocalUsers() async {
    final localUsers = await db.getAllUsers();

    return localUsers.map((e) {
      return User(
        id: e.id,
        firstName: e.name,
        lastName: "",
        avatar: "https://i.pravatar.cc/150?img=${e.id}",
      );
    }).toList();
  }
}
