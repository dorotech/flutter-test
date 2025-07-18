import 'package:doro_tech/src/domain/enums/gender_enum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GenderEnum', () {
    test('fromString should return correct GenderEnum for valid string', () {
      expect(GenderEnum.fromString('Male'), GenderEnum.male);
      expect(GenderEnum.fromString('Female'), GenderEnum.female);
      expect(GenderEnum.fromString('Genderless'), GenderEnum.genderless);
      expect(GenderEnum.fromString('Unknown'), GenderEnum.unknown);
      expect(GenderEnum.fromString('All'), GenderEnum.all);
    });

    test('fromString should be case-insensitive', () {
      expect(GenderEnum.fromString('male'), GenderEnum.male);
      expect(GenderEnum.fromString('FEMALE'), GenderEnum.female);
    });

    test('fromString should return unknown for invalid string', () {
      expect(GenderEnum.fromString('Invalid'), GenderEnum.unknown);
      expect(GenderEnum.fromString(null), GenderEnum.unknown);
      expect(GenderEnum.fromString(''), GenderEnum.unknown);
    });
  });
}
