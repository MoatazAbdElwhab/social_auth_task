import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/features/settings/data/datasources/settings_local_datasource.dart';

@injectable
class SettingsRepositoryImpl {
  final SettingsLocalDataSource localDataSource;

  SettingsRepositoryImpl(this.localDataSource);

  Future<Either<AppException, String?>> getSettings() async {
    try {
      final settings = await localDataSource.getSettings();
      return Right(settings);
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(GeneralException('Something went wrong'));
    }
  }

  Future<Either<AppException, void>> saveSettings(String url) async {
    try {
      await localDataSource.saveSettings(url);
      return const Right(null);
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(GeneralException('Something went wrong'));
    }
  }
}
