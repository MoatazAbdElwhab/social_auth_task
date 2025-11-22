import 'dart:ui';

import 'package:flutter/material.dart' show Icons, IconData;

enum AuthMethod {
  google,
  facebook;

  String get displayName => switch (this) {
    AuthMethod.google => 'Google Sign In',
    AuthMethod.facebook => 'Facebook Sign In',
  };
  IconData get icon => switch (this) {
    AuthMethod.google => Icons.g_mobiledata,
    AuthMethod.facebook => Icons.facebook,
  };
  Color get backgroundColor => switch (this) {
    AuthMethod.google => const Color(0xFFFFFFFF),
    AuthMethod.facebook => const Color(0xFF1877F2),
  };
  Color get textColor => switch (this) {
    AuthMethod.google => const Color(0xFF000000),
    AuthMethod.facebook => const Color(0xFFFFFFFF),
  };
}
