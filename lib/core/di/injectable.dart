import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:social_auth_task/core/di/injectable.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  await getIt.init();
}
