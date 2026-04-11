import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getMovies(int page);
  Future<MovieModel> getMovieDetail(int id);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final Dio dio;

  MovieRemoteDataSourceImpl(this.dio);

  @override
  Future<List<MovieModel>> getMovies(int page) async {
    final apiKey = dotenv.env['MOVIE_API_KEY'];
    final response = await dio.get(
      'https://api.themoviedb.org/3/trending/movie/day',
      queryParameters: {'page': page, 'api_key': apiKey},
    );

    final List data = response.data['results'];

    return data.map((e) => MovieModel.fromJson(e)).toList();
  }

  @override
  Future<MovieModel> getMovieDetail(int id) async {
    final apiKey = dotenv.env['MOVIE_API_KEY'];

    final response = await dio.get(
      'https://api.themoviedb.org/3/movie/$id',
      queryParameters: {'api_key': apiKey},
    );

    return MovieModel.fromJson(response.data);
  }
}
