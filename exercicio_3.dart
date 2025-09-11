// exercicio_3.dart
import 'dart:io';

void main() {
  stdout.write('Peso (kg): ');
  String pesoInput = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();
  stdout.write('Altura (m): ');
  String alturaInput = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();

  final peso = double.tryParse(pesoInput);
  final altura = double.tryParse(alturaInput);

  if (peso == null || altura == null || altura <= 0) {
    print('Entradas inválidas.');
    return;
  }

  final imc = peso / (altura * altura);
  print('IMC: ${imc.toStringAsFixed(2)}');

  if (imc < 18.5) {
    print('Classificação: Abaixo do peso');
  } else if (imc < 25.0) {
    print('Classificação: Peso normal');
  } else if (imc < 30.0) {
    print('Classificação: Sobrepeso');
  } else if (imc < 35.0) {
    print('Classificação: Obesidade grau 1');
  } else if (imc < 40.0) {
    print('Classificação: Obesidade grau 2');
  } else {
    print('Classificação: Obesidade grau 3');
  }
}
