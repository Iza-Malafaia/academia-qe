# language: pt

Funcionalidade: Cadastro de Usuário
  Como novo usuário
  Quero me cadastrar na plataforma Bookstore
  Para poder autenticar e gerenciar meus livros

  Cenário1: Cadastrar um novo usuário com dados válidos
    Dado que possuo um nome de usuário único e uma senha que atende à política de segurança
    Quando eu envio uma requisição POST para "{{base_url}}/Account/v1/User" com "userName" e "password"
    Então o status de resposta deve ser 201
    E o corpo da resposta deve conter "userID", "username" e a lista "books"
    E o campo "username" deve ser igual ao nome de usuário enviado


  Cenário2: Tentar cadastrar um usuário com nome já existente
    Dado que já existe um usuário cadastrado com o mesmo "userName"
    Quando eu envio uma requisição POST para "{{base_url}}/Account/v1/User" com esse "userName" e uma senha válida
    Então o status de resposta deve ser 406
    E o corpo da resposta deve conter uma mensagem de erro informando que o usuário já existe