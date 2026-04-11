import 'package:drift/drift.dart';
import 'package:offline_first_movie_app/features/movies/domain/entities/movie.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remote;
  final AppDatabase db;

  MovieRepositoryImpl(this.remote, this.db);

  @override
  Future<List<Movie>> getMovies(int page, int userId) async {
    try {
      final movies = await remote.getMovies(page);

      final bookmarks = await db.getBookmarks(userId);
      final bookmarkedIds = bookmarks.map((e) => e.id).toSet();

      return movies.map((movie) {
        return movie.copyWith(isBookmarked: bookmarkedIds.contains(movie.id));
      }).toList();
    } catch (e) {
      print("🔥 API FAILED → USING LOCAL DB");

      // 🔥 FALLBACK TO BOOKMARKS ONLY
      final bookmarks = await db.getBookmarks(userId);

      return bookmarks.map((b) {
        return Movie(
          id: b.id,
          title: b.title,
          poster: b.poster,
          releaseDate: "",
          overview: "Saved offline",
          rating: 0,
          isBookmarked: true,
        );
      }).toList();
    }
  }

  @override
  Future<void> toggleBookmark(Movie movie, int userId) async {
    final exists = await isBookmarked(movie.id, userId);

    if (exists) {
      await db.removeBookmark(movie.id, userId);
    } else {
      await db.addBookmark(
        movieId: movie.id,
        userId: userId,
        title: movie.title,
        poster: movie.poster,
      );
      print("✅ Added bookmark: ${movie.id}");
    }
    final all = await db.getBookmarks(userId);
    print("🔥 ALL BOOKMARKS: $all");
  }

  @override
  Future<List<Movie>> getBookmarks(int userId) async {
    final data = await db.getBookmarks(userId);

    return data
        .map(
          (e) => Movie(
            id: e.id,
            title: e.title,
            poster: e.poster,
            releaseDate: "",
          ),
        )
        .toList();
  }

  @override
  Future<bool> isBookmarked(int movieId, int userId) async {
    return await db.isBookmarked(movieId, userId);
  }

  @override
  Future<Movie> getMovieDetail(int id) async {
    return await remote.getMovieDetail(id);
  }
}
