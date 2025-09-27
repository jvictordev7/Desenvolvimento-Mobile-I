import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() {
  final t = int.parse(stdin.readLineSync(encoding: utf8)!);
  
  for (int i = 0; i < t; i++) {
    final line = stdin.readLineSync(encoding: utf8)!;
    final parts = line.trim().split(RegExp(r'\s+'));
    final c = int.parse(parts[0]);
    final d = int.parse(parts[1]);
    
    if (c + d == 0) {
      print(0);
    } else {
      // 26 consoantes e 10 dígitos
      final placas = pow(26, c) * pow(10, d);
      print(placas.toInt());
    }
  }
}