# language: pt

Funcionalidade: Adição de Livro à Coleção
  Como usuário autenticado
  Quero adicionar um livro do catálogo à minha coleção
  Para gerenciar meus livros na Bookstore API

  Cenário: Adicionar um livro válido à coleção do usuário
    Dado que estou autenticado com um token válido e possuo um "userId" ativo
    Quando eu envio uma requisição POST para "{{base_url}}/BookStore/v1/Books" com meu "userId" e um "isbn" válido do catálogo
    Então o status de resposta deve ser 201
    E o corpo da resposta deve conter a lista "books" com o "isbn" adicionado

  Cenáriob: Tentar adicionar um livro sem enviar token de autenticação
    Dado que não envio o cabeçalho de autenticação Bearer Token
    Quando eu envio uma requisição POST para "{{base_url}}/BookStore/v1/Books" com meu "userId" e um "isbn" válido
    Então o status de resposta deve ser 401