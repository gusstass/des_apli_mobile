// exercicio_5.dart
import 'dart:io';

void main() {
  stdout.write('Usuário: ');
  String usuario = (stdin.readLineSync() ?? '').trim();
  stdout.write('Senha: ');
  String senha = (stdin.readLineSync() ?? '').trim();

  if (usuario == 'admin' && senha == '1234') {
    print('Acesso concedido');
  } else {
    print('Acesso negado');
  }
}
