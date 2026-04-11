import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_event.dart';
import 'package:offline_first_movie_app/features/movies/presentation/bloc/movie_state.dart';

class MovieDetailScreen extends StatefulWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  @override
  void initState() {
    super.initState();

    // 🔥 Trigger API call
    context.read<MovieBloc>().add(FetchMovieDetail(widget.movieId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Details"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          // 🔄 Loading
          if (state.isDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final movie = state.selectedMovie;

          // ❌ No data
          if (movie == null) {
            return const Center(child: Text("No data available"));
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🎬 Poster
                Image.network(
                  movie.poster,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 300,
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image, size: 80),
                    );
                  },
                ),

                const SizedBox(height: 16),

                // 🎬 Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    movie.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // ⭐ Rating
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "⭐ Rating: ${movie.rating?.toStringAsFixed(1) ?? "N/A"}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),

                const SizedBox(height: 8),

                // 📅 Release Date
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "📅 Release Date: ${movie.releaseDate}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),

                const SizedBox(height: 16),

                // 📝 Overview
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    movie.overview ?? "No description available",
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}
