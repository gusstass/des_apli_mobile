// exercicio_6.dart
import 'dart:io';

void main() {
  print('--- Cardápio ---');
  print('1 - Arroz + Feijão - R\$ 20.00');
  print('2 - Frango Grelhado - R\$ 25.50');
  print('3 - Feijoada - R\$ 30.00');
  print('4 - Salada Completa - R\$ 18.00');
  stdout.write('Escolha uma opção (1-4): ');

  final opt = int.tryParse((stdin.readLineSync() ?? '').trim());

  switch (opt) {
    case 1:
      print('Prato: Arroz + Feijão - Valor: R\$ 20.00');
      break;
    case 2:
      print('Prato: Frango Grelhado - Valor: R\$ 25.50');
      break;
    case 3:
      print('Prato: Feijoada - Valor: R\$ 30.00');
      break;
    case 4:
      print('Prato: Salada Completa - Valor: R\$ 18.00');
      break;
    default:
      print('Opção inválida');
  }
}
