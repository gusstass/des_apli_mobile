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
    }
}