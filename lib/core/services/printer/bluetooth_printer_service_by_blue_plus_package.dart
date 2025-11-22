import 'dart:async';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import 'base/printer_device.dart';
import 'base/printer_service.dart';

@Injectable(as: PrinterService)
@Named('bluetooth_blue_plus_package')
class BluetoothPrinterServiceByBluePlusPackage implements PrinterService {
  StreamSubscription<List<ScanResult>>? _scanSubscription;

  @override
  Stream<List<PrinterDevice>> scanDevices({Duration? timeout}) async* {
    final scanTimeout = timeout ?? const Duration(seconds: 10);
    final devices = <String, PrinterDevice>{};

    try {
      final pairedPrinters = await PrintBluetoothThermal.pairedBluetooths;
      for (final printer in pairedPrinters) {
        devices[printer.macAdress] = PrinterDevice(
          id: printer.macAdress,
          name: printer.name,
          type: PrinterType.bluetooth,
          status: PrinterStatus.available,
        );
      }

      if (devices.isNotEmpty) {
        yield devices.values.toList();
      }

      _scanSubscription?.cancel();
      _scanSubscription = FlutterBluePlus.onScanResults.listen((results) {
        for (final result in results) {
          final deviceId = result.device.remoteId.str;
          final deviceName = result.device.platformName;

          if (deviceName.isNotEmpty && !devices.containsKey(deviceId)) {
            if (_isLikelyPrinter(deviceName)) {
              devices[deviceId] = PrinterDevice(
                id: deviceId,
                name: deviceName,
                type: PrinterType.bluetooth,
                status: PrinterStatus.available,
                signalStrength: result.rssi,
              );
            }
          }
        }
      });

      FlutterBluePlus.cancelWhenScanComplete(_scanSubscription!);

      await FlutterBluePlus.startScan(
        timeout: scanTimeout,
        androidUsesFineLocation: false,
      );

      await for (final isScanning in FlutterBluePlus.isScanning.timeout(
        scanTimeout,
      )) {
        if (!isScanning) break;

        if (devices.isNotEmpty) {
          yield devices.values.toList();
        }

        await Future.delayed(const Duration(milliseconds: 500));
      }

      yield devices.values.toList();
    } catch (e) {
      yield [];
    } finally {
      await _scanSubscription?.cancel();
      await FlutterBluePlus.stopScan();
    }
  }

  @override
  Future<bool> connect(PrinterDevice device) async => false;

  @override
  Future<void> disconnect() async {}

  @override
  Future<void> print<T>(T data) async {}

  @override
  Future<bool> isConnected() async => false;

  @override
  Future<void> stopScan() async {
    await _scanSubscription?.cancel();
    await FlutterBluePlus.stopScan();
  }

  bool _isLikelyPrinter(String deviceName) {
    // return true;
    final nameLower = deviceName.toLowerCase();
    return nameLower.contains('print') ||
        nameLower.contains('thermal') ||
        nameLower.contains('pos') ||
        nameLower.contains('receipt') ||
        nameLower.contains('bt-') ||
        nameLower.contains('printer');
  }
}
