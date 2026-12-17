# academia-qe

# QE Bookstore API Challenge

Repositório com a collection do Bruno API Client, cenários BDD (`.feature`) e evidências de execução dos 11 desafios da Bookstore API.

## Resumo de Execução

| Desafio | Endpoint | Ambiente | Status HTTP | Resultado | Evidência | Observações |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **001** - Catálogo Público | `GET /BookStore/v1/Books` | Produção | `200` | `PASS` | [Print](./evidencias/desafio-001/evidencia-001.png) | Retornou 8 livros com `isbn`, `title` e `author` válidos sem autenticação. |