import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../repos/user_repo.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepo _userRepo;

  UserBloc(this._userRepo) : super(const UserInitial()) {
    on<LoadUsers>(_loadUsers);
    on<RefreshUsers>(_refreshUsers);
    on<ChangeUserIndex>(_changeUserIndex);
  }

  void _changeUserIndex(ChangeUserIndex event, Emitter<UserState> emit) {
    if (state is UserLoaded) {
      final currentState = state as UserLoaded;
      emit(currentState.copyWith(currentIndex: event.index));
    }
  }

  Future<void> _loadUsers(LoadUsers event, Emitter<UserState> emit) async {
    emit(const UserLoading());

    try {
      final Map<String, dynamic> qp = {'results': 20};

      final userModel = await _userRepo.getUsers(qp: qp);

      emit(UserLoaded(userModel));
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrint(s.toString());
      emit(UserError(e.toString()));
    }
  }

  Future<void> _refreshUsers(
    RefreshUsers event,
    Emitter<UserState> emit,
  ) async {
    try {
      final Map<String, dynamic> qp = {'results': 20};
      final userModel = await _userRepo.getUsers(qp: qp);

      emit(UserLoaded(userModel));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
