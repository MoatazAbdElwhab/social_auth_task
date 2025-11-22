import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/base/base_state.dart';

import '../../../data/models/network_device_model.dart';
import '../../cubit/settings_cubit.dart';
import 'device_dropdown_item_widget.dart';

class DeviceDropdownWidget extends StatelessWidget {
  const DeviceDropdownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SettingsCubit>();
    return BlocSelector<SettingsCubit, SettingsState, BaseState?>(
      selector: (state) => state.scanDevicesState,
      builder: (context, scanDevicesState) => ValueListenableBuilder(
        valueListenable: cubit.selectedDevice,
        builder: (context, selectedDevice, child) {
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<NetworkDeviceModel>(
                isExpanded: true,
                value: selectedDevice,
                hint: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.bluetooth_disabled,
                        color: Colors.grey.shade600,
                        size: 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          cubit.state.isDevicesEmpty
                              ? 'No devices found. Tap scan'
                              : 'Select a device',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                items: cubit.state.devices?.map((device) {
                  return buildDeviceDropdownItem(device);
                }).toList(),
                onChanged: cubit.state.isDevicesEmpty
                    ? null
                    : cubit.selectDevice,
                borderRadius: BorderRadius.circular(10),
                dropdownColor: Colors.white,
                icon: Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Icon(
                    Icons.arrow_drop_down,
                    color: cubit.state.isDevicesEmpty
                        ? Colors.grey.shade400
                        : Colors.indigo,
                  ),
                ),
                style: const TextStyle(color: Colors.black87, fontSize: 14),
              ),
            ),
          );
        },
      ),
    );
  }
}
