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

class Bookmarks extends Table {
  IntColumn get id => integer()();
  IntColumn get userId => integer()();
  TextColumn get title => text()();
  TextColumn get poster => text()();

  @override
  Set<Column> get primaryKey => {id, userId};
}

@DriftDatabase(tables: [Users, Bookmarks])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> insertUser(UsersCompanion user) => into(users).insert(user);

  Future<List<User>> getAllUsers() => select(users).get();

  Future<List<User>> getUnsyncedUsers() =>
      (select(users)..where((u) => u.isSynced.equals(false))).get();

  Future<void> markSynced(int id) =>
      (update(users)..where((u) => u.id.equals(id))).write(
        const UsersCompanion(isSynced: Value(true)),
      );

  Future<void> addBookmark({
    required int movieId,
    required int userId,
    required String title,
    required String poster,
  }) async {
    print("🔥 INSERTING BOOKMARK: $movieId");

    await into(bookmarks).insert(
      BookmarksCompanion(
        id: Value(movieId),
        userId: Value(userId),
        title: Value(title),
        poster: Value(poster),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<List<Bookmark>> getBookmarks(int userId) =>
      (select(bookmarks)..where((b) => b.userId.equals(userId))).get();

  Future<void> removeBookmark(int movieId, int userId) => (delete(
    bookmarks,
  )..where((b) => b.id.equals(movieId) & b.userId.equals(userId))).go();

  Future<bool> isBookmarked(int movieId, int userId) async {
    final result = await (select(
      bookmarks,
    )..where((b) => b.id.equals(movieId) & b.userId.equals(userId))).get();

    return result.isNotEmpty;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.db'));
    return NativeDatabase(file);
  });
}
