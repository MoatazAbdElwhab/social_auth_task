import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/base/base_state.dart';
import 'package:social_auth_task/core/routes/routes.dart';
import 'package:social_auth_task/core/utils/ui_utils.dart';
import 'package:social_auth_task/features/settings/presentation/cubit/settings_cubit.dart';

class SettingsPageListeners extends StatelessWidget {
  const SettingsPageListeners({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocListener<SettingsCubit, SettingsState>(
          listenWhen: (previous, current) =>
              previous.saveSettingsState != current.saveSettingsState,
          listener: (context, state) {
            switch (state.saveSettingsState) {
              case BaseLoadingState():
                UiUtils.showLoading(context);
                break;
              case BaseSuccessState():
                UiUtils.hideLoading(context);
                UiUtils.showSuccessSnackBar(
                  context,
                  'Settings saved successfully',
                );
                break;
              case BaseErrorState(failure: final failure):
                UiUtils.hideLoading(context);
                UiUtils.showErrorSnackBar(context, failure.message);
                break;
              default:
                break;
            }
          },
          child: const SizedBox.shrink(),
        ),
        BlocListener<SettingsCubit, SettingsState>(
          listenWhen: (previous, current) =>
              previous.signOutState != current.signOutState,
          listener: (context, state) {
            switch (state.signOutState) {
              case BaseLoadingState():
                UiUtils.showLoading(context);
                break;
              case BaseSuccessState():
                UiUtils.hideLoading(context);
                UiUtils.showSuccessSnackBar(context, 'Signed out successfully');
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.loginPage,
                  (route) => false,
                );
                break;
              case BaseErrorState(failure: final failure):
                UiUtils.hideLoading(context);
                UiUtils.showErrorSnackBar(context, failure.message);
                break;
              default:
                break;
            }
          },
          child: const SizedBox.shrink(),
        ),
      ],
    );
  }
}
