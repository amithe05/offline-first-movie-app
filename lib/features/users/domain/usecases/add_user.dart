import 'package:offline_first_movie_app/features/users/domain/repositories/user_repositary.dart';

class AddUser {
  final UserRepository repository;

  AddUser(this.repository);

  Future<void> call(String name, String job) {
    return repository.addUser(name, job);
  }
}
