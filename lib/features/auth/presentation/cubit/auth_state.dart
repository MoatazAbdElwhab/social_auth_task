part of 'auth_cubit.dart';

class AuthState extends Equatable {
  final BaseState? signInState;
  final BaseState? signOutState;
  final UserEntity? user;

  const AuthState({
    this.signInState,
    this.signOutState,
    this.user,
  });

  AuthState copyWith({
    BaseState? signInState,
    BaseState? signOutState,
    UserEntity? user,
  }) {
    return AuthState(
      signInState: signInState ?? this.signInState,
      signOutState: signOutState ?? this.signOutState,
      user: user ?? this.user,
    );
  }

  bool get isAuthenticated => user != null;

  bool get isLoading =>
      signInState is BaseLoadingState || signOutState is BaseLoadingState;

  @override
  List<Object?> get props => [signInState, signOutState, user];
}
