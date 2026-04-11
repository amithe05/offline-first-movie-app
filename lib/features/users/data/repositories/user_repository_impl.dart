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

  // 🔥 FINAL STABLE GET USERS
  @override
  Future<List<User>> getUsers(int page) async {
    // ✅ Always get local users first (source of truth)
    final localUsers = await _getLocalUsers();

    List<User> remoteUsers = [];

    try {
      remoteUsers = await remoteDataSource.getUsers(page);
    } catch (e) {
      print("Remote fetch failed: $e");
    }

    // ✅ Page 1 → merge local + remote
    if (page == 1) {
      return [...localUsers, ...remoteUsers];
    }

    // ✅ Other pages → only remote
    return remoteUsers;
  }

  // 🔥 ADD USER (OFFLINE-FIRST)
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

  // 🔥 SAVE TO LOCAL DB
  Future<void> _saveOffline(String name, String job) async {
    await db.insertUser(
      UsersCompanion(
        name: Value(name),
        job: Value(job),
        isSynced: const Value(false),
      ),
    );
  }

  // 🔥 GET ALL LOCAL USERS (IMPORTANT FIX)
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
