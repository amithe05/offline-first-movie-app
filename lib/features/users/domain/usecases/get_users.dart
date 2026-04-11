import 'package:offline_first_movie_app/features/users/domain/entities/user.dart';
import 'package:offline_first_movie_app/features/users/domain/repositories/user_repositary.dart';

class GetUsers {
  final UserRepository repository;
  GetUsers(this.repository);

  Future<List<User>> call(int page) async {
    return await repository.getUsers(page);
  }
}
