import 'package:dio/dio.dart';
import 'package:offline_first_movie_app/features/users/data/models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers(int page);
  Future<void> addUser(String name, String job);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl(this.dio);

  @override
  Future<List<UserModel>> getUsers(int page) async {
    final response = await dio.get('https://reqres.in/api/users?page=$page');
    print(response.data);
    final List data = response.data['data'];
    print(data);

    return data.map((e) => UserModel.fromJson(e)).toList();
  }

  @override
  Future<void> addUser(String name, String job) async {
    final response = await dio.post(
      'https://reqres.in/api/users',
      data: {"name": name, "job": job},
    );

    print("User created: ${response.data}");
  }
}
