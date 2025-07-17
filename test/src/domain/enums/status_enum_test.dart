import 'package:doro_tech/src/domain/enums/status_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StatusEnum', () {
    test('fromString should return correct StatusEnum for valid string', () {
      expect(StatusEnum.fromString('Alive'), StatusEnum.alive);
      expect(StatusEnum.fromString('Dead'), StatusEnum.dead);
      expect(StatusEnum.fromString('Unknown'), StatusEnum.unknown);
      expect(StatusEnum.fromString('All'), StatusEnum.all);
    });

    test('fromString should be case-insensitive', () {
      expect(StatusEnum.fromString('alive'), StatusEnum.alive);
      expect(StatusEnum.fromString('DEAD'), StatusEnum.dead);
    });

    test('fromString should return unknown for invalid string', () {
      expect(StatusEnum.fromString('Invalid'), StatusEnum.unknown);
      expect(StatusEnum.fromString(null), StatusEnum.unknown);
      expect(StatusEnum.fromString(''), StatusEnum.unknown);
    });

    test('statusColor should return correct color', () {
      expect(StatusEnum.alive.statusColor, Colors.green);
      expect(StatusEnum.dead.statusColor, Colors.red);
      expect(StatusEnum.unknown.statusColor, Colors.grey);
      expect(StatusEnum.all.statusColor, Colors.white);
    });
  });
}
