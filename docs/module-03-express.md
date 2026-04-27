# Módulo 3 — Primeira API com Express

## Objetivo

Construir a primeira API real com Express, mantendo a complexidade baixa e usando armazenamento em memória.

## Por que este módulo entra agora

Depois de entender JavaScript e HTTP, faz sentido introduzir o primeiro framework. O Express entra para mostrar como transformar contrato em rotas concretas, sem ainda trazer banco de dados ou arquitetura mais profunda.

## Tópicos para estudar

- Express
- `app.get`, `app.post`, `app.patch`, `app.delete`
- Express Router
- `req` e `res`
- `req.params`
- `req.query`
- `req.body`
- `res.status()`
- `res.json()`
- `express.json()`
- nodemon
- separação `app.js` e `server.js`

## Termos de busca recomendados

- `express getting started`
- `express req res json`
- `express params query body`
- `express router tutorial`
- `express json middleware`
- `nodemon node express`
- `app.js server.js diferença`

## Perguntas que você precisa saber responder

1. O que o Express resolve em relação ao Node.js puro?
2. Para que serve `express.json()`?
3. Onde `req.params`, `req.query` e `req.body` são usados?
4. Quando usar `res.status(201).json(...)`?
5. Qual a utilidade de uma rota `GET /health`?
6. Por que usar memória primeiro pode ser útil para aprender?
7. Qual a diferença entre arquivo da aplicação e arquivo que sobe o servidor?

## Entrega esperada

API Express com CRUD de tarefas em memória.

Escopo sugerido:

- `GET /health`
- `GET /tasks`
- `GET /tasks/:id`
- `POST /tasks`
- `PATCH /tasks/:id`
- `DELETE /tasks/:id`

## Critérios de aceite

- servidor Express sobe corretamente
- body JSON é interpretado
- CRUD funciona em memória
- respostas usam status code coerente
- código ainda está simples e legível
- README foi atualizado com endpoints implementados

## Sugestões de prática

- testar rotas com Insomnia, Postman ou extensão REST Client
- implementar primeiro `GET /health` para validar a base
- adicionar endpoints um por vez, sem tentar resolver tudo de uma vez
- comparar `POST` e `PATCH` na prática com payloads diferentes

## O que observar neste estágio

Este é o momento de transformar conceitos em comportamento real. Ainda não é hora de superestruturar o código. O ganho principal aqui é conectar rota, request, response e regra de manipulação em memória.
