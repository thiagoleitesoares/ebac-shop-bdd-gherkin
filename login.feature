# language: pt

Funcionalidade: Login na plataforma
  Como cliente da EBAC-SHOP
  Quero fazer o login (autenticação) na plataforma
  Para visualizar meus pedidos

  Contexto:
    Dado que estou na página de login da EBAC-SHOP

  Cenário: Realizar login com sucesso e ser redirecionado para o checkout
    Quando insiro um utilizador ou e-mail válido e uma palavra-passe válida
    E clico no botão "LOGIN"
    Então devo ser direcionado para a tela de checkout

  Esquema do Cenário: Exibir alerta ao inserir dados de login inválidos
    Quando insiro "<utilizador>" no campo de utilizador ou e-mail e "<palavra_passe>" no campo de palavra-passe
    E clico no botão "LOGIN"
    Então deve ser exibida a mensagem de alerta "Usuário ou senha inválidos"

    Exemplos:
      | utilizador             | palavra_passe |
      | cliente.invalido@ebac.com | SenhaValida123 |
      | cliente.valido@ebac.com   | SenhaErrada123 |
      | cliente.invalido@ebac.com | SenhaErrada123 |
      |                           | SenhaValida123 |
      | cliente.valido@ebac.com   |               |
