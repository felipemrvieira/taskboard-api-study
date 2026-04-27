# Módulo 9 — Autenticação

## Objetivo

Permitir que a API identifique o usuário autenticado e associe ações a essa identidade.

## Por que este módulo entra agora

Depois de introduzir usuários, o próximo passo natural é deixar de confiar em `userId` vindo arbitrariamente no body. A API precisa saber quem está fazendo a requisição.

## Tópicos para estudar

- autenticação vs autorização
- hash de senha
- bcrypt
- salt
- JWT
- Bearer Token
- `Authorization` header
- middleware de autenticação
- `req.user`
- rota `/me`

## Termos de busca recomendados

- `authentication vs authorization`
- `bcrypt hash password node`
- `jwt bearer token express`
- `authorization header bearer`
- `express auth middleware req.user`

## Perguntas que você precisa saber responder

1. Qual a diferença entre autenticação e autorização?
2. Por que senha não deve ser salva em texto puro?
3. O que o bcrypt faz?
4. O que o JWT carrega e o que ele não deve carregar?
5. Como um middleware de autenticação injeta contexto em `req.user`?
6. Por que `/me` é útil?

## Entrega esperada

Adicionar:

- `POST /auth/register`
- `POST /auth/login`
- `GET /me`

A partir deste módulo, criação de tarefa deve usar o usuário autenticado, e não `userId` enviado no body.

## Critérios de aceite

- cadastro cria usuário com senha hasheada
- login devolve token válido
- middleware autentica rotas protegidas
- `GET /me` retorna o usuário autenticado
- criação de tarefa passa a usar contexto autenticado

## Sugestões de prática

- comparar senha antes e depois de hash
- inspecionar o fluxo completo register -> login -> token -> rota protegida
- testar requisição sem token e com token inválido
- explicar por que autenticação mal feita compromete todos os módulos seguintes

## O que observar neste estágio

Este módulo é uma virada de segurança e modelagem de fluxo. A API deixa de aceitar identidade declarada pelo cliente e passa a validar identidade por token.
