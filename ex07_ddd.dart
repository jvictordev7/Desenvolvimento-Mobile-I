import 'dart:io';
import 'dart:convert';

void main() {
  final ddd = int.parse(stdin.readLineSync(encoding: utf8)!);
  
  Map<int, String> cities = {
    11: 'Sao Paulo',
    19: 'Campinas',
    21: 'Rio de Janeiro',
    27: 'Vitoria',
    31: 'Belo Horizonte',
    32: 'Juiz de Fora',
    61: 'Brasilia',
    71: 'Salvador'
  };
  
  if (cities.containsKey(ddd)) {
    print(cities[ddd]);
  } else {
    print('DDD nao cadastrado');
  }
}