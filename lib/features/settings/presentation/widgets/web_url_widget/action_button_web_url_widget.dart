import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/routes/routes.dart';
import 'package:social_auth_task/core/utils/loading_widget.dart';
import 'package:social_auth_task/features/settings/presentation/cubit/settings_cubit.dart';

class ActionButtonWebUrlWidget extends StatelessWidget {
  const ActionButtonWebUrlWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SettingsCubit>();
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: cubit.saveWebUrl,
            icon: cubit.state.isSaving
                ? const LoadingWidget()
                : const Icon(Icons.save),
            label: Text('Save URL'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ValueListenableBuilder(
          valueListenable: cubit.isWebUrlValid,
          builder: (context, isWebUrlValid, child) {
            return Expanded(
              child: ElevatedButton.icon(
                onPressed: isWebUrlValid
                    ? () {
                        Navigator.of(context).pushNamed(
                          Routes.webviewPage,
                          arguments: cubit.state.url!,
                        );
                      }
                    : null,
                icon: const Icon(Icons.open_in_browser),
                label: const Text('Open WebView'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
