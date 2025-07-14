import 'package:flutter/material.dart';

import '../../../routing/router.dart';

abstract class AppSnackBar {
  static void show({
    required String message,
    Duration duration = const Duration(seconds: 2),
  }) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: duration,
        ),
      );
  }
}
