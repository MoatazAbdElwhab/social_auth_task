import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';

class AuthException extends AppException {
  AuthException(super.message, {super.code});
}

class UserCancelledException extends AuthException {
  UserCancelledException(super.message, {super.code});
}

class NoAccountException extends AuthException {
  NoAccountException(super.message, {super.code});
}
