import 'package:offline_first_movie_app/features/movies/domain/entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies(int page, int userId);

  Future<void> toggleBookmark(Movie movie, int userId);

  Future<List<Movie>> getBookmarks(int userId);

  Future<bool> isBookmarked(int movieId, int userId);

  Future<Movie> getMovieDetail(int id);
}
