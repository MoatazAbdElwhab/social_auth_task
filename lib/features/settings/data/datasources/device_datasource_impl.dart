import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/services/printer/base/printer_device.dart';
import 'package:social_auth_task/core/services/printer/base/printer_service.dart';
import 'package:social_auth_task/features/settings/data/datasources/device_datasource.dart';
import 'package:social_auth_task/features/settings/data/models/network_device_model.dart';

@Injectable(as: DeviceDataSource)
class DeviceDataSourceImpl implements DeviceDataSource {
  final PrinterService _bluetoothAndWifiPrinterService;

  DeviceDataSourceImpl(
    @Named('bluetooth_and_wifi_printer_service')
    this._bluetoothAndWifiPrinterService,
  );

  @override
  Stream<List<NetworkDeviceModel>> scanNetworkDevices() {
    return _bluetoothAndWifiPrinterService.scanDevices().map((devices) {
      return devices.map((device) => _convertToNetworkDevice(device)).toList();
    });
  }

  @override
  Future<void> stopScan() async {
    await _bluetoothAndWifiPrinterService.stopScan();
  }

  NetworkDeviceModel _convertToNetworkDevice(PrinterDevice printerDevice) {
    return NetworkDeviceModel(
      id: printerDevice.id,
      name: printerDevice.name,
      type: printerDevice.type,
    );
  }
}
