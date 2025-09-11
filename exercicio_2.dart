// exercicio_2.dart
import 'dart:io';

void main() {
  stdout.write('Valor da compra (ex: 120.50): R\$ ');
  String input = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();
  final valor = double.tryParse(input);

  if (valor == null) {
    print('Valor inválido.');
    return;
  }

  if (valor > 100.0) {
    final valorFinal = valor * 0.9; // 10% de desconto
    print('Desconto aplicado! Valor final: R\$ ${valorFinal.toStringAsFixed(2)}');
  } else {
    print('Sem desconto. Valor: R\$ ${valor.toStringAsFixed(2)}');
  }
}
