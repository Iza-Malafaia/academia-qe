# academia-qe

# QE Bookstore API Challenge

Repositório com a coleção do Bruno API Client, cenários BDD (`.feature`) e evidências de execução dos desafios da Bookstore API (`https://qe-bookstore-api-academy.abacusai.app`).

## Resumo de Execução

| Desafio | Endpoint | Tipo | Ambiente | Status HTTP | Resultado | Evidência | Observações |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **001** - Catálogo Público | `GET /BookStore/v1/Books` | Positivo | Produção | `200` | `PASS` | [Print](./evidencias/desafio-001/evidencia-001.png) | Retornou 8 livros com `isbn`, `title` e `author` válidos sem autenticação. |
| **002** - Cadastro de Usuário | `POST /Account/v1/User` | Positivo | Produção | `201` | `PASS` | [Print](./evidencias/desafio-002/evidencia-002.png) | Usuário criado com sucesso e `userID` salvo automaticamente na variável global `userId`. |
| **002b** - Cadastro Duplicado | `POST /Account/v1/User` | Negativo | Produção | `406` | `PASS` | [Print](./evidencias/desafio-002/evidencia-002-406.png) | API recusou cadastro com `userName` já existente, conforme contrato. |
| **003** - Gerar Token | `POST /Account/v1/GenerateToken` | Positivo | Produção | `200` | `PASS` | [Print](./evidencias/desafio-003/evidencia-003.png) | Token JWT gerado com `status: "Success"` e salvo na variável global `token`. |
| **003b** - Token Sem Corpo | `POST /Account/v1/GenerateToken` | Negativo | Produção | `400` | `PASS` | [Print](./evidencias/desafio-003/evidencia-003-erro400.png) | Corpo ausente/vazio recusado com `400 Bad Request`. |
| **004** - Validar Autorização | `POST /Account/v1/Authorized` | Positivo | Produção | `200` | `PASS` | [Print](./evidencias/desafio-004/evidencia-004.png) | Usuário autorizado retornando `true` com Bearer Token. |
| **004b** - Autorização Sem Token | `POST /Account/v1/Authorized` | Negativo | Produção | `401` | `PASS` | [Print](./evidencias/desafio-004/evidencia-004-erro401.png) | Acesso negado sem Bearer Token (`401 Unauthorized`). |
| **004c** - Usuário Inexistente | `POST /Account/v1/Authorized` | Negativo | Produção | `404` | `PASS` | [Print](./evidencias/desafio-004/evidencia-004-erro404.png) | Usuário inexistente no corpo retornou `404 Not Found`. |
| **005** - Adicionar Livro | `POST /BookStore/v1/Books` | Positivo | Produção | `201` | `PASS` | [Print](./evidencias/desafio-005/evidencia-005.png) | Livro vinculado com sucesso à coleção do usuário autenticado. |
| **005b** - Adicionar Sem Token | `POST /BookStore/v1/Books` | Negativo | Produção | `401` | `PASS` | [Print](./evidencias/desafio-005/evidencia-005-erro401.png) | Bloqueio de adição de livro sem Bearer Token. |
| **006** - Consultar Usuário | `GET /Account/v1/User/{UUID}` | Positivo | Produção | `200` | `PASS` | [Print](./evidencias/desafio-006/evidencia-006.png) | Dados da conta retornados com sucesso e coleção `books` preenchida. |
| **006b** - Consultar Sem Token | `GET /Account/v1/User/{UUID}` | Negativo | Produção | `401` | `PASS` | [Print](./evidencias/desafio-006/evidencia-006-erro401.png) | Rota protegida bloqueou acesso sem Bearer Token. |
| **006c** - UUID Inválido | `GET /Account/v1/User/{UUID}` | Negativo | Produção | `400` | `PASS` | [Print](./evidencias/desafio-006/evidencia-006-erro400.png) | UUID inválido com token válido retornou `400 Bad Request`. |
| **007** - Consultar Livro por ISBN | `GET /BookStore/v1/Book?ISBN=...` | Positivo | Produção | `200` | `PASS` | [Print](./evidencias/desafio-007/evidencia-007.png) | Detalhes do livro `9781449325862` retornados com sucesso sem autenticação. |
| **007b** - ISBN Inexistente | `GET /BookStore/v1/Book?ISBN=...` | Negativo | Produção | `400` | `PASS` | [Print](./evidencias/desafio-007/evidencia-007-400-inexistente.png) | API recusou consulta com ISBN não encontrado (`400 Bad Request`). |
| **007c** - ISBN Ausente | `GET /BookStore/v1/Book` | Negativo | Produção | `400` | `PASS` | [Print](./evidencias/desafio-007/evidencia-007-400-ausente.png) | API recusou consulta sem o parâmetro `ISBN` na query (`400 Bad Request`). |