import 'dart:ui';

import 'package:flutter/material.dart';

enum StatusEnum {
  alive('Alive', Colors.green),
  dead('Dead', Colors.red),
  unknown('Unknown', Colors.grey),
  all('All', Colors.white);

  final String statusLabel;
  final Color statusColor;

  const StatusEnum(this.statusLabel, this.statusColor);

  static StatusEnum fromString(String? statusLabel) {
    return values.firstWhere(
      (status) =>
          status.statusLabel.toUpperCase() == statusLabel?.toUpperCase(),
      orElse: () => unknown,
    );
  }
}
