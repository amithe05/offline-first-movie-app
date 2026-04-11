import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get job => text()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [Users])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // 🔥 INSERT
  Future<int> insertUser(UsersCompanion user) => into(users).insert(user);

  // 🔥 GET ALL USERS (better than only unsynced)
  Future<List<User>> getAllUsers() => select(users).get();

  // 🔥 GET UNSYNCED USERS
  Future<List<User>> getUnsyncedUsers() =>
      (select(users)..where((u) => u.isSynced.equals(false))).get();

  // 🔥 MARK AS SYNCED
  Future<void> markSynced(int id) =>
      (update(users)..where((u) => u.id.equals(id))).write(
        const UsersCompanion(isSynced: Value(true)),
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.db'));
    return NativeDatabase(file);
  });
}
