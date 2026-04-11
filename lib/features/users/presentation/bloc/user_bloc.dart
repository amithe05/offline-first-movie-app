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

  Future<void> _onAddUser(AddUserEvent event, Emitter<UserState> emit) async {
    try {
      await addUser(event.name, event.job);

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
