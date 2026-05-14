bool isPositiveNumber(String value) {
  final number = double.tryParse(value);

  if (number == null) {
    return false;
  }

  return number > 0;
}