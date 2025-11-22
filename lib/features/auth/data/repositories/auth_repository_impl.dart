import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/core/services/auth_services.dart';
import 'package:social_auth_task/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:social_auth_task/features/auth/domain/entities/user_entity.dart';
import 'package:social_auth_task/features/auth/domain/repositories/auth_repository.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppException, UserEntity>> signIn(
    AuthMethod authMethod, {
    String? email,
    String? password,
  }) async {
    try {
      switch (authMethod) {
        case AuthMethod.google:
          final user = await remoteDataSource.signInWithGoogle();
          return Right(user.toEntity());
        case AuthMethod.facebook:
          final user = await remoteDataSource.signInWithFacebook();
          return Right(user.toEntity());
      }
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(GeneralException('Something went wrong'));
    }
  }

  @override
  Future<Either<AppException, void>> signOut() async {
    try {
      await remoteDataSource.signOut();
      return const Right(null);
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(GeneralException('Something went wrong'));
    }
  }
}
