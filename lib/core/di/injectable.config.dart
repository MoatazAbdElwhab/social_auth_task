// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:flutter/material.dart' as _i409;
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart' as _i806;
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart' as _i954;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;
import 'package:network_info_plus/network_info_plus.dart' as _i846;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:social_auth_task/core/di/modules.dart' as _i252;
import 'package:social_auth_task/core/services/printer/base/printer_service.dart'
    as _i885;
import 'package:social_auth_task/core/services/printer/bluetooth_and_wifi_printer_service.dart'
    as _i382;
import 'package:social_auth_task/core/services/printer/bluetooth_printer_service_by_blue_plus_package.dart'
    as _i881;
import 'package:social_auth_task/core/services/printer/wifi_printer_service.dart'
    as _i319;
import 'package:social_auth_task/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i407;
import 'package:social_auth_task/features/auth/data/datasources/auth_remote_datasource_impl.dart'
    as _i416;
import 'package:social_auth_task/features/auth/data/repositories/auth_repository_impl.dart'
    as _i972;
import 'package:social_auth_task/features/auth/domain/repositories/auth_repository.dart'
    as _i710;
import 'package:social_auth_task/features/auth/domain/usecases/sign_in.dart'
    as _i20;
import 'package:social_auth_task/features/auth/domain/usecases/sign_out.dart'
    as _i537;
import 'package:social_auth_task/features/auth/presentation/cubit/auth_cubit.dart'
    as _i787;
import 'package:social_auth_task/features/settings/data/datasources/device_datasource.dart'
    as _i306;
import 'package:social_auth_task/features/settings/data/datasources/device_datasource_impl.dart'
    as _i519;
import 'package:social_auth_task/features/settings/data/datasources/settings_local_datasource.dart'
    as _i41;
import 'package:social_auth_task/features/settings/data/datasources/settings_local_datasource_impl.dart'
    as _i606;
import 'package:social_auth_task/features/settings/data/repositories/device_repository_impl.dart'
    as _i796;
import 'package:social_auth_task/features/settings/data/repositories/settings_repository_impl.dart'
    as _i334;
import 'package:social_auth_task/features/settings/presentation/cubit/settings_cubit.dart'
    as _i901;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i409.GlobalKey<_i409.NavigatorState>>(
      () => appModule.navigatorKey,
    );
    gh.lazySingleton<_i116.GoogleSignIn>(() => appModule.googleSignIn);
    gh.lazySingleton<_i806.FacebookAuth>(() => appModule.facebookAuth);
    gh.lazySingleton<_i59.FirebaseAuth>(() => appModule.firebaseAuth);
    gh.lazySingleton<_i954.FlutterThermalPrinter>(
      () => appModule.flutterThermalPrinter,
    );
    gh.lazySingleton<_i846.NetworkInfo>(() => appModule.networkInfo);
    gh.factory<_i885.PrinterService>(
      () => _i382.BluetoothAndWifiPrinterService(
        gh<_i954.FlutterThermalPrinter>(),
      ),
      instanceName: 'bluetooth_and_wifi_printer_service',
    );
    gh.factory<_i885.PrinterService>(
      () => _i881.BluetoothPrinterServiceByBluePlusPackage(),
      instanceName: 'bluetooth_blue_plus_package',
    );
    gh.factory<_i885.PrinterService>(
      () => _i319.WiFiPrinterService(),
      instanceName: 'wifi',
    );
    gh.factory<_i407.AuthRemoteDataSource>(
      () => _i416.AuthRemoteDataSourceImpl(
        gh<_i116.GoogleSignIn>(),
        gh<_i806.FacebookAuth>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i306.DeviceDataSource>(
      () => _i519.DeviceDataSourceImpl(
        gh<_i885.PrinterService>(
          instanceName: 'bluetooth_and_wifi_printer_service',
        ),
      ),
    );
    gh.factory<_i41.SettingsLocalDataSource>(
      () => _i606.SettingsLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i710.AuthRepository>(
      () => _i972.AuthRepositoryImpl(gh<_i407.AuthRemoteDataSource>()),
    );
    gh.factory<_i796.DeviceRepositoryImpl>(
      () => _i796.DeviceRepositoryImpl(gh<_i306.DeviceDataSource>()),
    );
    gh.factory<_i20.SignIn>(() => _i20.SignIn(gh<_i710.AuthRepository>()));
    gh.factory<_i537.SignOut>(() => _i537.SignOut(gh<_i710.AuthRepository>()));
    gh.factory<_i334.SettingsRepositoryImpl>(
      () => _i334.SettingsRepositoryImpl(gh<_i41.SettingsLocalDataSource>()),
    );
    gh.factory<_i901.SettingsCubit>(
      () => _i901.SettingsCubit(
        gh<_i334.SettingsRepositoryImpl>(),
        gh<_i796.DeviceRepositoryImpl>(),
        gh<_i537.SignOut>(),
      ),
    );
    gh.factory<_i787.AuthCubit>(
      () => _i787.AuthCubit(gh<_i20.SignIn>(), gh<_i537.SignOut>()),
    );
    return this;
  }
}

class _$AppModule extends _i252.AppModule {}
