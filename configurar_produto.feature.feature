# language: pt

Funcionalidade: Configurar produto
  Como cliente da EBAC-SHOP
  Quero configurar meu produto de acordo com meu tamanho e gosto
  E escolher a quantidade
  Para depois inserir no carrinho

  Contexto:
    Dado que estou na página de detalhes de um produto variável na EBAC-SHOP

  Cenário: Configurar produto com sucesso e adicionar ao carrinho
    Quando seleciono o tamanho "M", a cor "Orange" e a quantidade "2"
    E clico no botão de comprar
    Então o produto deve ser inserido no carrinho com as seleções escolhidas

  Esquema do Cenário: Validar seleções obrigatórias e limite por venda
    Quando seleciono o tamanho "<tamanho>", a cor "<cor>" e a quantidade "<quantidade>"
    E tento adicionar o produto ao carrinho
    Então o sistema deve exibir a mensagem "<mensagem>"

    Exemplos:
      | tamanho | cor    | quantidade | mensagem                                           |
      |         | Orange | 1          | Selecione o tamanho do produto antes de continuar  |
      | M       |        | 1          | Selecione a cor do produto antes de continuar      |
      | M       | Orange | 0          | A quantidade deve ser pelo menos 1                 |
      | M       | Orange | 10         | Limite máximo de 10 unidades por venda atingido    |
      | M       | Orange | 11         | Não é permitido comprar mais de 10 unidades por venda |

  Cenário: Limpar seleções e retornar ao estado original
    Dado que selecionei o tamanho "L", a cor "Blue" e a quantidade "3"
    Quando clico no botão "Limpar"
    Então o tamanho, a cor e a quantidade devem voltar ao estado original sem seleção
