import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/base/base_state.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/core/utils/validator.dart';
import 'package:social_auth_task/features/auth/domain/usecases/sign_out.dart';
import 'package:social_auth_task/features/settings/data/models/network_device_model.dart';
import 'package:social_auth_task/features/settings/data/repositories/device_repository_impl.dart';
import 'package:social_auth_task/features/settings/data/repositories/settings_repository_impl.dart';

part 'settings_state.dart';

@injectable
class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepositoryImpl _settingsRepository;
  final DeviceRepositoryImpl _deviceRepository;
  final SignOut _signOut;

  SettingsCubit(this._settingsRepository, this._deviceRepository, this._signOut)
    : super(const SettingsState()) {
    _loadSettings();
  }

  final TextEditingController webUrlController = TextEditingController();
  ValueNotifier<bool> isWebUrlValid = ValueNotifier(false);

  Future<void> _loadSettings() async {
    emit(state.copyWith(loadSettingsState: BaseLoadingState()));

    final result = await _settingsRepository.getSettings();

    result.fold(
      (failure) =>
          emit(state.copyWith(loadSettingsState: BaseErrorState(failure))),
      (url) {
        webUrlController.text = url ?? '';
        validateWebUrl();
        emit(state.copyWith(loadSettingsState: BaseSuccessState(), url: url));
      },
    );
  }

  void validateWebUrl() {
    isWebUrlValid.value =
        Validator.isWebUrlValid(webUrlController.text) == null;
  }

  Future<void> saveWebUrl() async {
    if (webUrlController.text.isEmpty) return;

    emit(state.copyWith(saveSettingsState: BaseLoadingState()));

    final result = await _settingsRepository.saveSettings(
      webUrlController.text,
    );

    result.fold(
      (failure) =>
          emit(state.copyWith(saveSettingsState: BaseErrorState(failure))),
      (_) => emit(
        state.copyWith(
          saveSettingsState: BaseSuccessState(),
          url: webUrlController.text,
        ),
      ),
    );
  }

  StreamSubscription<List<NetworkDeviceModel>>? _devicesSubscription;
  final ValueNotifier<bool> isScanning = ValueNotifier(false);
  final selectedDevice = ValueNotifier<NetworkDeviceModel?>(null);

  void selectDevice(NetworkDeviceModel? device) {
    selectedDevice.value = device;
  }

  void scanDevices() {
    if (state.scanDevicesState is BaseLoadingState) return;

    isScanning.value = true;
    selectedDevice.value = null;
    emit(state.copyWith(scanDevicesState: BaseLoadingState()));

    _devicesSubscription = _deviceRepository.scanNetworkDevices().listen(
      (devices) {
        emit(
          state.copyWith(
            devices: devices.isNotEmpty ? devices : null,
            scanDevicesState: BaseSuccessState(data: devices),
          ),
        );
      },
      onError: (error) {
        emit(
          state.copyWith(
            scanDevicesState: BaseErrorState(
              GeneralException(error.toString()),
            ),
          ),
        );
      },
    );
  }

  Future<void> stopScan() async {
    isScanning.value = false;
    await _devicesSubscription?.cancel();
    _devicesSubscription = null;
    final result = await _deviceRepository.stopScan();
    result.fold(
      (failure) {
        emit(state.copyWith(scanDevicesState: BaseErrorState(failure)));
      },
      (_) {
        emit(state.copyWith(scanDevicesState: BaseSuccessState()));
      },
    );
  }

  Future<void> signOut() async {
    emit(state.copyWith(signOutState: BaseLoadingState()));
    final result = await _signOut();
    result.fold(
      (failure) => emit(state.copyWith(signOutState: BaseErrorState(failure))),
      (_) => emit(state.copyWith(signOutState: BaseSuccessState())),
    );
  }

  @override
  Future<void> close() {
    _devicesSubscription?.cancel();
    webUrlController.dispose();
    isWebUrlValid.dispose();
    return super.close();
  }
}
