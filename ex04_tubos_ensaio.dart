import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() {
  String? line;
  while ((line = stdin.readLineSync(encoding: utf8)) != null) {
    if (line!.trim().isEmpty) continue;
    
    final n = int.parse(line.trim());
    if (n == 0) break;
    
    List<double> amounts = [];
    for (int i = 0; i < n; i++) {
      amounts.add(double.parse(stdin.readLineSync(encoding: utf8)!.trim()));
    }
    
    // Ordena para encontrar a mediana
    amounts.sort();
    
    double median;
    if (n % 2 == 1) {
      median = amounts[n ~/ 2];
    } else {
      median = (amounts[n ~/ 2 - 1] + amounts[n ~/ 2]) / 2.0;
    }
    
    // Calcula o custo total (soma das diferenças absolutas)
    double totalCost = 0.0;
    for (double amount in amounts) {
      totalCost += (amount - median).abs();
    }
    
    print(totalCost.toStringAsFixed(2));
  }
}