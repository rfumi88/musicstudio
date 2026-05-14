bool isValidDate(String value) {
  try {
    DateTime.parse(value);
    return true;
  } catch (_) {
    return false;
  }
}

bool isValidTime(String value) {
  final regex = RegExp(r'^([0-1]\d|2[0-3]):([0-5]\d)$');

  return regex.hasMatch(value);
}