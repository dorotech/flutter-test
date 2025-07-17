import 'package:flutter/material.dart';

import '../../../routing/router.dart';

abstract class InfoDialog {
  static bool _isAlreadyShowing = false;

  static void show({required String title, required String content}) {
    if (_isAlreadyShowing) return;
    final context = navigatorKey.currentContext;
    if (context == null) return;

    _isAlreadyShowing = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: Text(
            title,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
          ),
          content: Text(
            content,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _isAlreadyShowing = false;
                Navigator.of(context).pop();
              },
              child: Text(
                'Ok',
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
          ],
        );
      },
    );
  }
}
