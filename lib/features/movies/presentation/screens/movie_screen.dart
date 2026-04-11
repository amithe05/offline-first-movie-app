import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_event.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_state.dart';
import 'package:offline_first_movie_app/features/movies/presentation/screens/movie_details_screen.dart';
import 'package:offline_first_movie_app/features/movies/presentation/widgets/movie_shimmer.dart';

class MoviesScreen extends StatefulWidget {
  final int userId;

  const MoviesScreen({super.key, required this.userId});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MovieBloc>().add(FetchMovies(widget.userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          "Movies",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
      ),

      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state.isLoading && state.movies.isEmpty) {
            return const MovieShimmer();
          }

          if (state.movies.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.movie_outlined,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "No movies available",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.movies.length,
            itemBuilder: (context, index) {
              final movie = state.movies[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<MovieBloc>(),
                          child: MovieDetailScreen(movieId: movie.id),
                        ),
                      ),
                    );
                  },

                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      movie.poster,
                      width: 50,
                      height: 70,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 50,
                        height: 70,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image),
                      ),
                    ),
                  ),

                  title: Text(
                    movie.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  subtitle: Text(
                    movie.releaseDate.isNotEmpty
                        ? movie.releaseDate
                        : "Release date not available",
                    style: const TextStyle(fontSize: 13),
                  ),

                  trailing: IconButton(
                    icon: Icon(
                      movie.isBookmarked
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      color: Colors.blue,
                    ),
                    onPressed: () {
                      context.read<MovieBloc>().add(
                        ToggleBookmark(movie, widget.userId),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
