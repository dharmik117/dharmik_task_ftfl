import 'package:equatable/equatable.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class LoadUsers extends UserEvent {
  const LoadUsers();
}

class RefreshUsers extends UserEvent {
  const RefreshUsers();
}

class ChangeUserIndex extends UserEvent {
  final int index;

  const ChangeUserIndex(this.index);

  @override
  List<Object?> get props => [index];
}
