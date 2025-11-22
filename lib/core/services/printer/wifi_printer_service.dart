import 'dart:async';

import 'package:bonsoir/bonsoir.dart';
import 'package:injectable/injectable.dart';

import 'base/printer_device.dart';
import 'base/printer_service.dart';

@Injectable(as: PrinterService)
@Named('wifi')
class WiFiPrinterService implements PrinterService {
  BonsoirDiscovery? _discovery;
  StreamSubscription? _discoverySubscription;

  @override
  Stream<List<PrinterDevice>> scanDevices({Duration? timeout}) async* {
    final scanTimeout = timeout ?? const Duration(seconds: 10);
    final devices = <String, PrinterDevice>{};
    final controller = StreamController<List<PrinterDevice>>();

    try {
      _discovery = BonsoirDiscovery(type: '_ipp._tcp');
      await _discovery!.ready;
      await _discovery!.start();

      _discoverySubscription = _discovery!.eventStream!.listen((event) {
        if (event.type == BonsoirDiscoveryEventType.discoveryServiceFound) {
          final service = event.service!;
          service.resolve(_discovery!.serviceResolver);

          if (service.name.isNotEmpty) {
            final deviceId = 'wifi_${service.name.hashCode}';
            if (!devices.containsKey(deviceId)) {
              devices[deviceId] = PrinterDevice(
                id: deviceId,
                name: 'WiFi: ${service.name}',
                type: PrinterType.wifi,
                status: PrinterStatus.available,
              );

              controller.add(devices.values.toList());
            }
          }

          if (devices.length >= 10) {
            controller.close();
          }
        }
      });

      final timer = Timer(scanTimeout, () {
        if (!controller.isClosed) {
          controller.close();
        }
      });

      await for (final deviceList in controller.stream) {
        yield deviceList;
      }

      timer.cancel();

      if (devices.isEmpty) {
        yield [
          const PrinterDevice(
            id: 'wifi_none',
            name: 'WiFi: No printers found',
            type: PrinterType.wifi,
            status: PrinterStatus.available,
          ),
        ];
      } else {
        yield devices.values.toList();
      }
    } catch (e) {
      yield [
        PrinterDevice(
          id: 'wifi_error',
          name: 'WiFi: Scan error - ${e.toString()}',
          type: PrinterType.wifi,
          status: PrinterStatus.error,
        ),
      ];
    } finally {
      await _discoverySubscription?.cancel();
      await _discovery?.stop();
      if (!controller.isClosed) {
        controller.close();
      }
    }
  }

  @override
  Future<bool> connect(PrinterDevice device) async {
    return false;
  }

  @override
  Future<void> disconnect() async {}

  @override
  Future<void> print<T>(T data) async {
    throw UnimplementedError('WiFi printing not yet implemented');
  }

  @override
  Future<bool> isConnected() async {
    return false;
  }

  @override
  Future<void> stopScan() async {
    await _discoverySubscription?.cancel();
    await _discovery?.stop();
  }
}
