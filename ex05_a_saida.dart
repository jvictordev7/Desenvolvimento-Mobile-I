import 'dart:io';
import 'dart:convert';

void main() {
  final c = int.parse(stdin.readLineSync(encoding: utf8)!);
  
  for (int i = 0; i < c; i++) {
    // Lê a pergunta (mas não usa)
    stdin.readLineSync(encoding: utf8);
    // Sempre responde "gzuz"
    print('gzuz');
  }
}