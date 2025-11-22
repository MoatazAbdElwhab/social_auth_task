import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/features/auth/domain/repositories/auth_repository.dart';

@injectable
class SignOut {
  final AuthRepository repository;

  SignOut(this.repository);

  Future<Either<AppException, void>> call() async {
    return await repository.signOut();
  }
}
