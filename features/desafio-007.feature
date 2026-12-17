# language: pt

Funcionalidade: Consulta de Livro por ISBN
  Como usuário da plataforma
  Quero consultar os detalhes de um livro específico pelo seu ISBN
  Para validar as informações individuais retornadas pelo catálogo

  Cenário1: Consultar livro existente com ISBN válido sem autenticação
    Dado que possuo um ISBN válido do catálogo público
    Quando eu envio uma requisição GET para "{{base_url}}/BookStore/v1/Book?ISBN=9781449325862" sem token de autenticação
    Então o status de resposta deve ser 200
    E o corpo da resposta deve conter o "isbn" solicitado
    E o livro deve conter os campos "title", "author", "publisher" e "pages"

  Cenário2: Consultar livro com ISBN inexistente
    Dado que possuo um ISBN não cadastrado no catálogo
    Quando eu envio uma requisição GET para "{{base_url}}/BookStore/v1/Book?ISBN=0000000000000" sem token de autenticação
    Então o status de resposta deve ser 400

  Cenário3: Consultar livro sem informar o parâmetro ISBN
    Dado que desejo consultar um livro específico
    Quando eu envio uma requisição GET para "{{base_url}}/BookStore/v1/Book" sem o parâmetro "ISBN"
    Então o status de resposta deve ser 400