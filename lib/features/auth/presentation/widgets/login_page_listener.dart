import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/base/base_state.dart';
import 'package:social_auth_task/core/routes/routes.dart';
import 'package:social_auth_task/core/utils/ui_utils.dart';
import 'package:social_auth_task/features/auth/presentation/cubit/auth_cubit.dart';

class LoginPageListener extends StatelessWidget {
  const LoginPageListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        switch (state.signInState) {
          case BaseErrorState(failure: final failure):
            UiUtils.showErrorSnackBar(context, failure.message);
            break;
          case BaseSuccessState():
            UiUtils.showSuccessSnackBar(context, 'Signed in successfully');
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.settingsPage,
              (route) => false,
            );
            break;
          default:
        }
      },
      child: const SizedBox.shrink(),
    );
  }
}
