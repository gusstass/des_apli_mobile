// exercicio_10.dart
import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();
  final secreto = random.nextInt(100) + 1; // 1..100
  int tentativas = 0;

  print('Jogo da Adivinhação! Tente acertar um número entre 1 e 100.');

  while (true) {
    stdout.write('Digite seu palpite: ');
    final input = (stdin.readLineSync() ?? '').trim();
    final palpite = int.tryParse(input);

    if (palpite == null) {
      print('Palpite inválido. Informe um número inteiro entre 1 e 100.');
      continue;
    }

    tentativas++;

    if (palpite == secreto) {
      print('Parabéns! Você acertou o número $secreto em $tentativas tentativas.');
      break;
    } else {
      // operador ternário para resposta "Muito alto" / "Muito baixo"
      final msg = palpite > secreto ? 'Muito alto' : 'Muito baixo';
      print(msg);
    }
  }
}
