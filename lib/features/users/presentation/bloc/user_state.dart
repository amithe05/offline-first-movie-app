import 'package:equatable/equatable.dart';
import 'package:offline_first_movie_app/features/users/domain/entities/user.dart';

class UserState extends Equatable {
  final List<User> users;
  final int page;
  final bool isLoading;
  final bool hasReachedMax;

  const UserState({
    required this.users,
    required this.page,
    required this.isLoading,
    required this.hasReachedMax,
  });

  factory UserState.initial() {
    return const UserState(
      users: [],
      page: 1,
      isLoading: false,
      hasReachedMax: false,
    );
  }

  UserState copyWith({
    List<User>? users,
    int? page,
    bool? isLoading,
    bool? hasReachedMax,
  }) {
    return UserState(
      users: users ?? this.users,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [users, page, isLoading, hasReachedMax];
}
