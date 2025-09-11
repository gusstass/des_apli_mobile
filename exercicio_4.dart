// exercicio_4.dart
import 'dart:io';

void main() {
  stdout.write('Nota 1: ');
  String n1s = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();
  stdout.write('Nota 2: ');
  String n2s = (stdin.readLineSync() ?? '').replaceAll(',', '.').trim();

  final n1 = double.tryParse(n1s);
  final n2 = double.tryParse(n2s);

  if (n1 == null || n2 == null) {
    print('Notas inválidas.');
    return;
  }

  final media = (n1 + n2) / 2.0;
  print('Média: ${media.toStringAsFixed(2)}');

  if (media >= 7.0) {
    print('Resultado: Aprovado');
  } else if (media >= 4.0) {
    print('Resultado: Recuperação');
  } else {
    print('Resultado: Reprovado');
  }
}
