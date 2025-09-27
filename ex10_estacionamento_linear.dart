import 'dart:io';
import 'dart:convert';

void main() {
  while (true) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) break;
    
    final parts = line.trim().split(RegExp(r'\s+'));
    final n = int.parse(parts[0]);
    final k = int.parse(parts[1]);
    
    if (n == 0 && k == 0) break;
    
    List<List<int>> cars = [];
    for (int i = 0; i < n; i++) {
      final carLine = stdin.readLineSync(encoding: utf8)!;
      final carParts = carLine.trim().split(RegExp(r'\s+'));
      final arrival = int.parse(carParts[0]);
      final departure = int.parse(carParts[1]);
      cars.add([arrival, departure, i]); // [chegada, saída, id]
    }
    
    // Cria lista de todos os eventos ordenados por tempo
    List<List<dynamic>> events = [];
    
    for (int i = 0; i < n; i++) {
      events.add([cars[i][0], 'arrival', i]); // [tempo, tipo, car_id]
      events.add([cars[i][1], 'departure', i]);
    }
    
    // Ordena eventos por tempo, chegadas antes de saídas em caso de empate
    events.sort((a, b) {
      if (a[0] != b[0]) return a[0].compareTo(b[0]);
      if (a[1] == 'departure' && b[1] == 'arrival') return -1;
      if (a[1] == 'arrival' && b[1] == 'departure') return 1;
      return 0;
    });
    
    List<int> stack = []; // pilha de carros no estacionamento
    bool possible = true;
    
    for (var event in events) {
      if (event[1] == 'arrival') {
        // Carro chegando
        if (stack.length >= k) {
          possible = false;
          break;
        }
        stack.add(event[2]);
      } else {
        // Carro saindo - deve ser o último que entrou (topo da pilha)
        if (stack.isEmpty || stack.last != event[2]) {
          possible = false;
          break;
        }
        stack.removeLast();
      }
    }
    
    print(possible ? 'Sim' : 'Nao');
  }
}