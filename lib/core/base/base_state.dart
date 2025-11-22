import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';

sealed class BaseState<T> {}

class BaseInitialState<T> extends BaseState<T> {}

class BaseSuccessState<T> extends BaseState<T> {
  final T? data;
  BaseSuccessState({this.data});
}

class BaseLoadingState<T> extends BaseState<T> {}

class BaseErrorState<T> extends BaseState<T> {
  final AppException failure;
  BaseErrorState(this.failure);
}
