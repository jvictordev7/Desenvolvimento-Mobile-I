import 'dart:io';
import 'dart:convert';

bool isVowel(String char) {
  return 'aeiouAEIOU'.contains(char);
}

bool isDifficult(String surname) {
  int consecutiveConsonants = 0;
  
  for (int i = 0; i < surname.length; i++) {
    if (surname[i].codeUnitAt(0) >= 65 && surname[i].codeUnitAt(0) <= 90 ||
        surname[i].codeUnitAt(0) >= 97 && surname[i].codeUnitAt(0) <= 122) {
      if (!isVowel(surname[i])) {
        consecutiveConsonants++;
        if (consecutiveConsonants >= 3) {
          return true;
        }
      } else {
        consecutiveConsonants = 0;
      }
    }
  }
  
  return false;
}

void main() {
  final n = int.parse(stdin.readLineSync(encoding: utf8)!);
  
  for (int i = 0; i < n; i++) {
    final surname = stdin.readLineSync(encoding: utf8)!.trim();
    
    if (isDifficult(surname)) {
      print('$surname nao eh facil');
    } else {
      print('$surname facil');
    }
  }
}