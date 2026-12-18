# academia-qe

# QE Bookstore API Challenge

Repositório com a coleção do Bruno API Client, cenários BDD (`.feature`) e evidências de execução dos desafios da Bookstore API (`https://qe-bookstore-api-academy.abacusai.app`).

---

## Estrutura do Repositório

- `bruno-collection/` — Coleção e ambiente Producao do Bruno
- `evidencias/` — Prints organizados por desafio (001 ao 010 + Bônus)
- `features/` — Cenários BDD em Gherkin (pt-BR)
- `README.md` — Documentação consolidada e Quality Gate

---

## Vídeo de Demonstração

Assista à demonstração da execução dos testes da API no YouTube:
- [Assistir vídeo de apresentação dos testes (QE Bookstore API)](https://youtu.be/p4fhkxEhN48?is=pNuaL36icRGXc92Z)

## Resumo de Execução

### Desafio 001 — Catálogo Público
- **Endpoint:** `GET /BookStore/v1/Books`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `200` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-001/evidencia001.png)
- **Observação:** Retornou 8 livros com `isbn`, `title` e `author` válidos sem autenticação.

### Desafio 002 — Cadastro de Usuário
- **Endpoint:** `POST /Account/v1/User`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `201` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-002/evidencia-002.png)
- **Observação:** Usuário criado com sucesso e `userID` salvo automaticamente na variável global `userId`.

### Desafio 002b — Cadastro Duplicado
- **Endpoint:** `POST /Account/v1/User`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `406` | **Resultado:** `PASS`
- **Evidências:** [Print 002b](./evidencias/desafio-002/evidencia-002b.png) | [Print erro 406](./evidencias/desafio-002/evidencia-002-erro406.png)
- **Observação:** API recusou cadastro com `userName` já existente, conforme contrato.

### Desafio 003 — Gerar Token
- **Endpoint:** `POST /Account/v1/GenerateToken`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `200` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-003/evidencia003a.png)
- **Observação:** Token JWT gerado com `status: "Success"` e salvo na variável global `token`.

### Desafio 003b — Token Sem Corpo
- **Endpoint:** `POST /Account/v1/GenerateToken`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `400` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-003/evidencia003b.jpeg)
- **Observação:** Corpo ausente/vazio recusado com `400 Bad Request`.

### Desafio 004 — Validar Autorização
- **Endpoint:** `POST /Account/v1/Authorized`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `200` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-004/evidencia-004.png)
- **Observação:** Usuário autorizado retornando `true` com Bearer Token.

### Desafio 004b — Autorização Sem Token
- **Endpoint:** `POST /Account/v1/Authorized`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-004/evidencia-004b.png)
- **Observação:** Acesso negado sem Bearer Token (`401 Unauthorized`).

### Desafio 004c — Usuário Inexistente
- **Endpoint:** `POST /Account/v1/Authorized`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `404` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-004/evidencia-004c.png)
- **Observação:** Usuário inexistente no corpo retornou `404 Not Found`.

### Desafio 005 — Adicionar Livro
- **Endpoint:** `POST /BookStore/v1/Books`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `201` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-005/evidencia-005.png)
- **Observação:** Livro vinculado com sucesso à coleção do usuário autenticado.

### Desafio 005b — Adicionar Sem Token
- **Endpoint:** `POST /BookStore/v1/Books`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-005/evidencia-005b.png)
- **Observação:** Bloqueio de adição de livro sem Bearer Token.

### Desafio 006 — Consultar Usuário
- **Endpoint:** `GET /Account/v1/User/{UUID}`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `200` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-006/evidencia-006.png)
- **Observação:** Dados da conta retornados com sucesso e coleção `books` preenchida.

### Desafio 006b — Consultar Sem Token
- **Endpoint:** `GET /Account/v1/User/{UUID}`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-006/evidencia-006-erro401.png)
- **Observação:** Rota protegida bloqueou acesso sem Bearer Token.

### Desafio 006c — UUID Inválido
- **Endpoint:** `GET /Account/v1/User/{UUID}`
- **Tipo:** Negativo | **Ambiente:** Produção | **Status HTTP:** `400` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-006/evidencia-006-erro400.png)
- **Observação:** UUID inválido com token válido retornou `400 Bad Request`.

### Desafio 007 — Consultar Livro por ISBN / Política de Senha
- **Endpoint:** `GET /BookStore/v1/Book?ISBN=...` e `POST /Account/v1/User`
- **Tipo:** Positivo / Negativo | **Ambiente:** Produção | **Status HTTP:** `200` / `400` | **Resultado:** `PASS`
- **Evidências:**
  - [Print 007 (200)](./evidencias/desafio-007/evidencia-007-200.png)
  - [Print 007a](./evidencias/desafio-007/evidencia-007a.png)
  - [Print 007b](./evidencias/desafio-007/evidencia-007b.png)
  - [Print 007c](./evidencias/desafio-007/evidencia-007c.png)
  - [Print 007d](./evidencias/desafio-007/evidencia-007d.png)
- **Observação:** Detalhes do livro retornados com `200 OK` e cenários negativos (`a`–`d`) rejeitados com `400 Bad Request`.

### Desafio 008 — IDOR/BOLA
- **Endpoint:** `POST / GET /Account/v1/User/{UUID}`
- **Tipo:** Segurança | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-008/evidencia-008.png)
- **Observação:** Tentativa de acesso/manipulação cruzada entre usuários bloqueada.

### Desafio 008b — Exclusão (DELETE)
- **Endpoint:** `DELETE /Account/v1/User/{UUID}`
- **Tipo:** Positivo | **Ambiente:** Produção | **Status HTTP:** `204` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-008/evidencia008b.png)
- **Observação:** Exclusão de recurso/usuário executada conforme contrato.

### Desafio 009 — Cenários Complementares
- **Tipo:** Positivo / Negativo | **Ambiente:** Produção | **Resultado:** `PASS`
- **Evidências:**
  - [Print 009](./evidencias/desafio-009/evidencia009.png)
  - [Print 009b](./evidencias/desafio-009/evidencia009b.png)
  - [Print 009c](./evidencias/desafio-009/evidencia009c.png)
  - [Print 009d](./evidencias/desafio-009/evidencia009d.png)
- **Observação:** Validações complementares de contrato e regras de negócio executadas no Bruno.

### Desafio 010a — Auth Quebrada (Token Aleatório)
- **Endpoint:** `GET /Account/v1/User/{UUID}`
- **Tipo:** Segurança | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-010/evidencia-10a.png)
- **Observação:** Token aleatório/malformado rejeitado com `code: "1200"`.

### Desafio 010b — Auth Quebrada (`alg: none`)
- **Endpoint:** `GET /Account/v1/User/{UUID}`
- **Tipo:** Segurança | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-010/evidencia-10b.png)
- **Observação:** Token JWT sem assinatura rejeitado com `401 Unauthorized`.

### Desafio 010c — Auth Quebrada (`Bearer` vazio)
- **Endpoint:** `GET /Account/v1/User/{UUID}`
- **Tipo:** Segurança | **Ambiente:** Produção | **Status HTTP:** `401` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-010/evidencia-10c.png)
- **Observação:** Header `Authorization: Bearer` vazio rejeitado sem vazamento de dados.

---

## Bônus — Cereja do Bolo (Ciclo de Vida Completo & Cross-User)

### Etapa 2a — PUT Cross-User (IDOR)
- **Endpoint:** `PUT /BookStore/v1/Books/9781449325862`
- **Status HTTP:** `401 Unauthorized` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia2a-bonus.png)
- **Observação:** `token_B` bloqueado ao tentar alterar livro do Usuário A (`code: "1200"`).

### Etapa 2b — Verificação Pós-IDOR
- **Endpoint:** `GET /Account/v1/User/{userId_A}`
- **Status HTTP:** `200 OK` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia2b-bonus.png)
- **Observação:** Coleção do Usuário A confirmada intacta após tentativa de IDOR.

### Etapa 3 — Substituição com PUT (A)
- **Endpoint:** `PUT /BookStore/v1/Books/9781449325862`
- **Status HTTP:** `200 OK` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia3-bonus.png)
- **Observação:** Usuário A substituiu livro por `9781491904244` com sucesso.

### Etapa 4a — Remover 1 Livro
- **Endpoint:** `DELETE /BookStore/v1/Book`
- **Status HTTP:** `204 No Content` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia4-bonus.png)
- **Observação:** Livro `9781449331818` removido com `204 No Content`.

### Etapa 4b — Verificação Pós-DELETE
- **Endpoint:** `GET /Account/v1/User/{userId_A}`
- **Status HTTP:** `200 OK` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia4b-bonus.png)
- **Observação:** Confirmado apenas 1 livro restante na coleção do Usuário A.

### Etapa 5a — Limpar Coleção
- **Endpoint:** `DELETE /BookStore/v1/Books?UserId={userId_A}`
- **Status HTTP:** `204 No Content` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia5a-bonus.png)
- **Observação:** Remoção total dos livros da coleção concluída.

### Etapa 5b — Verificação Coleção Vazia
- **Endpoint:** `GET /Account/v1/User/{userId_A}`
- **Status HTTP:** `200 OK` | **Resultado:** `PASS`
- **Evidência:** [Print](./evidencias/desafio-bonus/evidencia5b-bonus.png)
- **Observação:** Retorno confirmado com `"books": []`.

---

## Análise Final

> "A API passou em todos os cenários de segurança e integridade?"

Sim. A API apresentou comportamento consistente e seguro em todos os testes executados:
- **Autenticação Quebrada (010):** Rejeitou tokens aleatórios, malformados, `alg: none` e `Bearer` vazio com `401 Unauthorized` e mensagem padronizada (`"code": "1200"`), sem expor dados sensíveis.
- **Autorização Cross-User / IDOR (008 e Bônus Etapa 2):** Bloqueou tentativas de leitura e alteração indevida entre contas distintas, preservando a integridade da coleção do Usuário A.
- **Integridade do Ciclo de Vida:** As operações de criação (`POST`), leitura (`GET`), substituição (`PUT`) e remoção (`DELETE`) refletiram corretamente o estado da coleção em cada etapa.

---

## Conclusão sobre o Quality Gate

- **Decisão:** APROVADO
- **Resultado Geral:** `PASS`