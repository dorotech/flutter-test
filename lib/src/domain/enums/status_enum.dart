enum StatusEnum {
  alive('Alive'),
  dead('Dead'),
  undefined('Undefined');

  final String statusLabel;

  const StatusEnum(this.statusLabel);

  static StatusEnum fromString(String? statusLabel) {
    return values.firstWhere(
      (status) =>
          status.statusLabel.toUpperCase() == statusLabel?.toUpperCase(),
      orElse: () => undefined,
    );
  }
}
