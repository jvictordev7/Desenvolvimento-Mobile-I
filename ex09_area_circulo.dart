import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() {
  final r = double.parse(stdin.readLineSync(encoding: utf8)!);
  
  const pi = 3.14159;
  final area = pi * r * r;
  
  print('A=${area.toStringAsFixed(4)}');
}