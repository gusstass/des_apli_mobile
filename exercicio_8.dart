// exercicio_8.dart
import 'dart:io';
import 'dart:math';

bool igual(double a, double b) => (a - b).abs() < 1e-9;

void main() {
  stdout.write('Lado A: ');
  final a = double.tryParse((stdin.readLineSync() ?? '').replaceAll(',', '.').trim());
  stdout.write('Lado B: ');
  final b = double.tryParse((stdin.readLineSync() ?? '').replaceAll(',', '.').trim());
  stdout.write('Lado C: ');
  final c = double.tryParse((stdin.readLineSync() ?? '').replaceAll(',', '.').trim());

  if (a == null || b == null || c == null || a <= 0 || b <= 0 || c <= 0) {
    print('Entradas inválidas.');
    return;
  }

  if (!(a + b > c && a + c > b && b + c > a)) {
    print('Os valores NÃO formam um triângulo.');
    return;
  }

  if (igual(a, b) && igual(b, c)) {
    print('Triângulo Equilátero (todos os lados iguais).');
  } else if (igual(a, b) || igual(a, c) || igual(b, c)) {
    print('Triângulo Isósceles (dois lados iguais).');
  } else {
    print('Triângulo Escaleno (todos os lados diferentes).');
  }
}
