# language: pt

Funcionalidade: Geração de Token de Autenticação
  Como usuário cadastrado
  Quero gerar um token de autenticação com minhas credenciais válidas
  Para acessar os endpoints protegidos da Bookstore API

  Cenário: Gerar token com usuário e senha válidos
    Dado que possuo um usuário previamente cadastrado na plataforma
    Quando eu envio uma requisição POST para "{{base_url}}/Account/v1/GenerateToken" com "userName" e "password" válidos
    Então o status de resposta deve ser 200
    E o corpo da resposta deve conter "status" igual a "Success"
    E o corpo da resposta deve retornar os campos "token" e "expires" preenchidos


  Cenário-b/C: Tentar gerar token com corpo ausente ou incompleto
    Dado que não informo as credenciais obrigatórias no corpo da requisição
    Quando eu envio uma requisição POST para "{{base_url}}/Account/v1/GenerateToken" com o corpo JSON vazio
    Então o status de resposta deve ser 400
    E o corpo da resposta deve conter uma mensagem de erro de requisição inválida