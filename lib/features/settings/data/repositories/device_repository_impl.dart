import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/features/settings/data/datasources/device_datasource.dart';
import 'package:social_auth_task/features/settings/data/models/network_device_model.dart';

@injectable
class DeviceRepositoryImpl {
  final DeviceDataSource dataSource;

  DeviceRepositoryImpl(this.dataSource);

  Stream<List<NetworkDeviceModel>> scanNetworkDevices() {
    return dataSource.scanNetworkDevices();
  }

  Future<Either<AppException, void>> stopScan() async {
    try {
      await dataSource.stopScan();
      return const Right(null);
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(GeneralException('Something went wrong'));
    }
  }
}
