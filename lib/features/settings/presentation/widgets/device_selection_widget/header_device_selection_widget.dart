import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/features/settings/presentation/cubit/settings_cubit.dart';

class HeaderDeviceSelectionWidget extends StatelessWidget {
  const HeaderDeviceSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SettingsCubit>();
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.indigo.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.bluetooth, color: Colors.indigo, size: 20),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Bluetooth & Wifi Devices',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        ValueListenableBuilder(
          valueListenable: cubit.isScanning,
          builder: (context, isScanning, child) {
            return ElevatedButton.icon(
              onPressed: isScanning ? cubit.stopScan : cubit.scanDevices,
              icon: Icon(isScanning ? Icons.stop : Icons.search, size: 16),
              label: Text(isScanning ? 'Stop' : 'Scan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: isScanning ? Colors.red : Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
