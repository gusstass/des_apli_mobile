import 'dart.io';
import 'produto.dart';
import 'item_compra.dart';
import 'carrinho_compra.dart';

class PDVApp{
    CarrinhoCompra carrinho = CarrinhoCompra();

    void iniciar(){
        print ('\n== SISTEMA DE PDV|n');
        print ('BEM VINDO ao sistema');

        bool continuar = true;
        
        while(continuar){
            print('\n Deseja adicionar um produto ao carrinho? S/N');
            String resposta = stdin.readLine()?.toUpperCase()??'N'

            if  (resposta=='S'){
                ItemCompra item = lerDadosCompra();
                carrinho.adicionarItem();
                print('\nProduto adicionado com sucesso!');
                } else{
                    continuar =false;
                }
        }

        if(carrinho.estaVazio()){
            print('\nNenhum produto foi adicionado ao carrinho.');
            print('\nObrigado por usar o SISTEMA PDV');
        }else{
            exibirResultado();
        }

          ItemCompra lerDadosProduto(){
            print('\n--Adicionar produto --');
            print('\nNome do produto:');
            String nome = stdin.readLine()??'';

            double valor = 0;
            bool valorValido = false;

            while(!valorValido){
                print('\nValor unitário: ');
                String input  =stdin.readLine()??'0';
                valorUnitario =double.parse(input.replaceALL(',','.'));
                if(valorUnitario<=0){
                    print('\nValor deve ser maior que zero!!');
                    }else{
                        valorValido=true;
                    }

            }
            int quantidade = 0;
            bool quantidadeValida=true;

            while(!quantidadeValida){
                print('\nQuantidade:');
                String input.readLineSync()??'0';
                quantidade = int.parse(input);
                if(quantidade<=0){
                    print('\nErro!!! A quantidade deve ser maior que zero!!');
                }else{
                    
                }
            }
        }
        Produto produto = Produto(nome, valorUnitario);
        return ItemCompra(produto, quantidade);
    }
}