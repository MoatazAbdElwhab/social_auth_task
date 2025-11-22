import 'package:flutter/material.dart';
import 'package:social_auth_task/core/routes/routes.dart';
import 'package:social_auth_task/features/auth/presentation/pages/login_page.dart';
import 'package:social_auth_task/features/settings/presentation/pages/settings_page.dart';
import 'package:social_auth_task/features/webview/presentation/pages/webview_page.dart';

Route<dynamic>? generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.loginPage:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => const LoginPage(),
      );
    case Routes.settingsPage:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => const SettingsPage(),
      );
    case Routes.webviewPage:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => WebViewPage(
          url: settings.arguments as String,
        ),
      );
    default:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => Scaffold(
          body: Center(
            child: Text('No route defined for ${settings.name}'),
          ),
        ),
      );
  }
}
