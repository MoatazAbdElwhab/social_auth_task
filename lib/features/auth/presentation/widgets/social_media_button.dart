import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/services/auth_services.dart';
import 'package:social_auth_task/features/auth/presentation/cubit/auth_cubit.dart';

class SocialMediaButton extends StatelessWidget {
  final AuthMethod authMethod;
  const SocialMediaButton({super.key, required this.authMethod});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () => cubit.signIn(authMethod),
        style: ElevatedButton.styleFrom(
          backgroundColor: authMethod.backgroundColor,
          foregroundColor: authMethod.textColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(authMethod.icon, size: 24),
            const SizedBox(width: 12),
            Text(
              authMethod.displayName,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
