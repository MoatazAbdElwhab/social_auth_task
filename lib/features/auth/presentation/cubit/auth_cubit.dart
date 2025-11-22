import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/base/base_state.dart';
import 'package:social_auth_task/core/services/auth_services.dart';
import 'package:social_auth_task/features/auth/domain/entities/user_entity.dart';
import 'package:social_auth_task/features/auth/domain/usecases/sign_in.dart';
import 'package:social_auth_task/features/auth/domain/usecases/sign_out.dart';

part 'auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final SignIn _signIn;
  final SignOut _signOut;

  AuthCubit(this._signIn, this._signOut) : super(const AuthState());

  Future<void> signIn(AuthMethod authMethod) async {
    if (state.signInState is BaseLoadingState) return;

    emit(state.copyWith(signInState: BaseLoadingState()));

    final result = await _signIn(authMethod);

    result.fold(
      (failure) {
        emit(state.copyWith(signInState: BaseErrorState(failure)));
      },
      (user) => emit(
        state.copyWith(
          signInState: BaseSuccessState(data: user),
          user: user,
        ),
      ),
    );
  }

  Future<void> signOut() async {
    emit(state.copyWith(signOutState: BaseLoadingState()));

    final result = await _signOut();

    result.fold(
      (failure) => emit(state.copyWith(signOutState: BaseErrorState(failure))),
      (_) => emit(state.copyWith(signOutState: BaseSuccessState(), user: null)),
    );
  }
}
