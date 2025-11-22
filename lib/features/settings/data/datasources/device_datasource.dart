import 'package:social_auth_task/features/settings/data/models/network_device_model.dart';

abstract class DeviceDataSource {
  Stream<List<NetworkDeviceModel>> scanNetworkDevices();

  Future<void> stopScan();
}
