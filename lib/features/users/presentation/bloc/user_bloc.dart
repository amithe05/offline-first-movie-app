import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_movie_app/features/users/domain/usecases/add_user.dart';
import 'package:offline_first_movie_app/features/users/domain/usecases/get_users.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_event.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsers getUsers;
  final AddUser addUser;

  UserBloc(this.getUsers, this.addUser) : super(UserState.initial()) {
    on<FetchUsers>(_onFetchUsers);
    on<LoadMoreUsers>(_onLoadMoreUsers);
    on<AddUserEvent>(_onAddUser);
  }

  // 🔥 FETCH USERS
  Future<void> _onFetchUsers(FetchUsers event, Emitter<UserState> emit) async {
    try {
      emit(state.copyWith(isLoading: true));

      final users = await getUsers(1);

      emit(
        state.copyWith(
          users: users,
          page: 1,
          isLoading: false,
          hasReachedMax: users.isEmpty,
        ),
      );
    } catch (e) {
      print("FetchUsers Error: $e");

      emit(state.copyWith(isLoading: false));
    }
  }

  // 🔥 LOAD MORE USERS (PAGINATION)
  Future<void> _onLoadMoreUsers(
    LoadMoreUsers event,
    Emitter<UserState> emit,
  ) async {
    try {
      if (state.hasReachedMax || state.isLoading) return;

      emit(state.copyWith(isLoading: true));

      final nextPage = state.page + 1;
      final users = await getUsers(nextPage);

      emit(
        state.copyWith(
          users: [...state.users, ...users],
          page: nextPage,
          isLoading: false,
          hasReachedMax: users.isEmpty,
        ),
      );
    } catch (e) {
      print("LoadMore Error: $e");

      emit(state.copyWith(isLoading: false));
    }
  }

  // 🔥 ADD USER (OFFLINE-FIRST + STABLE)
  Future<void> _onAddUser(AddUserEvent event, Emitter<UserState> emit) async {
    try {
      // Save user
      await addUser(event.name, event.job);

      // 🔥 Immediately fetch fresh data (NO event dispatch)
      emit(state.copyWith(isLoading: true));

      final users = await getUsers(1);

      emit(
        state.copyWith(
          users: users,
          page: 1,
          isLoading: false,
          hasReachedMax: users.isEmpty,
        ),
      );
    } catch (e) {
      print("AddUser Error: $e");
      emit(state.copyWith(isLoading: false));
    }
  }
}
