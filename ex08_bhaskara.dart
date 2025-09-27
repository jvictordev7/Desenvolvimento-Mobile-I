import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() {
  final line = stdin.readLineSync(encoding: utf8)!;
  final parts = line.trim().split(RegExp(r'\s+'));
  
  final a = double.parse(parts[0]);
  final b = double.parse(parts[1]);
  final c = double.parse(parts[2]);
  
  if (a == 0) {
    print('Impossivel calcular');
    return;
  }
  
  final delta = b * b - 4 * a * c;
  
  if (delta < 0) {
    print('Impossivel calcular');
    return;
  }
  
  final sqrtDelta = sqrt(delta);
  final r1 = (-b + sqrtDelta) / (2 * a);
  final r2 = (-b - sqrtDelta) / (2 * a);
  
  // Ordena as raízes (maior primeiro)
  if (r1 >= r2) {
    print('R1 = ${r1.toStringAsFixed(5)}');
    print('R2 = ${r2.toStringAsFixed(5)}');
  } else {
    print('R1 = ${r2.toStringAsFixed(5)}');
    print('R2 = ${r1.toStringAsFixed(5)}');
  }
}