import 'package:equatable/equatable.dart';
import 'package:dharmik_task_ftfl/models/user_model.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {
  const UserInitial();
}

class UserLoading extends UserState {
  const UserLoading();
}

class UserLoaded extends UserState {
  final UserModel userModel;
  final int currentIndex;

  const UserLoaded(this.userModel, {this.currentIndex = 0});

  UserLoaded copyWith({
    UserModel? userModel,
    int? currentIndex,
  }) {
    return UserLoaded(
      userModel ?? this.userModel,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  List<Object?> get props => [userModel, currentIndex];
}

class UserError extends UserState {
  final String message;

  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}
