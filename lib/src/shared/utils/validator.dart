class Validator {
  final String? value;
  final List<String> _errors = [];

  Validator(this.value);

  Validator isNotEmpty({String message = "O campo não pode estar vazio"}) {
    if (value == null || value!.trim().isEmpty) {
      _errors.add(message);
    }
    return this;
  }

  Validator hasMinimumCharacters({required int charactersAmount, String? message}) {
    if (value != null) {
      if (value!.length < charactersAmount) {
        _errors.add(
          message ?? 'Digite pelo menos $charactersAmount caracteres',
        );
      }
    }
    return this;
  }

  String? validate() {
    return _errors.isNotEmpty ? _errors.first : null;
  }
}
