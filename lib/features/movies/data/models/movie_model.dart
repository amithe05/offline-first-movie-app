import 'package:offline_first_movie_app/features/movies/domain/entities/movie.dart';

class MovieModel extends Movie {
  MovieModel({
    required super.id,
    required super.title,
    required super.poster,
    required super.releaseDate,
    super.overview,
    super.rating,
    super.isBookmarked, // 🔥 IMPORTANT
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      poster: json['poster_path'] != null
          ? "https://image.tmdb.org/t/p/w185${json['poster_path']}"
          : "",
      releaseDate: json['release_date'] ?? "",
      overview: json['overview'],
      rating: (json['vote_average'] ?? 0).toDouble(),

      // 🔥 DEFAULT (will be overridden by DB merge)
      isBookmarked: false,
    );
  }
}
