import 'package:offline_first_movie_app/core/database/app_database.dart';
import 'package:offline_first_movie_app/features/users/data/datasources/user_remote_datasources.dart';

class SyncService {
  final AppDatabase db;
  final UserRemoteDataSource remote;

  SyncService(this.db, this.remote);

  Future<void> syncUsers() async {
    final unsynced = await db.getUnsyncedUsers();

    for (final user in unsynced) {
      try {
        await remote.addUser(user.name, user.job);
        await db.markSynced(user.id);
      } catch (_) {
        // ignore
      }
    }
  }
}
