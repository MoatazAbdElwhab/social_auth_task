import 'package:flutter/material.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/device_selection_widget/device_dropdown_widget.dart';
import 'package:social_auth_task/features/settings/presentation/widgets/device_selection_widget/header_device_selection_widget.dart';

class DeviceSelectionWidget extends StatelessWidget {
  const DeviceSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderDeviceSelectionWidget(),
            const SizedBox(height: 16),
            const DeviceDropdownWidget(),
          ],
        ),
      ),
    );
  }
}
