# Módulo 2 — HTTP e APIs REST

## Objetivo

Entender o protocolo HTTP e o estilo REST antes de implementar a primeira API com Express.

## Por que este módulo entra agora

Framework não substitui entendimento de protocolo. Antes de subir um servidor, é importante saber o que uma requisição envia, o que uma resposta devolve e como um contrato de API precisa ser pensado.

## Tópicos para estudar

- cliente e servidor
- API
- request
- response
- headers
- body
- JSON
- status codes
- `GET`, `POST`, `PUT`, `PATCH`, `DELETE`
- params
- query params
- request body
- REST básico
- nomeação de endpoints
- idempotência básica

## Termos de busca recomendados

- `como funciona http request response`
- `rest api basics`
- `get post put patch delete diferença`
- `status code 200 201 204 400 404 500`
- `path params query params body`
- `idempotência http`

## Perguntas que você precisa saber responder

1. O que toda requisição HTTP possui?
2. Qual a diferença entre header e body?
3. Quando usar `GET` e quando usar `POST`?
4. O que muda entre `PUT` e `PATCH`?
5. Quando um `204 No Content` faz sentido?
6. Qual a diferença entre `params`, `query params` e `body`?
7. Por que nomes de endpoint devem representar recursos?
8. O que significa dizer que uma operação é idempotente?

## Entrega esperada

Documentar o contrato inicial da API:

- `GET /tasks`
- `GET /tasks/:id`
- `POST /tasks`
- `PATCH /tasks/:id`
- `DELETE /tasks/:id`

Esse contrato pode ficar no README e em documentação complementar. O importante é descrever comportamento esperado antes da implementação.

## Critérios de aceite

- cada endpoint tem propósito claro
- verbos HTTP fazem sentido para a ação proposta
- status codes principais estão definidos
- exemplos de payload são coerentes
- diferença entre rota, parâmetro e corpo está clara

## Sugestões de prática

- escrever exemplos de request e response para cada rota
- simular manualmente o ciclo cliente -> servidor -> resposta
- comparar uma rota mal nomeada com uma rota bem nomeada
- justificar por escrito por que `PATCH /tasks/:id` faz mais sentido que `POST /update-task`

## O que observar neste estágio

O contrato da API é uma promessa para quem vai consumir o sistema. Quando o estagiário aprende a desenhar contrato antes de codar, ele começa a pensar como engenheiro e não apenas como executor de framework.
