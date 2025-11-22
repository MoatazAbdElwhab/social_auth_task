import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_auth_task/core/app_bloc_observer.dart';
import 'package:social_auth_task/core/di/injectable.dart';
import 'package:social_auth_task/core/routes/app_router.dart';
import 'package:social_auth_task/core/routes/routes.dart';
import 'package:social_auth_task/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await configureDependencies();

  runApp(const SocialAuthApp());
}

class SocialAuthApp extends StatelessWidget {
  const SocialAuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = FirebaseAuth.instance.currentUser != null;

    return MaterialApp(
      title: 'Social Auth Task',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      navigatorKey: getIt<GlobalKey<NavigatorState>>(),
      initialRoute: isAuthenticated ? Routes.settingsPage : Routes.loginPage,
      onGenerateRoute: generateRoute,
    );
  }
}
