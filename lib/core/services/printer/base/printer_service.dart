import 'printer_device.dart';

abstract class PrinterService {
  Stream<List<PrinterDevice>> scanDevices({Duration? timeout});

  Future<void> stopScan();

  Future<bool> connect(PrinterDevice device);

  Future<void> disconnect();

  Future<void> print<T>(T data);

  Future<bool> isConnected();
}
