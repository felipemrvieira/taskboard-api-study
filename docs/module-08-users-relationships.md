# Módulo 8 — Usuários e relacionamentos

## Objetivo

Introduzir a entidade `User` e relacioná-la com `Task`, modelando um cenário mais real de ownership.

## Por que este módulo entra agora

Após consolidar tarefas com persistência, o sistema precisa representar quem cria, possui e consulta esses dados. Isso introduz modelagem relacional básica e prepara o terreno para autenticação.

## Tópicos para estudar

- modelagem básica
- entidade
- relacionamento 1:N
- foreign key
- unique constraint
- integridade referencial
- `User`
- `Task`
- `userId`

## Termos de busca recomendados

- `one to many relationship database`
- `foreign key unique constraint`
- `prisma relations user task`
- `referential integrity basics`
- `data modeling backend basics`

## Perguntas que você precisa saber responder

1. O que representa um relacionamento 1:N?
2. Por que o email de usuário costuma ser único?
3. O que a foreign key protege?
4. O que acontece se tentar relacionar uma tarefa a um usuário inexistente?
5. Por que modelagem ruim gera problema de regra mais tarde?

## Entrega esperada

Adicionar `User` e relacionar `Task` com `User`.

Endpoints esperados:

- `POST /users`
- `GET /users`
- `GET /users/:id`
- `GET /users/:id/tasks`
- `POST /users/:id/tasks`

## Critérios de aceite

- model `User` existe e está relacionado a `Task`
- email duplicado é impedido
- tarefas de um usuário podem ser listadas
- criação de tarefa ligada a usuário funciona
- integridade relacional está preservada

## Sugestões de prática

- desenhar as tabelas antes de implementar
- explicar a relação `User -> Task` com exemplo real
- testar cenários de usuário inexistente e email duplicado
- revisar como a modelagem prepara o módulo de autenticação

## O que observar neste estágio

Aqui a API começa a sair de um CRUD genérico para um domínio com identidade e relação entre dados. Isso muda bastante a forma de pensar as regras.
