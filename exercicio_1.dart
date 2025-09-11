// exercicio_1.dart
import 'dart:io';

void main() {
  stdout.write('Digite a sua idade: ');
  String input = stdin.readLineSync() ?? '';
  final age = int.tryParse(input.trim());

  if (age == null) {
    print('Entrada inválida. Informe um número inteiro.');
    return;
  }

  if (age >= 16) {
    print('Você está APTO a votar este ano.');
  } else {
    print('Você NÃO está apto a votar este ano.');
  }
}
