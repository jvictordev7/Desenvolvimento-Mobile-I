import 'dart:io';
import 'dart:convert';
import 'dart:math';

int intCubeRootFloor(int v) {
  // Estimativa por double
  int a = pow(v, 1 / 3).floor();
  // Ajuste para garantir exatidão inteira
  while ((a + 1) * (a + 1) * (a + 1) <= v) a++;
  while (a * a * a > v) a--;
  return a;
}

void main() {
  while (true) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) break;                 // EOF
    if (line.trim().isEmpty) continue;       // linha vazia

    final parts = line.trim().split(RegExp(r'\s+'));
    if (parts.length < 3) continue;          // segurança

    final a = int.parse(parts[0]);
    final b = int.parse(parts[1]);
    final c = int.parse(parts[2]);

    if (a == 0 && b == 0 && c == 0) break;   // condição de parada

    final v = a * b * c;
    final edge = intCubeRootFloor(v);
    print(edge);                              // saída exata: só o inteiro
  }
}
