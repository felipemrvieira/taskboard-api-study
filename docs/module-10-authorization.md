# Módulo 10 — Autorização

## Objetivo

Definir regras de permissão para garantir que cada usuário só execute ações compatíveis com seu papel e com a posse dos recursos.

## Por que este módulo entra agora

Autenticar não basta. Saber quem é o usuário não responde automaticamente o que ele pode acessar. Este módulo fecha essa lacuna com ownership e papéis básicos.

## Tópicos para estudar

- authorization
- ownership
- RBAC básico
- roles
- `USER`
- `ADMIN`
- `401` vs `403`

## Termos de busca recomendados

- `rbac basics backend`
- `resource ownership api`
- `401 vs 403 difference`
- `authorization middleware express`
- `admin user role backend`

## Perguntas que você precisa saber responder

1. O que muda entre autenticação e autorização na prática?
2. Quando retornar `401`?
3. Quando retornar `403`?
4. O que significa ownership de uma tarefa?
5. Em que casos um usuário admin deve ter visão ampliada?

## Entrega esperada

- usuário comum acessa apenas suas tarefas
- admin pode acessar visão geral
- usuário não pode alterar tarefa de outro usuário

## Critérios de aceite

- regras de ownership estão funcionando
- roles `USER` e `ADMIN` estão representadas
- respostas `401` e `403` são usadas corretamente
- endpoints sensíveis respeitam permissão

## Sugestões de prática

- testar dois usuários comuns acessando recursos entre si
- testar um admin acessando rotas gerais
- documentar claramente no README quais rotas exigem autenticação e quais exigem permissão elevada

## O que observar neste estágio

Segurança não é só login. Este módulo ensina a proteger recurso, escopo e ação, que é o que realmente evita acesso indevido.
