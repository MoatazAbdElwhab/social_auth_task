import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/core/services/auth_services.dart';
import 'package:social_auth_task/features/auth/domain/entities/user_entity.dart';
import 'package:social_auth_task/features/auth/domain/repositories/auth_repository.dart';

@injectable
class SignIn {
  final AuthRepository repository;

  SignIn(this.repository);

  Future<Either<AppException, UserEntity>> call(
    AuthMethod authMethod, {
    String? email,
    String? password,
  }) async {
    return await repository.signIn(
      authMethod,
      email: email,
      password: password,
    );
  }
}
