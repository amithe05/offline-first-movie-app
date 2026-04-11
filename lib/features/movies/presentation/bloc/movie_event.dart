import '../../domain/entities/movie.dart';

abstract class MovieEvent {}

class ToggleBookmark extends MovieEvent {
  final Movie movie;
  final int userId;

  ToggleBookmark(this.movie, this.userId);
}

// 🔥 ADD THIS (YOUR ERROR FIX)
class FetchMovieDetail extends MovieEvent {
  final int movieId;

  FetchMovieDetail(this.movieId);
}

class FetchMovies extends MovieEvent {
  final int userId;
  FetchMovies(this.userId);
}

class LoadMoreMovies extends MovieEvent {
  final int userId;
  LoadMoreMovies(this.userId);
}
