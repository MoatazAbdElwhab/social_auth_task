import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/di/injectable.dart';
import 'package:social_auth_task/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/device_selection_widget/device_selection_widget.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/settings_page_listeners.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/web_url_widget/web_url_widget.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SettingsCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Settings'),
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        body: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const WebUrlWidget(),
                  const SizedBox(height: 20),
                  const DeviceSelectionWidget(),
                  const SettingsPageListeners(),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: context.read<SettingsCubit>().signOut,
                    child: const Text('Sign Out'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
