import '../../domain/entities/movie.dart';

class MovieState {
  final List<Movie> movies;
  final int page;
  final bool isLoading;
  final bool hasReachedMax;

  // 🔥 ADD THESE
  final Movie? selectedMovie;
  final bool isDetailLoading;
  final Set<int> bookmarkedIds;

  MovieState({
    required this.movies,
    required this.page,
    required this.isLoading,
    required this.hasReachedMax,
    required this.selectedMovie,
    required this.isDetailLoading,
    required this.bookmarkedIds,
  });

  factory MovieState.initial() {
    return MovieState(
      movies: [],
      page: 1,
      isLoading: false,
      hasReachedMax: false,
      selectedMovie: null, // 🔥
      isDetailLoading: false,
      bookmarkedIds: {}, // 🔥
    );
  }

  MovieState copyWith({
    List<Movie>? movies,
    int? page,
    bool? isLoading,
    bool? hasReachedMax,
    Movie? selectedMovie,
    bool? isDetailLoading,
    Set<int>? bookmarkedIds,
  }) {
    return MovieState(
      movies: movies ?? this.movies,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      selectedMovie: selectedMovie ?? this.selectedMovie,
      isDetailLoading: isDetailLoading ?? this.isDetailLoading,
      bookmarkedIds: bookmarkedIds ?? this.bookmarkedIds,
    );
  }
}
