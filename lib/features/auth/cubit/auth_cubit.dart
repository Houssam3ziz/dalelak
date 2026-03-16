import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/user_model.dart';
import '../data/repository/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState()) {
    _subscription = _repository.authStateChanges.listen(_onAuthChanged);
  }

  final AuthRepository _repository;
  late final StreamSubscription<UserModel?> _subscription;

  void _onAuthChanged(UserModel? user) {
    if (user != null) {
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    } else {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _repository.signInWithGoogle();
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: e.toString(),
        ));
      }
    }
  }

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _repository.signInWithEmailAndPassword(email, password);
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: e.toString(),
        ));
      }
    }
  }

  Future<void> signUpWithEmailAndPassword(
    String email,
    String password, {
    String? firstName,
    String? lastName,
    String? phone,
    String? address,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _repository.signUpWithEmailAndPassword(
        email,
        password,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        address: address,
      );
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: e.toString(),
        ));
      }
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}

extension on AuthState {
  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
