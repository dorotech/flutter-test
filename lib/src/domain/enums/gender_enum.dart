enum GenderEnum {
  male('Male'),
  female('Female'),
  genderless('Genderless'),
  unknown('Unknown');

  final String genderLabel;

  const GenderEnum(this.genderLabel);

  static GenderEnum fromString(String? genderLabel) {
    return values.firstWhere(
      (gender) =>
          gender.genderLabel.toUpperCase() == genderLabel?.toUpperCase(),
      orElse: () => unknown,
    );
  }
}
