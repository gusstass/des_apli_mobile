// exercicio_9.dart
import 'dart:io';

void main() {
  stdout.write('Salário mensal (ex: 2500.00): R\$ ');
  final input = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();
  final salario = double.tryParse(input);

  if (salario == null || salario < 0) {
    print('Salário inválido.');
    return;
  }

  double aliquota;
  if (salario <= 1903.98) {
    aliquota = 0.0;
  } else if (salario <= 2826.65) {
    aliquota = 0.075;
  } else if (salario <= 3751.05) {
    aliquota = 0.15;
  } else if (salario <= 4664.68) {
    aliquota = 0.225;
  } else {
    aliquota = 0.275;
  }

  final imposto = salario * aliquota;
  print('Alíquota aplicada: ${(aliquota * 100).toStringAsFixed(1)}%');
  print('Imposto a pagar: R\$ ${imposto.toStringAsFixed(2)}');
}
