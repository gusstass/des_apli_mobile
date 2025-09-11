// exercicio_7.dart
import 'dart:io';

void main() {
  double saldo = 1000.0;

  while (true) {
    print('\n--- Caixa Eletrônico ---');
    print('1 - Ver saldo');
    print('2 - Saque');
    print('3 - Depósito');
    print('0 - Sair');
    stdout.write('Escolha uma opção: ');
    final opt = int.tryParse((stdin.readLineSync() ?? '').trim());

    if (opt == null) {
      print('Opção inválida.');
      continue;
    }

    if (opt == 0) {
      print('Encerrando. Saldo final: R\$ ${saldo.toStringAsFixed(2)}');
      break;
    }

    switch (opt) {
      case 1:
        print('Saldo atual: R\$ ${saldo.toStringAsFixed(2)}');
        break;
      case 2:
        stdout.write('Valor do saque: R\$ ');
        String v = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();
        final valor = double.tryParse(v);
        if (valor == null || valor <= 0) {
          print('Valor inválido.');
        } else if (valor > saldo) {
          print('Saldo insuficiente.');
        } else {
          saldo -= valor;
          print('Saque realizado. Saldo: R\$ ${saldo.toStringAsFixed(2)}');
        }
        break;
      case 3:
        stdout.write('Valor do depósito: R\$ ');
        String v2 = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();
        final deposito = double.tryParse(v2);
        if (deposito == null || deposito <= 0) {
          print('Valor inválido.');
        } else {
          saldo += deposito;
          print('Depósito realizado. Saldo: R\$ ${saldo.toStringAsFixed(2)}');
        }
        break;
      default:
        print('Opção inválida.');
    }
  }
}
