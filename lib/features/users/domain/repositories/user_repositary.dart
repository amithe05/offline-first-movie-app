import 'package:offline_first_movie_app/features/users/domain/entities/user.dart';

abstract class UserRepository {
  Future<List<User>> getUsers(int page);
  Future<void> addUser(String name, String job);
}
