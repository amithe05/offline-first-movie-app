import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_movie_app/features/movies/domain/entities/movie.dart';
import 'package:offline_first_movie_app/features/movies/domain/repositories/movie_repository.dart';
import '../../domain/usecases/get_movies.dart';
import 'movie_event.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final GetMovies getMovies;
  final MovieRepository repository;
  final GetMovieDetail getMovieDetail;

  MovieBloc(this.getMovies, this.repository, this.getMovieDetail)
    : super(MovieState.initial()) {
    on<FetchMovies>(_onFetchMovies);
    on<LoadMoreMovies>(_onLoadMoreMovies);
    on<ToggleBookmark>(_onToggleBookmark);
    on<FetchMovieDetail>(_onFetchMovieDetail);
  }

  // ===============================
  // 🎬 FETCH MOVIES (WITH USER ID)
  // ===============================
  Future<void> _onFetchMovies(
    FetchMovies event,
    Emitter<MovieState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));

      // 🔥 PASS USER ID
      final movies = await getMovies(1, event.userId);

      emit(
        state.copyWith(
          movies: movies,
          page: 1,
          isLoading: false,
          hasReachedMax: movies.isEmpty,
        ),
      );
    } catch (e) {
      print("FetchMovies Error: $e");
      emit(state.copyWith(isLoading: false));
    }
  }

  // ===============================
  // 📄 PAGINATION
  // ===============================
  Future<void> _onLoadMoreMovies(
    LoadMoreMovies event,
    Emitter<MovieState> emit,
  ) async {
    try {
      if (state.hasReachedMax) return;

      final nextPage = state.page + 1;

      // 🔥 PASS USER ID HERE ALSO
      final movies = await getMovies(nextPage, event.userId);

      emit(
        state.copyWith(
          movies: [...state.movies, ...movies],
          page: nextPage,
          hasReachedMax: movies.isEmpty,
        ),
      );
    } catch (e) {
      print("LoadMore Error: $e");
    }
  }

  // ===============================
  // 🎬 FETCH MOVIE DETAIL
  // ===============================
  Future<void> _onFetchMovieDetail(
    FetchMovieDetail event,
    Emitter<MovieState> emit,
  ) async {
    try {
      emit(state.copyWith(isDetailLoading: true));

      final movie = await getMovieDetail(event.movieId);

      emit(state.copyWith(selectedMovie: movie, isDetailLoading: false));
    } catch (e) {
      print("Detail Error: $e");
      emit(state.copyWith(isDetailLoading: false));
    }
  }

  // ===============================
  // 🔖 TOGGLE BOOKMARK (FIXED)
  // ===============================
  Future<void> _onToggleBookmark(
    ToggleBookmark event,
    Emitter<MovieState> emit,
  ) async {
    try {
      await repository.toggleBookmark(event.movie, event.userId);

      // 🔥 ALWAYS REFRESH FROM SOURCE OF TRUTH
      add(FetchMovies(event.userId));
    } catch (e) {
      print("Bookmark Error: $e");
    }
  }
}
