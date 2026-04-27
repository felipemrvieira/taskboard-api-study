# Módulo 7 — Filtros, busca, paginação e ordenação

## Objetivo

Tornar a listagem de tarefas mais útil para consumo real, adicionando filtros, busca textual, paginação e ordenação.

## Por que este módulo entra agora

Depois que há persistência, a API precisa responder melhor a cenários de leitura. Listar tudo sem controle funciona no começo, mas logo fica pouco prático e pouco performático.

## Tópicos para estudar

- query params
- filtros
- busca textual
- paginação
- `page`
- `pageSize`
- `limit`
- `offset`
- `total`
- `totalPages`
- ordenação
- `asc`
- `desc`

## Termos de busca recomendados

- `api rest pagination best practices`
- `query params filters search`
- `limit offset pagination`
- `sorting api asc desc`
- `prisma pagination filtering orderBy`

## Perguntas que você precisa saber responder

1. Por que filtros e paginação costumam usar query params?
2. Qual a diferença entre `page/pageSize` e `limit/offset`?
3. Para que serve o campo `total`?
4. Como o cliente sabe se existe próxima página?
5. O que precisa ser validado em parâmetros de paginação?
6. Em que situação ordenação explícita evita comportamento confuso?

## Entrega esperada

Adicionar em `GET /tasks`:

- `?done=true`
- `?search=api`
- `?page=1&pageSize=10`
- `?sort=createdAt&order=desc`

Formato de resposta:

```json
{
  "data": [],
  "meta": {
    "page": 1,
    "pageSize": 10,
    "total": 0,
    "totalPages": 0
  }
}
```

## Critérios de aceite

- filtro por `done` funciona
- busca por texto funciona de forma previsível
- paginação retorna metadados coerentes
- ordenação aceita campo e direção definidos
- parâmetros inválidos são tratados

## Sugestões de prática

- popular a base com muitas tarefas para perceber o valor da paginação
- comparar retorno sem ordenação e com ordenação explícita
- testar combinações de filtros e busca
- justificar quando uma paginação simples já é suficiente

## O que observar neste estágio

Este módulo ensina a pensar na experiência de consumo da API. Não basta responder com dados; é preciso responder de forma útil e previsível.
