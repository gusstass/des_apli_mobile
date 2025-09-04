import 'dart:ffi';
import 'dart:io';
//git checkout -b aula-3/comando-if - comando para criar uma nova branch

/*Cadastro  void main (){
  List<String?> alunos =[];
  bool CadastrarOutroAluno = true;
  while(CadastrarOutroAluno){
    print("Informe o nome do aluno:");
    String? nome = stdin.readLineSync();
    alunos.add(nome);
    print('Deseja cadastrar outro aluno? (S/N)');
    var respostausuario = stdin.readLineSync();
    CadastrarOutroAluno = respostausuario =="S"; // mesma coisa que o IF ELSE abaixo
    if(respostausuario=="S") - programaçao ingenua
    {
      CadastrarOutroAluno = true;
    }
    else{
      CadastrarOutroAluno = false;
    }
  };
}
  print("Informe seu nome:");
  if(nome =="José"){
  print("Olá novamente, $nome");
    } else{
      print ("Oi, estranho $nome");
  }
}*/

/* Comando IF void main(){
  int idade=18;
  if(idade < 18)
  { 
    print('Fim do programa');
    return;
  }
    print('Pode entrar na balada');
} */

/* Estrutura Tenário void main(){
  bool aprovado = false;
  String info;
  info = aprovado ? "Aprovado":"Reprovado"; 
  print(info);

}*/

/* Exercicio
a partir de uma variavel chamada renda e saldo, imprima

Varejo, se a renda for maior que 1400
Vangogh, se a renda for maior que 5000
Select, se a renda for maior que 30000
Exclusive, se for maior que 60000 e saldo maior que 100000 */

void main(){
double renda = 30004;
double saldo = 100010;
if (renda > 60000 && saldo > 100000){
  print('Cliente Exclusive');
}
else if(renda > 50000){
  print('Cliente Vangogh');
  }
  else if(renda > 30000){
    print('CLiente Select');
  }
  else if(renda > 60000)
  print('Cliente Exclusive');
}