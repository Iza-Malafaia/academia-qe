# language: pt

Funcionalidade: Consulta de Dados do Usuário
  Como usuário autenticado
  Quero consultar os dados da minha conta e os livros vinculados
  Para verificar se as informações e minha coleção estão atualizadas

  Cenário: Consultar usuário autenticado com livros na coleção
    Dado que estou autenticado com um token válido e possuo um "userId" ativo
    Quando eu envio uma requisição GET para "{{base_url}}/Account/v1/User/{{userId}}" com o Bearer Token
    Então o status de resposta deve ser 200
    E o corpo da resposta deve conter "userId" e "username" correspondentes ao usuário autenticado
    E a lista "books" deve conter pelo menos 1 livro vinculado