import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/utils/validator.dart';
import 'package:social_auth_task/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/web_url_widget/action_button_web_url_widget.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/web_url_widget/header_web_url_widget.dart';

class WebUrlWidget extends StatelessWidget {
  const WebUrlWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SettingsCubit>();
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderWebUrlWidget(),
            const SizedBox(height: 20),
            TextFormField(
              keyboardType: TextInputType.url,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validator.isWebUrlValid,

              controller: cubit.webUrlController,
              onChanged: (value) => cubit.validateWebUrl(),
              decoration: InputDecoration(
                labelText: 'Enter Web URL',
                hintText: 'https://example.com',
                prefixIcon: const Icon(Icons.link),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const ActionButtonWebUrlWidget(),
          ],
        ),
      ),
    );
  }
}
