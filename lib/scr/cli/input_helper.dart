import 'dart:io';
String readInput(String label) {
  stdout.write(label);
  return stdin.readLineSync()?.trim() ?? '';
}