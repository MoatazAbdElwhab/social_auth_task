import 'dart:async';

import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/services/printer/base/printer_device.dart';
import 'base/printer_service.dart';

@Injectable(as: PrinterService)
@Named('bluetooth_and_wifi_printer_service')
class BluetoothAndWifiPrinterService implements PrinterService {
  final FlutterThermalPrinter _flutterThermalPrinter;

  const BluetoothAndWifiPrinterService(this._flutterThermalPrinter);

  @override
  Stream<List<PrinterDevice>> scanDevices({Duration? timeout}) {
    _flutterThermalPrinter.getPrinters(
      connectionTypes: [
        ConnectionType.USB,
        ConnectionType.BLE,
        ConnectionType.NETWORK,
      ],
    );

    return _flutterThermalPrinter.devicesStream.map(
      (event) => event
          .map(
            (printer) => PrinterDevice(
              id: printer.deviceId,
              name: printer.name ?? 'No Name',
              type: printer.connectionType == ConnectionType.NETWORK
                  ? PrinterType.wifi
                  : PrinterType.bluetooth,
            ),
          )
          .toList(),
    );
  }

  @override
  Future<void> stopScan() async {
    await _flutterThermalPrinter.stopScan();
  }

  @override
  Future<bool> connect(PrinterDevice device) {
    // TODO: implement connect
    throw UnimplementedError();
  }

  @override
  Future<void> disconnect() {
    // TODO: implement disconnect
    throw UnimplementedError();
  }

  @override
  Future<bool> isConnected() {
    // TODO: implement isConnected
    throw UnimplementedError();
  }

  @override
  Future<void> print<T>(T data) {
    // TODO: implement print
    throw UnimplementedError();
  }
}
