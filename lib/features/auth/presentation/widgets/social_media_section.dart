import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/services/auth_services.dart';
import 'package:social_auth_task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:social_auth_task/features/auth/presentation/widgets/login_page_listener.dart';
import 'package:social_auth_task/features/auth/presentation/widgets/social_media_button.dart';

class SocialMediaSection extends StatelessWidget {
  const SocialMediaSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (previous, current) =>
          previous.signInState != current.signInState,
      builder: (context, state) {
        return Column(
          children: [
            if (state.isLoading)
              const CircularProgressIndicator(color: Colors.white),
            if (!state.isLoading)
              ...AuthMethod.values.map(
                (authMethod) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: SocialMediaButton(authMethod: authMethod),
                ),
              ),
            const LoginPageListener(),
          ],
        );
      },
    );
  }
}
