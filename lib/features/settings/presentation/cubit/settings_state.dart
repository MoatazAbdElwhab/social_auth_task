part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  final BaseState? loadSettingsState;
  final BaseState? saveSettingsState;
  final BaseState? scanDevicesState;
  final String? url;
  final List<NetworkDeviceModel>? devices;
  final BaseState? signOutState;

  const SettingsState({
    this.loadSettingsState,
    this.saveSettingsState,
    this.scanDevicesState,
    this.url,
    this.devices,
    this.signOutState,
  });

  SettingsState copyWith({
    BaseState? loadSettingsState,
    BaseState? saveSettingsState,
    BaseState? scanDevicesState,
    String? url,
    List<NetworkDeviceModel>? devices,
    BaseState? signOutState,
  }) {
    return SettingsState(
      loadSettingsState: loadSettingsState ?? this.loadSettingsState,
      saveSettingsState: saveSettingsState ?? this.saveSettingsState,
      scanDevicesState: scanDevicesState ?? this.scanDevicesState,
      url: url ?? this.url,
      devices: devices ?? this.devices,
      signOutState: signOutState ?? this.signOutState,
    );
  }

  bool get isLoading =>
      loadSettingsState is BaseLoadingState ||
      saveSettingsState is BaseLoadingState ||
      scanDevicesState is BaseLoadingState;

  bool get isSaving => saveSettingsState is BaseLoadingState;

  bool get isDevicesEmpty => devices == null || devices!.isEmpty;

  @override
  List<Object?> get props => [
    loadSettingsState,
    saveSettingsState,
    scanDevicesState,
    url,
    devices,
    signOutState,
  ];
}
