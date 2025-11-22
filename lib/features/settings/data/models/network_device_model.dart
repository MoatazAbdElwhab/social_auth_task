import 'package:social_auth_task/core/services/printer/base/printer_device.dart';

class NetworkDeviceModel {
  final String id;
  final String name;
  final PrinterType type;

  const NetworkDeviceModel({
    required this.id,
    required this.name,
    required this.type,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NetworkDeviceModel &&
        other.id == id &&
        other.name == name &&
        other.type == type;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ type.hashCode;
}
