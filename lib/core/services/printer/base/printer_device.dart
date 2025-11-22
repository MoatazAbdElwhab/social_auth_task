import 'package:equatable/equatable.dart';

enum PrinterType { bluetooth, wifi }

enum PrinterStatus { available, connected, connecting, disconnected, error }

class PrinterDevice extends Equatable {
  final String id;
  final String name;
  final PrinterType type;
  final PrinterStatus status;
  final int? signalStrength;

  const PrinterDevice({
    required this.id,
    required this.name,
    required this.type,
    this.status = PrinterStatus.available,
    this.signalStrength,
  });

  PrinterDevice copyWith({
    String? id,
    String? name,
    PrinterType? type,
    PrinterStatus? status,
    int? signalStrength,
  }) {
    return PrinterDevice(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      status: status ?? this.status,
      signalStrength: signalStrength ?? this.signalStrength,
    );
  }

  @override
  List<Object?> get props => [id, name, type, status, signalStrength];
}
