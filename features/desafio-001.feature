# language: pt

Funcionalidade: Catálogo de Livros
  Como aluno testador
  Quero consultar o catálogo público de livros
  Para verificar a disponibilidade e a estrutura dos dados

  Cenário: Listar todos os livros sem autenticação
    Dado que o endpoint GET {{base_url}}/BookStore/v1/Books está acessível
    Quando eu envio uma requisição GET para "{{base_url}}/BookStore/v1/Books" sem token de autenticação
    Então o status da resposta deve ser 200
    E o corpo da resposta deve conter a chave "books"
    E o valor de "books" deve ser uma lista com pelo menos 1 item
    E cada livro deve conter os campos "isbn", "title" e "author"