import 'package:dartz/dartz.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/core/services/auth_services.dart';
import 'package:social_auth_task/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<AppException, UserEntity>> signIn(
    AuthMethod authMethod, {
    String? email,
    String? password,
  });
  Future<Either<AppException, void>> signOut();
}
