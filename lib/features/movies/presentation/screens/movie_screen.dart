import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_movie_app/features/movies/domain/entities/movie.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_event.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_state.dart';
import 'package:offline_first_movie_app/features/movies/presentation/screens/movie_details_screen.dart';
import 'package:offline_first_movie_app/features/users/domain/entities/user.dart';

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
    context.read<MovieBloc>().add(FetchMovies(widget.userId)); // 🔥 important
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movies"), backgroundColor: Colors.blue),

      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state.isLoading && state.movies.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: state.movies.length,
            itemBuilder: (context, index) {
              final movie = state.movies[index];
              final isBookmarked = movie.isBookmarked;

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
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

                  leading: Image.network(
                    movie.poster,
                    width: 50,
                    fit: BoxFit.cover,
                  ),

                  title: Text(
                    movie.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(movie.releaseDate),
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
