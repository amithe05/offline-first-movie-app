abstract class UserEvent {}

class FetchUsers extends UserEvent {}

class LoadMoreUsers extends UserEvent {}

class AddUserEvent extends UserEvent {
  final String name;
  final String job;

  AddUserEvent(this.name, this.job);
}
