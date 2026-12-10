# language: pt

Funcionalidade: Tela de cadastro - Checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que estou na tela de checkout da EBAC-SHOP com um produto no carrinho

  Cenário: Concluir cadastro com todos os dados obrigatórios válidos
    Quando preencho todos os campos obrigatórios com dados válidos
    E clico no botão "FINALIZAR COMPRA"
    Então o cadastro deve ser concluído e a compra finalizada com sucesso

  Esquema do Cenário: Validar e-mail inválido e campos obrigatórios vazios no checkout
    Quando preencho os campos "<nome>", "<sobrenome>", "<pais>", "<endereco>", "<cidade>", "<cep>", "<telefone>" e "<email>"
    E clico no botão "FINALIZAR COMPRA"
    Então o sistema deve exibir a mensagem "<mensagem>"

    Exemplos:
      | nome   | sobrenome | pais   | endereco       | cidade | cep       | telefone    | email               | mensagem                                        |
      | Thiago | Soares    | Brasil | Rua das Flores | Manaus | 69000-000 | 92999999999 | emailinvalido.com   | Por favor, insira um endereço de e-mail válido  |
      | Thiago | Soares    | Brasil | Rua das Flores | Manaus | 69000-000 | 92999999999 | usuario@            | Por favor, insira um endereço de e-mail válido  |
      |        | Soares    | Brasil | Rua das Flores | Manaus | 69000-000 | 92999999999 | thiago@ebac.com.br  | O campo Nome é obrigatório                      |
      | Thiago |           | Brasil | Rua das Flores | Manaus | 69000-000 | 92999999999 | thiago@ebac.com.br  | O campo Sobrenome é obrigatório                 |
      | Thiago | Soares    | Brasil |                | Manaus | 69000-000 | 92999999999 | thiago@ebac.com.br  | O campo Endereço é obrigatório                  |
      | Thiago | Soares    | Brasil | Rua das Flores |        | 69000-000 | 92999999999 | thiago@ebac.com.br  | O campo Cidade é obrigatório                    |
      | Thiago | Soares    | Brasil | Rua das Flores | Manaus |           | 92999999999 | thiago@ebac.com.br  | O campo CEP é obrigatório                       |
      | Thiago | Soares    | Brasil | Rua das Flores | Manaus | 69000-000 |             | thiago@ebac.com.br  | O campo Telefone é obrigatório                  |
      | Thiago | Soares    | Brasil | Rua das Flores | Manaus | 69000-000 | 92999999999 |          
