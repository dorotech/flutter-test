import 'package:flutter/material.dart';

import '../../../routing/router.dart';

abstract class WarningDialog {
  static bool _isAlreadyShowing = false;

  static void show({
    required String title,
    required String content,
    required VoidCallback onConfirm,
    String confirmText = 'Confirmar',
    String cancelText = 'Cancelar',
  }) {
    if (_isAlreadyShowing) return;
    final context = navigatorKey.currentContext;
    if (context == null) return;

    _isAlreadyShowing = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () {
                _isAlreadyShowing = false;
                Navigator.of(context).pop();
              },
              child: Text(cancelText),
            ),
            TextButton(
              onPressed: () {
                _isAlreadyShowing = false;
                Navigator.of(context).pop();
                onConfirm();
              },
              child: Text(confirmText),
            ),
          ],
        );
      },
    );
  }
}
