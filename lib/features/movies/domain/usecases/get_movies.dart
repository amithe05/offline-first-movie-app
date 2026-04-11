import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetMovies {
  final MovieRepository repository;

  GetMovies(this.repository);

  Future<List<Movie>> call(int page, int userId) {
    return repository.getMovies(page, userId);
  }
}

class GetMovieDetail {
  final MovieRepository repository;

  GetMovieDetail(this.repository);

  Future<Movie> call(int id) {
    return repository.getMovieDetail(id);
  }
}
