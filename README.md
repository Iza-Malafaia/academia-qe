# academia-qe

# QE Bookstore API Challenge

Repositório com a collection do Bruno API Client, cenários BDD (`.feature`) e evidências de execução dos 11 desafios da Bookstore API.

## Resumo de Execução

| Desafio | Endpoint | Ambiente | Status HTTP | Resultado | Evidência | Observações |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **001** - Catálogo Público | `GET /BookStore/v1/Books` | Produção | `200` | `PASS` | [Print](./evidencias/desafio-001/evidencia-001.png) | Retornou 8 livros com `isbn`, `title` e `author` válidos sem autenticação. |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **002** - Cadastro de Usuário | `POST /Account/v1/User` | Produção | `201` | `PASS` | [Print](./evidencias/desafio-002/evidencia-002.png) | Usuário criado com sucesso e `userID` salvo automaticamente na variável `userId`. |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **003** - Gerar Token | `POST /Account/v1/GenerateToken` | Produção | `200` | `PASS` | [Print](./evidencias/desafio-003/evidencia-003.png) | Token JWT gerado com sucesso e salvo automaticamente na variável global `token`. |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **004** - Validar Autorização | `POST /Account/v1/Authorized` | Produção | `200` | `PASS` | [Print](./evidencias/desafio-004/evidencia-004.png) | API confirmou que o usuário está autorizado retornando `true`. |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **005** - Adicionar Livro | `POST /BookStore/v1/Books` | Produção | `201` | `PASS` | [Print](./evidencias/desafio-005/evidencia-005.png) | Livro `9781449325862` vinculado com sucesso à coleção do usuário autenticado. || :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **006** - Consultar Usuário | `GET /Account/v1/User/{UUID}` | Produção | `200` | `PASS` | [Print](./evidencias/desafio-006/evidencia-006.png) | Dados da conta retornados com sucesso e coleção `books` preenchida. |